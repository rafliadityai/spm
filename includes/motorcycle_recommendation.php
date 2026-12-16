<?php
declare(strict_types=1);

function spm_motor_recommendation_catalog(): array {
    static $catalog = null;
    if (is_array($catalog)) return $catalog;
    $path = dirname(__DIR__) . '/data/fdr_motorcycle_recommendations.json';
    $data = json_decode(is_readable($path) ? (string)file_get_contents($path) : '', true);
    $catalog = is_array($data) && is_array($data['vehicles'] ?? null) ? $data : ['series'=>[], 'vehicles'=>[]];
    return $catalog;
}

function spm_motor_recommendation_fetch(string $vehicleId): array {
    $cfg = spm_ecom_config();
    $secret = (string)($cfg['central_integration_secret'] ?? '');
    if (strlen($secret) < 40) return ['success'=>false,'message'=>'Koneksi rekomendasi pusat belum dikonfigurasi. Periksa commerce.local.php.'];
    if (!function_exists('curl_init')) return ['success'=>false,'message'=>'Ekstensi cURL belum aktif pada server website.'];
    $raw = json_encode(['vehicle_id'=>$vehicleId], JSON_UNESCAPED_UNICODE | JSON_UNESCAPED_SLASHES);
    if (!is_string($raw)) return ['success'=>false,'message'=>'Gagal menyiapkan permintaan rekomendasi.'];
    $timestamp = (string)time();
    $nonce = bin2hex(random_bytes(16));
    $signature = hash_hmac('sha256', $timestamp . "\n" . $nonce . "\n" . hash('sha256', $raw), $secret);
    $url = $cfg['central_base_url'] . '/api/website-motorcycle-recommendations.php';
    $ch = curl_init($url);
    curl_setopt_array($ch, [
        CURLOPT_POST=>true,
        CURLOPT_POSTFIELDS=>$raw,
        CURLOPT_HTTPHEADER=>[
            'Content-Type: application/json', 'Accept: application/json',
            'X-SPM-Timestamp: '.$timestamp, 'X-SPM-Nonce: '.$nonce, 'X-SPM-Signature: '.$signature,
        ],
        CURLOPT_RETURNTRANSFER=>true,
        CURLOPT_CONNECTTIMEOUT=>10,
        CURLOPT_TIMEOUT=>35,
        CURLOPT_SSL_VERIFYPEER=>true,
        CURLOPT_SSL_VERIFYHOST=>2,
    ]);
    $response = curl_exec($ch);
    $curlError = curl_error($ch);
    $status = (int)curl_getinfo($ch, CURLINFO_HTTP_CODE);
    curl_close($ch);
    if (!is_string($response)) return ['success'=>false,'message'=>'Koneksi rekomendasi AIStarparts gagal: '.($curlError!==''?$curlError:'respons kosong')];
    $decoded = json_decode($response, true);
    if (!is_array($decoded)) return ['success'=>false,'message'=>'Respons rekomendasi AIStarparts tidak valid (HTTP '.$status.').'];
    if ($status < 200 || $status >= 300 || empty($decoded['success']) || !is_array($decoded['products'] ?? null)) {
        return ['success'=>false,'message'=>trim((string)($decoded['message'] ?? 'AIStarparts belum dapat memberikan rekomendasi.'))];
    }
    return ['success'=>true,'data'=>$decoded];
}

/** Attach a live central recommendation to a local website variant so cart.php can be used safely. */
function spm_motor_recommendation_attach_local_variants(array $centralItems): array {
    global $pdo;
    if (!$centralItems) return ['items'=>[], 'unlinked'=>0, 'message'=>''];
    if (!spm_ecom_tables_ready()) {
        $readOnly = array_map(static function(array $item): array {
            $item['variant_id'] = 0; $item['website_product_name'] = (string)($item['name'] ?? 'Ban FDR');
            $item['slug'] = ''; $item['image'] = ''; $item['variant_label'] = ''; $item['can_add_to_cart'] = false;
            return $item;
        }, $centralItems);
        return ['items'=>$readOnly, 'unlinked'=>count($centralItems), 'message'=>'Relasi keranjang katalog website belum siap. Admin perlu menjalankan sinkronisasi katalog otomatis.'];
    }
    $labelColumn = spm_ecom_variant_label_column();
    if ($labelColumn === null) return ['items'=>array_map(static function(array $item): array { $item['variant_id']=0; $item['website_product_name']=(string)($item['name']??'Ban FDR'); $item['slug']=''; $item['image']=''; $item['variant_label']=''; $item['can_add_to_cart']=false; return $item; }, $centralItems), 'unlinked'=>count($centralItems), 'message'=>'Kolom varian katalog website belum tersedia.'];

    $codes = [];
    foreach ($centralItems as $item) {
        $code = strtoupper(trim((string)($item['sap_item_code'] ?? '')));
        if ($code !== '') $codes[$code] = true;
    }
    if (!$codes) return ['items'=>[], 'unlinked'=>count($centralItems), 'message'=>'Kode SAP dari pusat tidak tersedia.'];

    $columns = spm_ecom_table_columns('spm_ecom_variants');
    $priceSql = spm_ecom_price_select_sql($columns, 'v', 'retail_price_ex_vat', 'retail_price');
    $baseSql = spm_ecom_price_select_sql($columns, 'v', 'retail_base_price_ex_vat', 'retail_base_price');
    $discountSql = isset($columns['retail_discount_label']) ? 'v.retail_discount_label' : "''";
    $labelSql = '`' . $labelColumn . '`';
    $placeholders = implode(',', array_fill(0, count($codes), '?'));
    $sql = "SELECT v.id AS variant_id, v.sap_item_code, v.{$labelSql} AS variant_label,
                   {$priceSql} AS local_price_ex_vat, {$baseSql} AS local_base_price_ex_vat,
                   {$discountSql} AS local_discount_label,
                   p.id AS product_id, p.name AS website_product_name, p.slug, p.image
            FROM spm_ecom_variants v
            INNER JOIN products p ON p.id=v.product_id
            WHERE UPPER(TRIM(v.sap_item_code)) IN ({$placeholders})
              AND v.is_active=1 AND p.is_active=1";
    $st = $pdo->prepare($sql);
    $st->execute(array_keys($codes));
    $localByCode = [];
    foreach ($st->fetchAll(PDO::FETCH_ASSOC) ?: [] as $row) {
        $localByCode[strtoupper(trim((string)$row['sap_item_code']))] = $row;
    }

    $items = [];
    $unlinked = 0;
    foreach ($centralItems as $central) {
        $code = strtoupper(trim((string)($central['sap_item_code'] ?? '')));
        $price = (float)($central['price_ex_vat'] ?? 0);
        $base = (float)($central['base_price_ex_vat'] ?? 0);
        if ($price <= 0) continue;
        if ($code === '' || !isset($localByCode[$code])) {
            $unlinked++;
            $items[] = array_merge($central, [
                'variant_id'=>0, 'website_product_name'=>(string)($central['name'] ?? 'Ban FDR'),
                'slug'=>'', 'image'=>'', 'variant_label'=>'', 'can_add_to_cart'=>false,
                'price_ex_vat'=>$price, 'base_price_ex_vat'=>$base > 0 ? $base : $price,
            ]);
            continue;
        }
        $local = $localByCode[$code];
        $items[] = array_merge($central, [
            'variant_id'=>(int)$local['variant_id'],
            'website_product_name'=>(string)$local['website_product_name'],
            'slug'=>(string)$local['slug'],
            'image'=>(string)($local['image'] ?? ''),
            'variant_label'=>(string)($local['variant_label'] ?? ''),
            'can_add_to_cart'=>true,
            'price_ex_vat'=>$price,
            'base_price_ex_vat'=>$base > 0 ? $base : $price,
        ]);
    }
    return ['items'=>$items, 'unlinked'=>$unlinked, 'message'=>''];
}


/** Return recommendation-only cart entries stored server-side in the session. */
function spm_motor_recommendation_cart(): array {
    $raw = $_SESSION['spm_ecom_recommendation_cart'] ?? [];
    if (!is_array($raw)) $raw = [];
    $items = [];
    foreach ($raw as $code => $row) {
        if (!is_array($row)) continue;
        $code = strtoupper(trim((string)$code));
        if ($code === '' || !preg_match('/^[A-Z0-9._+\/\- ]{1,100}$/', $code)) continue;
        $qty = filter_var($row['quantity'] ?? 1, FILTER_VALIDATE_INT);
        if ($qty === false || $qty < 1) continue;
        $row['sap_item_code'] = $code;
        $row['quantity'] = min(20, (int)$qty);
        $items[$code] = $row;
    }
    $_SESSION['spm_ecom_recommendation_cart'] = $items;
    return $items;
}

/**
 * Add a recommendation SKU only after re-fetching the selected vehicle's live
 * recommendation list from AIStarparts. No price, stock, or SKU is trusted
 * from browser POST data.
 */
function spm_motor_recommendation_add_to_cart(string $vehicleId, string $sapCode, int $quantity = 1): array {
    $vehicleId = trim($vehicleId);
    $sapCode = strtoupper(trim($sapCode));
    if ($vehicleId === '' || $sapCode === '' || !preg_match('/^[A-Z0-9._+\/\- ]{1,100}$/', $sapCode)) {
        return ['success'=>false, 'message'=>'Produk rekomendasi atau kode SAP tidak valid.'];
    }
    if ($quantity < 1 || $quantity > 20) return ['success'=>false, 'message'=>'Jumlah pembelian harus antara 1 sampai 20.'];

    // Always re-fetch from AIStarparts; never trust browser-supplied price or stock.
    $central = spm_motor_recommendation_fetch($vehicleId);
    if (empty($central['success']) || !is_array($central['data'] ?? null)) {
        return ['success'=>false, 'message'=>(string)($central['message'] ?? 'Tidak dapat memvalidasi produk ke AIStarparts. Silakan coba lagi.')];
    }
    return spm_motor_recommendation_store_validated_item($vehicleId, $sapCode, $quantity, $central);
}

/** Store only an item present in a freshly validated central recommendation response. */
function spm_motor_recommendation_store_validated_item(string $vehicleId, string $sapCode, int $quantity, array $central): array {
    $vehicleId = trim($vehicleId);
    $sapCode = strtoupper(trim($sapCode));
    if ($vehicleId === '' || $sapCode === '' || !preg_match('/^[A-Z0-9._+\/\- ]{1,100}$/', $sapCode) || $quantity < 1 || $quantity > 20) {
        return ['success'=>false, 'message'=>'Produk rekomendasi atau jumlah pembelian tidak valid.'];
    }
    if (empty($central['success']) || !is_array($central['data'] ?? null)) {
        return ['success'=>false, 'message'=>'Data validasi AIStarparts tidak tersedia. Silakan coba lagi.'];
    }
    $matched = null;
    foreach ((array)($central['data']['products'] ?? []) as $product) {
        if (!is_array($product)) continue;
        $candidate = strtoupper(trim((string)($product['sap_item_code'] ?? '')));
        if ($candidate !== '' && hash_equals($candidate, $sapCode)) { $matched = $product; break; }
    }
    if (!$matched) return ['success'=>false, 'message'=>'Produk ini tidak lagi tersedia pada rekomendasi motor tersebut. Silakan proses rekomendasi ulang.'];

    $price = (float)($matched['price_ex_vat'] ?? 0);
    $base = (float)($matched['base_price_ex_vat'] ?? 0);
    if ($price <= 0 || $base <= 0) return ['success'=>false, 'message'=>'Harga produk belum tersedia. Silakan coba lagi setelah sinkronisasi AIStarparts.'];

    // If this same SAP code already exists as a normal website variant in the
    // current cart, increase that local line instead of duplicating it.
    if (function_exists('spm_ecom_cart_rows')) {
        $localCart = spm_ecom_cart();
        foreach (spm_ecom_cart_rows() as $localRow) {
            if (strtoupper(trim((string)($localRow['sap_item_code'] ?? ''))) !== $sapCode) continue;
            $variantId = (int)($localRow['variant_id'] ?? 0);
            if ($variantId > 0) {
                $localCart[$variantId] = min(20, (int)($localCart[$variantId] ?? 0) + $quantity);
                $_SESSION['spm_ecom_cart'] = $localCart;
                return ['success'=>true, 'message'=>'Produk berhasil ditambahkan ke keranjang.'];
            }
        }
    }

    $localCart = spm_ecom_cart();
    $recommendationCart = spm_motor_recommendation_cart();
    if (!isset($recommendationCart[$sapCode]) && count($localCart) + count($recommendationCart) >= 5) {
        return ['success'=>false, 'message'=>'Keranjang maksimal 5 jenis varian. Selesaikan checkout dahulu.'];
    }

    $vehicle = (array)($central['data']['vehicle'] ?? []);
    $sizes = array_values(array_filter(array_map('strval', (array)($matched['matched_sizes'] ?? []))));
    $positions = array_values(array_filter(array_map('strval', (array)($matched['positions'] ?? []))));
    $variantLabel = trim(implode(' · ', array_filter([implode(' / ', $sizes), implode(' & ', $positions), trim((string)($matched['tyre_type'] ?? ''))])));
    $existingQty = (int)($recommendationCart[$sapCode]['quantity'] ?? 0);
    $recommendationCart[$sapCode] = [
        'sap_item_code' => $sapCode,
        'name' => trim((string)($matched['series'] ?? 'Ban FDR')) ?: 'Ban FDR',
        'series' => trim((string)($matched['series'] ?? 'Ban FDR')),
        'source_name' => trim((string)($matched['name'] ?? '')),
        'variant_label' => $variantLabel,
        'matched_sizes' => $sizes,
        'positions' => $positions,
        'tyre_type' => trim((string)($matched['tyre_type'] ?? '')),
        'vehicle_id' => $vehicleId,
        'vehicle_name' => trim((string)($vehicle['make'] ?? '') . ' ' . (string)($vehicle['model'] ?? '')),
        'retail_price' => (int)round($price),
        'retail_base_price' => (int)round(max($base, $price)),
        'retail_discount_label' => trim((string)($matched['discount_label'] ?? '')),
        'quantity' => min(20, $existingQty + $quantity),
        'image' => '',
        'slug' => '',
    ];
    $_SESSION['spm_ecom_recommendation_cart'] = $recommendationCart;
    return ['success'=>true, 'message'=>'Produk berhasil ditambahkan ke keranjang.'];
}

/** Convert validated recommendation session entries into checkout-compatible rows. */
function spm_motor_recommendation_cart_rows(): array {
    $rows = [];
    foreach (spm_motor_recommendation_cart() as $code => $item) {
        $rows[] = [
            'variant_id' => 0,
            'cart_key' => 'sap:' . $code,
            'is_recommendation_only' => true,
            'sap_item_code' => $code,
            'name' => (string)($item['name'] ?? 'Ban FDR'),
            'variant_label' => (string)($item['variant_label'] ?? ''),
            'retail_price' => (float)($item['retail_price'] ?? 0),
            'retail_base_price' => (float)($item['retail_base_price'] ?? 0),
            'retail_discount_label' => (string)($item['retail_discount_label'] ?? ''),
            'quantity' => (int)($item['quantity'] ?? 1),
            'image' => '',
            'slug' => '',
            'vehicle_name' => (string)($item['vehicle_name'] ?? ''),
            'source_name' => (string)($item['source_name'] ?? ''),
        ];
    }
    return $rows;
}
