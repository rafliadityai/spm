<?php
declare(strict_types=1);

/** Additive marketplace helpers for the existing Starparts storefront. */
function spm_marketplace_table_ready(string $table): bool {
    static $cache = [];
    $allowed = ['spm_marketplace_settings','spm_marketplace_collections','spm_marketplace_collection_items','spm_marketplace_bundles','spm_marketplace_bundle_items','spm_marketplace_flash_sales','spm_marketplace_flash_sale_items','spm_affiliate_verifications','spm_marketplace_orders','spm_marketplace_returns','spm_product_reviews'];
    if (!in_array($table, $allowed, true)) return false;
    if (array_key_exists($table, $cache)) return $cache[$table];
    global $pdo;
    try { $pdo->query('SELECT 1 FROM `' . $table . '` LIMIT 1'); $cache[$table] = true; }
    catch (Throwable $e) { $cache[$table] = false; }
    return $cache[$table];
}

function spm_marketplace_setting(string $key, string $default = ''): string {
    if (!spm_marketplace_table_ready('spm_marketplace_settings')) return $default;
    global $pdo;
    try { $st=$pdo->prepare('SELECT setting_value FROM spm_marketplace_settings WHERE setting_key=? LIMIT 1'); $st->execute([$key]); $v=$st->fetchColumn(); return $v !== false ? (string)$v : $default; }
    catch (Throwable $e) { return $default; }
}

/**
 * Marketplace schedules are entered by Seller Center in WIB (Asia/Jakarta).
 * Compare them against the same application clock instead of MySQL NOW(),
 * whose timezone can differ from PHP/hosting configuration.
 */
function spm_marketplace_now(): string {
    return (new DateTimeImmutable('now', new DateTimeZone('Asia/Jakarta')))->format('Y-m-d H:i:s');
}


function spm_marketplace_next_payout_at(?int $day = null): string {
    $day = max(1,min(28,$day ?? (int)spm_marketplace_setting('affiliate_payout_day','25')));
    $tz = new DateTimeZone('Asia/Jakarta');
    $today = new DateTimeImmutable('today',$tz);
    $target = $today->setDate((int)$today->format('Y'),(int)$today->format('n'),$day);
    if ((int)$today->format('j') > $day) {
        $next = $today->modify('first day of next month');
        $target = $next->setDate((int)$next->format('Y'),(int)$next->format('n'),$day);
    }
    return $target->format('Y-m-d 00:00:00');
}

function spm_marketplace_review_summary(array $productIds): array {
    if (!$productIds || !spm_marketplace_table_ready('spm_product_reviews')) return [];
    global $pdo;
    $ids = array_values(array_unique(array_filter(array_map('intval',$productIds),static fn($v)=>$v>0)));
    if (!$ids) return [];
    $marks=implode(',',array_fill(0,count($ids),'?'));
    try {
        $st=$pdo->prepare("SELECT product_id,AVG(rating) average_rating,COUNT(*) review_count FROM spm_product_reviews WHERE status='published' AND product_id IN ($marks) GROUP BY product_id");
        $st->execute($ids); $out=[];
        foreach ($st->fetchAll(PDO::FETCH_ASSOC) ?: [] as $r) $out[(int)$r['product_id']]=['rating'=>(float)$r['average_rating'],'count'=>(int)$r['review_count']];
        return $out;
    } catch (Throwable $e) { return []; }
}

function spm_marketplace_active_collections(int $limit = 8): array {
    if (!spm_marketplace_table_ready('spm_marketplace_collections')) return [];
    global $pdo;
    try { $now=spm_marketplace_now(); $st=$pdo->prepare('SELECT id,title,slug,subtitle,image,collection_type,pattern_filter,ring_filter FROM spm_marketplace_collections WHERE is_active=1 AND (starts_at IS NULL OR starts_at<=?) AND (ends_at IS NULL OR ends_at>=?) ORDER BY is_featured DESC,sort_order ASC,id DESC LIMIT ?'); $st->bindValue(1,$now); $st->bindValue(2,$now); $st->bindValue(3,max(1,min(24,$limit)),PDO::PARAM_INT); $st->execute(); return $st->fetchAll(PDO::FETCH_ASSOC) ?: []; }
    catch (Throwable $e) { return []; }
}

function spm_marketplace_collection_products(int $collectionId, int $limit = 12): array {
    if ($collectionId<=0 || !spm_marketplace_table_ready('spm_marketplace_collections')) return [];
    global $pdo;
    try {
        $meta=$pdo->prepare('SELECT collection_type,pattern_filter,ring_filter FROM spm_marketplace_collections WHERE id=? AND is_active=1 LIMIT 1');
        $meta->execute([$collectionId]); $collection=$meta->fetch(PDO::FETCH_ASSOC);
        if (!$collection) return [];
        $pattern=trim((string)($collection['pattern_filter']??''));
        $ring=preg_replace('/\D+/', '', (string)($collection['ring_filter']??'')) ?? '';
        $labelColumn=spm_ecom_variant_label_column();
        // A pattern + ring shelf is dynamic, so newly synced matching sizes appear automatically.
        if (($pattern!=='' || $ring!=='') && $labelColumn) {
            $where=['p.is_active=1']; $params=[];
            if ($pattern!=='') { $where[]='p.name LIKE ?'; $params[]='%'.$pattern.'%'; }
            if ($ring!=='') { $where[]="v.`{$labelColumn}` LIKE ?"; $params[]='%-'.$ring.'%'; }
            $sql='SELECT DISTINCT p.id,p.name,p.slug,p.short_description,p.image,p.image_alt,p.is_featured,c.name AS category_name FROM spm_ecom_variants v INNER JOIN products p ON p.id=v.product_id LEFT JOIN product_categories c ON c.id=p.category_id WHERE '.implode(' AND ',$where).' ORDER BY p.sort_order ASC,p.name ASC LIMIT ?';
            $st=$pdo->prepare($sql); $i=1; foreach($params as $param)$st->bindValue($i++,$param); $st->bindValue($i,max(1,min(40,$limit)),PDO::PARAM_INT); $st->execute();
            return $st->fetchAll(PDO::FETCH_ASSOC) ?: [];
        }
        if (!spm_marketplace_table_ready('spm_marketplace_collection_items')) return [];
        $st=$pdo->prepare("SELECT DISTINCT p.id,p.name,p.slug,p.short_description,p.image,p.image_alt,p.is_featured,c.name AS category_name FROM spm_marketplace_collection_items ci INNER JOIN products p ON p.id=ci.product_id LEFT JOIN product_categories c ON c.id=p.category_id WHERE ci.collection_id=? AND p.is_active=1 ORDER BY ci.sort_order ASC,p.sort_order ASC,p.id DESC LIMIT ?");
        $st->bindValue(1,$collectionId,PDO::PARAM_INT); $st->bindValue(2,max(1,min(40,$limit)),PDO::PARAM_INT); $st->execute(); return $st->fetchAll(PDO::FETCH_ASSOC) ?: [];
    } catch (Throwable $e) { error_log('Marketplace collection query failed: '.$e->getMessage()); return []; }
}

function spm_marketplace_active_flash_sale(int $saleId = 0): ?array {
    if (!spm_marketplace_table_ready('spm_marketplace_flash_sales') || spm_marketplace_setting('flash_sale_enabled','0')!=='1') return null;
    global $pdo;
    try {
        $now = spm_marketplace_now();
        if ($saleId > 0) {
            $st = $pdo->prepare("SELECT * FROM spm_marketplace_flash_sales WHERE id=? AND is_active=1 AND starts_at<=? AND ends_at>=? LIMIT 1");
            $st->execute([$saleId,$now,$now]);
        } else {
            $st = $pdo->prepare("SELECT * FROM spm_marketplace_flash_sales WHERE is_active=1 AND starts_at<=? AND ends_at>=? ORDER BY id DESC LIMIT 1");
            $st->execute([$now,$now]);
        }
        return $st->fetch(PDO::FETCH_ASSOC) ?: null;
    } catch (Throwable $e) { return null; }
}

function spm_marketplace_flash_sale_products(int $saleId, int $limit = 12): array {
    if ($saleId<=0 || !spm_marketplace_table_ready('spm_marketplace_flash_sale_items')) return [];
    global $pdo;
    $labelColumn = function_exists('spm_ecom_variant_label_column') ? spm_ecom_variant_label_column() : null;
    if (!$labelColumn) return [];
    $labelSql='v.`'.$labelColumn.'`';
    try {
        $variantColumns = function_exists('spm_ecom_table_columns') ? spm_ecom_table_columns('spm_ecom_variants') : [];
        $priceSql = function_exists('spm_ecom_price_select_sql')
            ? spm_ecom_price_select_sql($variantColumns, 'v', 'retail_price_ex_vat', 'retail_price')
            : 'v.retail_price';
        $basePriceSql = function_exists('spm_ecom_price_select_sql')
            ? spm_ecom_price_select_sql($variantColumns, 'v', 'retail_base_price_ex_vat', 'retail_base_price')
            : 'v.retail_base_price';
        $st=$pdo->prepare("SELECT p.id product_id,p.name,p.slug,p.image,p.image_alt,c.name category_name,fi.variant_id,fi.quantity_limit,fi.sold_quantity,{$labelSql} variant_label,v.sap_item_code,{$priceSql} retail_price,{$basePriceSql} retail_base_price FROM spm_marketplace_flash_sale_items fi INNER JOIN spm_ecom_variants v ON v.id=fi.variant_id AND v.is_active=1 INNER JOIN products p ON p.id=fi.product_id AND p.is_active=1 LEFT JOIN product_categories c ON c.id=p.category_id WHERE fi.flash_sale_id=? ORDER BY fi.sort_order ASC,fi.id ASC LIMIT ?");
        $st->bindValue(1,$saleId,PDO::PARAM_INT); $st->bindValue(2,max(1,min(24,$limit)),PDO::PARAM_INT); $st->execute(); return $st->fetchAll(PDO::FETCH_ASSOC) ?: [];
    } catch (Throwable $e) { error_log('Flash Sale product query failed: '.$e->getMessage()); return []; }
}

function spm_marketplace_get_bundle(int $bundleId): ?array {
    if ($bundleId<=0 || !spm_marketplace_table_ready('spm_marketplace_bundles')) return null;
    global $pdo;
    try {
        $now=spm_marketplace_now(); $st=$pdo->prepare("SELECT * FROM spm_marketplace_bundles WHERE id=? AND is_active=1 AND (starts_at IS NULL OR starts_at<=?) AND (ends_at IS NULL OR ends_at>=?) LIMIT 1"); $st->execute([$bundleId,$now,$now]); $bundle=$st->fetch(PDO::FETCH_ASSOC); if (!$bundle) return null;
        $labelColumn=spm_ecom_variant_label_column(); if (!$labelColumn) return null;
        $variantColumns = function_exists('spm_ecom_table_columns') ? spm_ecom_table_columns('spm_ecom_variants') : []; $priceSql = function_exists('spm_ecom_price_select_sql') ? spm_ecom_price_select_sql($variantColumns,'v','retail_price_ex_vat','retail_price') : 'v.retail_price'; $basePriceSql = function_exists('spm_ecom_price_select_sql') ? spm_ecom_price_select_sql($variantColumns,'v','retail_base_price_ex_vat','retail_base_price') : 'v.retail_base_price';
        $q=$pdo->prepare("SELECT bi.quantity,bi.variant_id,bi.product_id,v.sap_item_code,v.`{$labelColumn}` variant_label,{$priceSql} retail_price,{$basePriceSql} retail_base_price,p.name,p.slug,p.image FROM spm_marketplace_bundle_items bi INNER JOIN spm_ecom_variants v ON v.id=bi.variant_id AND v.is_active=1 INNER JOIN products p ON p.id=bi.product_id AND p.is_active=1 WHERE bi.bundle_id=? ORDER BY bi.sort_order,bi.id");
        $q->execute([$bundleId]); $bundle['items']=$q->fetchAll(PDO::FETCH_ASSOC) ?: [];
        return $bundle['items'] ? $bundle : null;
    } catch (Throwable $e) { return null; }
}

function spm_marketplace_bundle_context_for_checkout(array $rows): ?array {
    $ctx=$_SESSION['spm_marketplace_bundle']??null;
    if (!is_array($ctx) || empty($ctx['bundle_id']) || !is_array($ctx['items']??null)) return null;
    $actual=[];
    foreach ($rows as $row) {
        if (!empty($row['is_recommendation_only'])) return null;
        $id=(int)($row['variant_id']??0); $qty=(int)($row['quantity']??0);
        if ($id>0 && $qty>0) $actual[$id]=$qty;
    }
    $expected=[];
    foreach ($ctx['items'] as $item) $expected[(int)$item['variant_id']]=(int)$item['quantity'];
    ksort($actual); ksort($expected);
    if ($actual!==$expected) return null;
    $bundle=spm_marketplace_get_bundle((int)$ctx['bundle_id']);
    if (!$bundle) return null;
    return [
        'bundle_id'=>(int)$bundle['id'], 'title'=>trim((string)$bundle['title']),
        'discount_type'=>(string)$bundle['discount_type'], 'discount_value'=>(float)$bundle['discount_value'],
        'items'=>array_map(static fn($r)=>['sap_item_code'=>(string)$r['sap_item_code'],'quantity'=>(int)$r['quantity']],$rows),
    ];
}

function spm_marketplace_bundle_add(int $bundleId): array {
    $bundle=spm_marketplace_get_bundle($bundleId);
    if (!$bundle) return ['success'=>false,'message'=>'Paket bundling sudah tidak tersedia.'];
    $cart=[]; $sessionItems=[];
    foreach ($bundle['items'] as $item) {
        $variantId=(int)$item['variant_id']; $qty=max(1,min(20,(int)$item['quantity']));
        $cart[$variantId]=$qty; $sessionItems[]=['variant_id'=>$variantId,'quantity'=>$qty];
    }
    if (count($cart)>5) return ['success'=>false,'message'=>'Paket ini memiliki lebih dari 5 varian. Hubungi Admin untuk penyesuaian paket.'];
    // Never silently discard a customer's existing basket when selecting a bundle.
    $existingCart=spm_ecom_cart();
    $existingRecommendation=spm_motor_recommendation_cart();
    if ($existingRecommendation) return ['success'=>false,'message'=>'Keranjang masih berisi rekomendasi motor. Selesaikan atau kosongkan keranjang sebelum memilih paket bundling.'];
    if ($existingCart) {
        $existingNormalized=$existingCart; $bundleNormalized=$cart;
        ksort($existingNormalized); ksort($bundleNormalized);
        if ($existingNormalized!==$bundleNormalized) return ['success'=>false,'message'=>'Keranjang masih berisi produk lain. Selesaikan atau kosongkan keranjang sebelum memilih paket bundling agar produk sebelumnya tidak hilang.'];
    }
    $_SESSION['spm_ecom_cart']=$cart; $_SESSION['spm_ecom_recommendation_cart']=[];
    // Keep the current basket in sync with the promotion object consumed by checkout-redirect.php.
    $_SESSION['spm_marketplace_promotion']=['type'=>'bundle','id'=>$bundleId,'added_at'=>time()];
    $_SESSION['spm_marketplace_bundle']=['bundle_id'=>$bundleId,'items'=>$sessionItems,'added_at'=>time()];
    return ['success'=>true,'message'=>'Paket berhasil dimasukkan ke keranjang.'];
}

function spm_marketplace_render_rating(?array $summary): string {
    $fullStars = '<span class="spm-review-stars" role="img" aria-label="Lima bintang">'
        . '<span class="is-filled">★</span><span class="is-filled">★</span><span class="is-filled">★</span><span class="is-filled">★</span><span class="is-filled">★</span>'
        . '</span>';
    if (!$summary || (int)($summary['count']??0)<=0) {
        return $fullStars . '<span class="spm-review-empty">Belum ada ulasan</span>';
    }
    $rating=max(0,min(5,(float)$summary['rating']));
    return $fullStars . '<span class="spm-review-rating" aria-label="Rating aktual '.number_format($rating,1,',','.').' dari 5">'.number_format($rating,1,',','.').'</span><span class="spm-review-count">('.(int)$summary['count'].' ulasan)</span>';
}

function spm_marketplace_fitment_variants(int $productId, array $sizes): array {
    $variants=spm_ecom_product_variants($productId);
    $wanted=[];
    foreach ($sizes as $size) {
        $v=strtoupper(str_replace([' ','\t'], '', trim((string)$size)));
        if ($v!=='') $wanted[$v]=true;
    }
    $out=[];
    foreach ($variants as $variant) {
        $label=strtoupper(str_replace([' ','\t'], '', (string)($variant['variant_label']??'')));
        foreach (array_keys($wanted) as $size) {
            if ($label===$size || preg_match('/(?:^|[^0-9])'.preg_quote($size,'/').'(?:$|[^0-9])/',$label)) { $out[]=$variant; break; }
        }
    }
    return $out;
}


function spm_marketplace_category_rating_summary(int $categoryId): ?array {
    if ($categoryId<=0 || !spm_marketplace_table_ready('spm_product_reviews')) return null;
    global $pdo;
    try {
        $st=$pdo->prepare("SELECT AVG(r.rating) average_rating,COUNT(*) review_count FROM spm_product_reviews r INNER JOIN products p ON p.id=r.product_id WHERE p.category_id=? AND r.status='published'");
        $st->execute([$categoryId]); $r=$st->fetch(PDO::FETCH_ASSOC) ?: [];
        return (int)($r['review_count']??0)>0 ? ['rating'=>(float)$r['average_rating'],'count'=>(int)$r['review_count']] : null;
    } catch(Throwable $e) { return null; }
}

function spm_marketplace_add_flash_sale_item(int $saleId, int $variantId, int $quantity = 1): array {
    global $pdo;
    $quantity=max(1,min(20,$quantity));
    if (spm_marketplace_setting('flash_sale_enabled','0')!=='1') return ['success'=>false,'message'=>'Flash Sale sedang tidak aktif.'];
    try {
        $now=spm_marketplace_now();
        $st=$pdo->prepare("SELECT s.id,s.title,s.discount_type,s.discount_value,fi.product_id,fi.variant_id,fi.quantity_limit,fi.sold_quantity,v.sap_item_code FROM spm_marketplace_flash_sales s INNER JOIN spm_marketplace_flash_sale_items fi ON fi.flash_sale_id=s.id INNER JOIN spm_ecom_variants v ON v.id=fi.variant_id AND v.is_active=1 WHERE s.id=? AND fi.variant_id=? AND s.is_active=1 AND s.starts_at<=? AND s.ends_at>=? LIMIT 1");
        $st->execute([$saleId,$variantId,$now,$now]); $row=$st->fetch(PDO::FETCH_ASSOC);
        if(!$row) return ['success'=>false,'message'=>'Produk Flash Sale tidak tersedia.'];
        if($row['quantity_limit']!==null && (int)$row['sold_quantity']+$quantity>(int)$row['quantity_limit']) return ['success'=>false,'message'=>'Kuota Flash Sale tidak mencukupi.'];
        $cart=spm_ecom_cart();
        if (isset($cart[$variantId]) && (int)$cart[$variantId] > 0) return ['success'=>false,'message'=>'Varian ini sudah ada di keranjang. Hapus varian tersebut terlebih dahulu jika ingin menggunakan harga Flash Sale.'];
        if(!isset($cart[$variantId]) && count($cart)>=5) return ['success'=>false,'message'=>'Keranjang maksimal 5 jenis varian.'];
        $cart[$variantId]=$quantity;
        $_SESSION['spm_ecom_cart']=$cart; $_SESSION['spm_ecom_recommendation_cart']=[];
        $_SESSION['spm_marketplace_promotion']=['type'=>'flash_sale','id'=>$saleId,'variant_id'=>$variantId,'quantity'=>$quantity,'added_at'=>time()];
        unset($_SESSION['spm_marketplace_bundle']);
        return ['success'=>true,'message'=>'Produk Flash Sale ditambahkan. Diskon akan divalidasi kembali saat checkout.'];
    } catch(Throwable $e) { return ['success'=>false,'message'=>'Promo Flash Sale tidak dapat diperiksa.']; }
}

function spm_marketplace_checkout_promotion(array $rows): ?array {
    $session=$_SESSION['spm_marketplace_promotion']??null;
    if(!is_array($session)) return null;
    $type=(string)($session['type']??'');
    if($type==='bundle') {
        $bundle=spm_marketplace_get_bundle((int)($session['id']??0));
        if(!$bundle) return null;
        $actual=[]; foreach($rows as $row){ if(!empty($row['is_recommendation_only'])) return null; $id=(int)($row['variant_id']??0); if($id>0)$actual[$id]=(int)$row['quantity']; }
        $expected=[]; foreach($bundle['items'] as $it)$expected[(int)$it['variant_id']]=(int)$it['quantity']; ksort($actual);ksort($expected);
        if($actual!==$expected) return null;
        $promoItems=array_map(static fn($it)=>['sap_item_code'=>(string)$it['sap_item_code'],'quantity'=>(int)$it['quantity']],$bundle['items']);
        return ['type'=>'bundle','id'=>(int)$bundle['id'],'title'=>(string)$bundle['title'],'discount_type'=>(string)$bundle['discount_type'],'discount_value'=>(float)$bundle['discount_value'],'items'=>$promoItems];
    }
    if($type==='flash_sale') {
        $saleId=(int)($session['id']??0); $variantId=(int)($session['variant_id']??0); $qty=(int)($session['quantity']??0);
        if($saleId<=0||$variantId<=0||$qty<1) return null;
        $promo=spm_marketplace_active_flash_sale($saleId); if(!$promo)return null;
        $found=null; foreach($rows as $row){ if((int)($row['variant_id']??0)===$variantId && empty($row['is_recommendation_only']))$found=$row; }
        if(!$found || (int)$found['quantity']!==$qty) return null;
        $st=$GLOBALS['pdo']->prepare("SELECT v.sap_item_code FROM spm_marketplace_flash_sale_items fi INNER JOIN spm_ecom_variants v ON v.id=fi.variant_id WHERE fi.flash_sale_id=? AND fi.variant_id=? LIMIT 1"); $st->execute([$saleId,$variantId]); $code=(string)$st->fetchColumn(); if($code==='')return null;
        return ['type'=>'flash_sale','id'=>$saleId,'title'=>(string)$promo['title'],'discount_type'=>(string)$promo['discount_type'],'discount_value'=>(float)$promo['discount_value'],'items'=>[['sap_item_code'=>$code,'quantity'=>$qty]]];
    }
    return null;
}


/** Signed customer action bridge to the central order-status service. */
function spm_marketplace_call_central_order_action(string $orderNumber, string $customerPhone, string $action, string $reason = '', string $description = ''): array {
    $cfg = spm_ecom_config();
    $secret = (string)($cfg['central_integration_secret'] ?? '');
    if (strlen($secret) < 40 || !function_exists('curl_init')) return ['success'=>false,'message'=>'Layanan status pesanan belum dapat dihubungi.'];
    $payload = ['order_number'=>$orderNumber,'customer_phone'=>$customerPhone,'action'=>$action];
    if ($action === 'request_return') { $payload['reason']=$reason; $payload['description']=$description; }
    $raw = json_encode($payload, JSON_UNESCAPED_UNICODE|JSON_UNESCAPED_SLASHES);
    if (!is_string($raw)) return ['success'=>false,'message'=>'Data tindakan pesanan tidak dapat disiapkan.'];
    $ts=(string)time(); $nonce=bin2hex(random_bytes(16));
    $sig=hash_hmac('sha256',$ts."\n".$nonce."\n".hash('sha256',$raw),$secret);
    $ch=curl_init(rtrim((string)$cfg['central_base_url'],'/').'/api/website-order-action.php');
    curl_setopt_array($ch,[CURLOPT_POST=>true,CURLOPT_POSTFIELDS=>$raw,CURLOPT_HTTPHEADER=>['Content-Type: application/json','Accept: application/json','X-SPM-Timestamp: '.$ts,'X-SPM-Nonce: '.$nonce,'X-SPM-Signature: '.$sig],CURLOPT_RETURNTRANSFER=>true,CURLOPT_CONNECTTIMEOUT=>6,CURLOPT_TIMEOUT=>15,CURLOPT_SSL_VERIFYPEER=>true,CURLOPT_SSL_VERIFYHOST=>2]);
    $resp=curl_exec($ch); $status=(int)curl_getinfo($ch,CURLINFO_HTTP_CODE); curl_close($ch);
    $data=is_string($resp)?json_decode($resp,true):null;
    if ($status<200 || $status>=300 || !is_array($data) || empty($data['success'])) return ['success'=>false,'message'=>is_array($data)?(string)($data['message']??'Status pesanan belum dapat diperbarui.'):'Koneksi status pesanan gagal.'];
    return ['success'=>true,'message'=>(string)($data['message']??'Status pesanan berhasil diperbarui.')];
}

function spm_marketplace_customer_orders(array $customer, int $limit = 20): array {
    if (!spm_marketplace_table_ready('spm_marketplace_orders')) return [];
    global $pdo;
    $email=strtolower(trim((string)($customer['email']??'')));
    $phone=normalize_indonesian_phone((string)($customer['phone']??''),true);
    if ($email==='' && $phone==='') return [];
    try {
        $st=$pdo->prepare('SELECT mo.*,mr.status AS return_status,mr.reason AS return_reason,mr.admin_note AS return_admin_note,mr.requested_at AS return_requested_at,mr.resolved_at AS return_resolved_at FROM spm_marketplace_orders mo LEFT JOIN spm_marketplace_returns mr ON mr.central_order_number=mo.central_order_number WHERE (mo.customer_email<>\'\' AND mo.customer_email=?) OR (mo.customer_phone<>\'\' AND mo.customer_phone=?) ORDER BY mo.created_at DESC LIMIT ?');
        $st->bindValue(1,$email); $st->bindValue(2,$phone); $st->bindValue(3,max(1,min(50,$limit)),PDO::PARAM_INT); $st->execute();
        return $st->fetchAll(PDO::FETCH_ASSOC) ?: [];
    } catch(Throwable $e) { return []; }
}
