<?php
declare(strict_types=1);

require_once dirname(__DIR__) . '/config.php';
require_once dirname(__DIR__) . '/includes/functions.php';

function spm_ecom_config(): array {
    static $config = null;
    if (is_array($config)) return $config;
    $file = dirname(__DIR__) . '/commerce.local.php';
    $local = is_file($file) ? require $file : [];
    if (!is_array($local)) $local = [];
    $base = trim((string)($local['central_base_url'] ?? 'https://order.starpartsmotor.com'));
    if (!preg_match('~^https://[a-z0-9.-]+(?::\d+)?$~i', $base)) $base = 'https://order.starpartsmotor.com';
    $config = [
        'central_base_url' => rtrim($base, '/'),
        'central_integration_secret' => trim((string)($local['central_integration_secret'] ?? '')),
    ];
    return $config;
}

function spm_ecom_table_columns(string $table): array {
    static $cache = [];
    $allowed = ['spm_ecom_variants', 'spm_ecom_customers', 'spm_ecom_sap_items'];
    if (!in_array($table, $allowed, true)) return [];
    if (array_key_exists($table, $cache)) return $cache[$table];
    global $pdo;
    try {
        $st = $pdo->prepare('SELECT COLUMN_NAME FROM information_schema.columns WHERE table_schema=DATABASE() AND table_name=?');
        $st->execute([$table]);
        $cache[$table] = array_fill_keys(array_map('strval', $st->fetchAll(PDO::FETCH_COLUMN) ?: []), true);
    } catch (Throwable $e) {
        $cache[$table] = [];
    }
    return $cache[$table];
}

function spm_ecom_has_column(string $table, string $column): bool {
    return isset(spm_ecom_table_columns($table)[$column]);
}

/**
 * Select an ex-VAT display price. New snapshots use dedicated ex-VAT columns;
 * existing Phase 1D snapshots are converted from their VAT-inclusive values
 * until the next central catalogue synchronization fills the new columns.
 */
function spm_ecom_price_select_sql(array $columns, string $alias, string $exVatColumn, string $legacyInclusiveColumn): string {
    $prefix = $alias !== '' ? $alias . '.' : '';
    $exVat = isset($columns[$exVatColumn]) ? $prefix . '`' . $exVatColumn . '`' : null;
    $legacy = isset($columns[$legacyInclusiveColumn]) ? $prefix . '`' . $legacyInclusiveColumn . '`' : null;
    if ($exVat !== null && $legacy !== null) return 'COALESCE(NULLIF(' . $exVat . ',0), ROUND(' . $legacy . ' / 1.11))';
    if ($exVat !== null) return $exVat;
    if ($legacy !== null) return 'ROUND(' . $legacy . ' / 1.11)';
    return 'NULL';
}

function spm_ecom_variant_label_column(): ?string {
    $columns = spm_ecom_table_columns('spm_ecom_variants');
    if (isset($columns['variant_label'])) return 'variant_label';
    // Compatibility with Ecommerce Phase 21 schema already installed before the central bridge.
    if (isset($columns['variant_name'])) return 'variant_name';
    return null;
}

function spm_ecom_customer_status_column(): ?string {
    $columns = spm_ecom_table_columns('spm_ecom_customers');
    if (isset($columns['status'])) return 'status';
    // Compatibility with Ecommerce Phase 21 schema (account_status: active/pending/rejected).
    if (isset($columns['account_status'])) return 'account_status';
    return null;
}

function spm_ecom_customer_status_normalize($status, ?string $statusColumn = null): string {
    $value = strtolower(trim((string)$status));
    if (($statusColumn ?? spm_ecom_customer_status_column()) === 'account_status' && $value === 'active') return 'approved';
    return $value;
}

function spm_ecom_customer_status_db_value(string $status, ?string $statusColumn = null): string {
    $column = $statusColumn ?? spm_ecom_customer_status_column();
    if ($column === 'account_status') {
        if ($status === 'approved') return 'active';
        // The legacy enum has no suspended value. Rejected is the safe inactive equivalent.
        if ($status === 'suspended') return 'rejected';
    }
    return $status;
}

function spm_ecom_supported_customer_statuses(): array {
    return spm_ecom_customer_status_column() === 'account_status'
        ? ['pending', 'approved', 'rejected']
        : ['pending', 'approved', 'rejected', 'suspended'];
}

function spm_ecom_tables_ready(): bool {
    static $ready = null;
    if ($ready !== null) return $ready;
    $ready = spm_ecom_variant_label_column() !== null
        && spm_ecom_customer_status_column() !== null
        && spm_ecom_has_column('spm_ecom_variants', 'sap_item_code')
        && spm_ecom_has_column('spm_ecom_variants', 'product_id')
        && spm_ecom_has_column('spm_ecom_customers', 'password_hash');
    return $ready;
}

function spm_ecom_product_variants(int $productId): array {
    if ($productId <= 0 || !spm_ecom_tables_ready()) return [];
    global $pdo;
    $labelColumn = spm_ecom_variant_label_column();
    if ($labelColumn === null) return [];
    $labelSql = '`' . $labelColumn . '`';
    $columns = spm_ecom_table_columns('spm_ecom_variants');
    $priceSql = spm_ecom_price_select_sql($columns, '', 'retail_price_ex_vat', 'retail_price');
    $basePriceSql = spm_ecom_price_select_sql($columns, '', 'retail_base_price_ex_vat', 'retail_base_price');
    $discountLabelSql = isset($columns['retail_discount_label']) ? 'retail_discount_label' : "''";
    $priceSyncedSql = isset($columns['price_synced_at']) ? 'price_synced_at' : 'NULL';
    $st = $pdo->prepare("SELECT id, product_id, {$labelSql} AS variant_label, sap_item_code, {$priceSql} AS retail_price, {$basePriceSql} AS retail_base_price, {$discountLabelSql} AS retail_discount_label, {$priceSyncedSql} AS price_synced_at FROM spm_ecom_variants WHERE product_id=? AND is_active=1 AND sap_item_code IS NOT NULL AND TRIM(sap_item_code)<>'' ORDER BY sort_order ASC, {$labelSql} ASC, id ASC");
    $st->execute([$productId]);
    return $st->fetchAll(PDO::FETCH_ASSOC) ?: [];
}

function spm_ecom_money(mixed $amount): string {
    return is_numeric($amount) && (float)$amount > 0
        ? 'Rp' . number_format((float)$amount, 0, ',', '.')
        : '';
}

/** Customer-facing retail price. Stored and checkout values remain ex-VAT. */
function spm_ecom_price_with_vat(mixed $amount): float {
    if (!is_numeric($amount) || (float)$amount <= 0) return 0.0;
    return (float)round((float)$amount * 1.11);
}

function spm_ecom_money_inclusive(mixed $amount): string {
    $inclusive = spm_ecom_price_with_vat($amount);
    return $inclusive > 0 ? spm_ecom_money($inclusive) : '';
}

function spm_ecom_add_form(array $variants, string $productName, string $cssClass = ''): void {
    if (!$variants) {
        echo '<div class="spm-ecom-unmapped">Pembelian online untuk produk ini belum tersedia. Silakan <a href="' . e(site_url('contact.php')) . '">hubungi tim Starparts</a>.</div>';
        return;
    }
    echo '<form class="spm-ecom-buybox ' . e($cssClass) . '" method="post" action="' . e(site_url('cart.php')) . '">';
    echo '<input type="hidden" name="action" value="add">' . csrf_input();
    echo '<label for="spm-ecom-variant-' . e((string)($variants[0]['id'] ?? '0')) . '">Pilih ukuran / varian</label><select id="spm-ecom-variant-' . e((string)($variants[0]['id'] ?? '0')) . '" name="variant_id" required data-spm-price-select>';
    foreach ($variants as $variant) {
        $label = trim((string)($variant['variant_label'] ?? ''));
        if ($label === '') $label = $productName;
        $price = is_numeric($variant['retail_price'] ?? null) && (float)$variant['retail_price'] > 0 ? number_format((float)$variant['retail_price'], 2, '.', '') : '';
        $base = is_numeric($variant['retail_base_price'] ?? null) && (float)$variant['retail_base_price'] > 0 ? number_format((float)$variant['retail_base_price'], 2, '.', '') : '';
        $discount = trim((string)($variant['retail_discount_label'] ?? ''));
        $synced = trim((string)($variant['price_synced_at'] ?? ''));
        // Show each variant's own synced retail price including VAT directly in the option label.
        // Keep the original variant ID and data attributes unchanged for cart/price refresh logic.
        $optionPrice = is_numeric($variant['retail_price'] ?? null) ? (float)$variant['retail_price'] : 0.0;
        $optionLabel = $label . ' — ' . ($optionPrice > 0 ? spm_ecom_money_inclusive($optionPrice) : 'Harga belum tersedia');
        if ($optionPrice > 0 && is_numeric($variant['retail_base_price'] ?? null) && (float)$variant['retail_base_price'] > $optionPrice) {
            $optionLabel .= ' · ' . ($discount !== '' ? $discount : 'Promo');
        }
        echo '<option value="' . (int)$variant['id'] . '" data-retail-price="' . e($price) . '" data-retail-base="' . e($base) . '" data-discount-label="' . e($discount) . '" data-price-synced="' . e($synced) . '">' . e($optionLabel) . '</option>';
    }
    $first = $variants[0];
    $firstPrice = is_numeric($first['retail_price'] ?? null) ? (float)$first['retail_price'] : null;
    $firstBase = is_numeric($first['retail_base_price'] ?? null) ? (float)$first['retail_base_price'] : null;
    $hasPrice = $firstPrice !== null && $firstPrice > 0;
    $hasDiscount = $hasPrice && $firstBase !== null && $firstBase > $firstPrice;
    $syncAt = trim((string)($first['price_synced_at'] ?? ''));
    $syncText = $syncAt !== '' ? 'Diperbarui ' . date('d/m/Y H:i', strtotime($syncAt) ?: time()) : 'Harga tersinkron dari AIStarparts';
    echo '</select>';
    echo '<div class="spm-ecom-pricebox" data-spm-pricebox aria-live="polite">';
    echo '<span class="spm-ecom-price-caption">Harga</span>';
    echo '<div class="spm-ecom-price-values"><del data-spm-base-price' . ($hasDiscount ? '' : ' hidden') . '>' . ($hasDiscount ? e(spm_ecom_money_inclusive($firstBase)) : '') . '</del><strong data-spm-final-price>' . ($hasPrice ? e(spm_ecom_money_inclusive($firstPrice)) : 'Harga belum tersedia') . '</strong><span class="spm-ecom-discount" data-spm-discount' . ($hasDiscount ? '' : ' hidden') . '>' . ($hasDiscount ? e(trim((string)($first['retail_discount_label'] ?? 'Diskon'))) : '') . '</span></div>';
    echo '<small data-spm-price-note>' . e($hasPrice ? $syncText : 'Harga akan dikonfirmasi saat checkout') . '</small>';
    echo '</div>';
    echo '<div class="spm-ecom-buyrow"><label>Jumlah <input type="number" name="quantity" min="1" max="20" value="1" required></label><button type="submit"><i class="fa-solid fa-cart-plus"></i> Tambah ke Keranjang</button></div>';
    echo '</form>';
    echo '<script>(function(){var form=document.currentScript&&document.currentScript.previousElementSibling;if(!form||!form.matches(".spm-ecom-buybox"))return;var select=form.querySelector("[data-spm-price-select]"),base=form.querySelector("[data-spm-base-price]"),final=form.querySelector("[data-spm-final-price]"),discount=form.querySelector("[data-spm-discount]"),note=form.querySelector("[data-spm-price-note]");if(!select||!final)return;var money=function(v){var n=Number(v);return n>0?new Intl.NumberFormat("id-ID",{style:"currency",currency:"IDR",maximumFractionDigits:0}).format(Math.round(n*1.11)):"";};var update=function(){var o=select.options[select.selectedIndex],p=o.dataset.retailPrice,b=o.dataset.retailBase,has=Number(p)>0,disc=has&&Number(b)>Number(p);final.textContent=has?money(p):"Harga belum tersedia";if(base){base.textContent=disc?money(b):"";base.hidden=!disc;}if(discount){discount.textContent=disc?(o.dataset.discountLabel||"Promo"):"";discount.hidden=!disc;}if(note){var dt=o.dataset.priceSynced||"";note.textContent=has?(dt?"Diperbarui "+dt:"Harga katalog Starparts"):"Harga akan dikonfirmasi saat checkout";}};select.addEventListener("change",update);update();})();</script>';
}

function spm_ecom_cart(): array {
    $cart = $_SESSION['spm_ecom_cart'] ?? [];
    if (!is_array($cart)) $cart = [];
    $normalized = [];
    foreach ($cart as $id => $qty) {
        $id = filter_var($id, FILTER_VALIDATE_INT);
        $qty = filter_var($qty, FILTER_VALIDATE_INT);
        if ($id !== false && $id > 0 && $qty !== false && $qty > 0) $normalized[(int)$id] = min(20, (int)$qty);
    }
    $_SESSION['spm_ecom_cart'] = $normalized;
    return $normalized;
}

function spm_ecom_cart_count(): int {
    $count = array_sum(spm_ecom_cart());
    $recommendations = $_SESSION['spm_ecom_recommendation_cart'] ?? [];
    if (is_array($recommendations)) {
        foreach ($recommendations as $item) {
            if (!is_array($item)) continue;
            $qty = filter_var($item['quantity'] ?? 0, FILTER_VALIDATE_INT);
            if ($qty !== false && $qty > 0) $count += min(20, (int)$qty);
        }
    }
    return $count;
}

function spm_ecom_cart_rows(): array {
    if (!spm_ecom_tables_ready()) return [];
    $cart = spm_ecom_cart();
    if (!$cart) return [];
    global $pdo;
    $labelColumn = spm_ecom_variant_label_column();
    if ($labelColumn === null) return [];
    $labelSql = '`' . $labelColumn . '`';
    $columns = spm_ecom_table_columns('spm_ecom_variants');
    $priceSql = spm_ecom_price_select_sql($columns, 'v', 'retail_price_ex_vat', 'retail_price');
    $basePriceSql = spm_ecom_price_select_sql($columns, 'v', 'retail_base_price_ex_vat', 'retail_base_price');
    $discountLabelSql = isset($columns['retail_discount_label']) ? 'v.retail_discount_label' : "''";
    $priceSyncedSql = isset($columns['price_synced_at']) ? 'v.price_synced_at' : 'NULL';
    $ids = array_keys($cart);
    $marks = implode(',', array_fill(0, count($ids), '?'));
    $st = $pdo->prepare("SELECT v.id AS variant_id, v.{$labelSql} AS variant_label, v.sap_item_code, {$priceSql} AS retail_price, {$basePriceSql} AS retail_base_price, {$discountLabelSql} AS retail_discount_label, {$priceSyncedSql} AS price_synced_at, p.id AS product_id, p.name, p.slug, p.image, p.is_active FROM spm_ecom_variants v INNER JOIN products p ON p.id=v.product_id WHERE v.id IN ($marks) AND v.is_active=1 AND v.sap_item_code IS NOT NULL AND TRIM(v.sap_item_code)<>'' AND p.is_active=1");
    $st->execute($ids);
    $rows = [];
    foreach ($st->fetchAll(PDO::FETCH_ASSOC) ?: [] as $row) {
        $row['quantity'] = (int)($cart[(int)$row['variant_id']] ?? 1);
        $rows[] = $row;
    }
    return $rows;
}

function spm_ecom_current_customer(): ?array {
    if (empty($_SESSION['spm_ecom_customer_id']) || !spm_ecom_tables_ready()) return null;
    global $pdo;
    $statusColumn = spm_ecom_customer_status_column();
    if ($statusColumn === null) return null;
    $statusSql = '`' . $statusColumn . '`';
    $st = $pdo->prepare("SELECT id,company_name,contact_name,email,phone,password_hash,{$statusSql} AS raw_status FROM spm_ecom_customers WHERE id=? LIMIT 1");
    $st->execute([(int)$_SESSION['spm_ecom_customer_id']]);
    $row = $st->fetch(PDO::FETCH_ASSOC);
    if (!$row) { unset($_SESSION['spm_ecom_customer_id']); return null; }
    $row['status'] = spm_ecom_customer_status_normalize($row['raw_status'] ?? '', $statusColumn);
    unset($row['raw_status'], $row['password_hash']);
    return $row;
}

function spm_ecom_central_checkout(array $items, ?array $customer): array {
    $cfg = spm_ecom_config();
    $secret = (string)$cfg['central_integration_secret'];
    if (strlen($secret) < 40) return ['success'=>false,'message'=>'Koneksi checkout pusat belum dikonfigurasi. Admin perlu mengisi commerce.local.php terlebih dahulu.'];
    if (!function_exists('curl_init')) return ['success'=>false,'message'=>'Ekstensi cURL belum aktif pada server website.'];
    if (!$items || count($items) > 5) return ['success'=>false,'message'=>'Keranjang harus berisi 1 sampai 5 varian berbeda.'];
    $payload = [
        'items' => array_map(static fn(array $row): array => ['sap_item_code'=>(string)$row['sap_item_code'],'quantity'=>(int)$row['quantity']], $items),
        'customer_type' => ($customer && ($customer['status'] ?? '') === 'approved') ? 'retail' : 'personal',
        'customer_number' => ($customer && ($customer['status'] ?? '') === 'approved') ? (string)$customer['phone'] : '',
        'customer_name' => ($customer && ($customer['status'] ?? '') === 'approved') ? (string)$customer['contact_name'] : '',
        'customer_email' => ($customer && ($customer['status'] ?? '') === 'approved') ? (string)$customer['email'] : '',
        'fulfillment_method' => 'delivery',
    ];
    $raw = json_encode($payload, JSON_UNESCAPED_UNICODE | JSON_UNESCAPED_SLASHES);
    if (!is_string($raw)) return ['success'=>false,'message'=>'Gagal menyiapkan payload checkout.'];
    $timestamp = (string)time();
    $nonce = bin2hex(random_bytes(16));
    $signature = hash_hmac('sha256', $timestamp . "\n" . $nonce . "\n" . hash('sha256', $raw), $secret);
    $url = $cfg['central_base_url'] . '/api/website-checkout-link.php';
    $ch = curl_init($url);
    curl_setopt_array($ch, [
        CURLOPT_POST => true,
        CURLOPT_POSTFIELDS => $raw,
        CURLOPT_HTTPHEADER => [
            'Content-Type: application/json',
            'Accept: application/json',
            'X-SPM-Timestamp: ' . $timestamp,
            'X-SPM-Nonce: ' . $nonce,
            'X-SPM-Signature: ' . $signature,
        ],
        CURLOPT_RETURNTRANSFER => true,
        CURLOPT_CONNECTTIMEOUT => 8,
        CURLOPT_TIMEOUT => 20,
        CURLOPT_SSL_VERIFYPEER => true,
        CURLOPT_SSL_VERIFYHOST => 2,
    ]);
    $response = curl_exec($ch);
    $curlError = curl_error($ch);
    $status = (int)curl_getinfo($ch, CURLINFO_HTTP_CODE);
    curl_close($ch);
    if (!is_string($response)) return ['success'=>false,'message'=>'Koneksi ke checkout pusat gagal: ' . ($curlError !== '' ? $curlError : 'respons kosong')];
    $decoded = json_decode($response, true);
    if (!is_array($decoded)) return ['success'=>false,'message'=>'Checkout pusat mengirim respons yang tidak dikenali (HTTP ' . $status . ').'];
    if ($status < 200 || $status >= 300 || empty($decoded['success']) || empty($decoded['checkout_url'])) {
        return ['success'=>false,'message'=>trim((string)($decoded['message'] ?? 'Checkout pusat menolak keranjang.'))];
    }
    $checkoutUrl = (string)$decoded['checkout_url'];
    $host = strtolower((string)(parse_url($checkoutUrl, PHP_URL_HOST) ?: ''));
    if ($host !== strtolower((string)(parse_url($cfg['central_base_url'], PHP_URL_HOST) ?: ''))) return ['success'=>false,'message'=>'Alamat checkout pusat tidak cocok dengan domain yang dikonfigurasi.'];
    return ['success'=>true,'checkout_url'=>$checkoutUrl];
}



/** Check only the fixed set of optional legacy catalog tables used by this bridge. */
function spm_ecom_optional_table_exists(string $table): bool {
    static $cache = [];
    $allowed = ['spm_ecom_sap_items', 'fdr_product_details'];
    if (!in_array($table, $allowed, true)) return false;
    if (array_key_exists($table, $cache)) return $cache[$table];
    global $pdo;
    try {
        $st = $pdo->prepare('SELECT 1 FROM information_schema.tables WHERE table_schema=DATABASE() AND table_name=? LIMIT 1');
        $st->execute([$table]);
        $cache[$table] = (bool)$st->fetchColumn();
    } catch (Throwable $e) {
        $cache[$table] = false;
    }
    return $cache[$table];
}

function spm_ecom_central_catalog_page(int $page, int $perPage = 700): array {
    $cfg = spm_ecom_config();
    $secret = (string)($cfg['central_integration_secret'] ?? '');
    if (strlen($secret) < 40) return ['success'=>false,'message'=>'Koneksi katalog pusat belum dikonfigurasi. Periksa commerce.local.php.'];
    if (!function_exists('curl_init')) return ['success'=>false,'message'=>'Ekstensi cURL belum aktif pada server website.'];
    $payload = ['page'=>max(1,$page),'per_page'=>max(100,min(1000,$perPage))];
    $raw = json_encode($payload, JSON_UNESCAPED_UNICODE | JSON_UNESCAPED_SLASHES);
    if (!is_string($raw)) return ['success'=>false,'message'=>'Gagal menyiapkan request katalog.'];
    $timestamp = (string)time();
    $nonce = bin2hex(random_bytes(16));
    $signature = hash_hmac('sha256',$timestamp."\n".$nonce."\n".hash('sha256',$raw),$secret);
    $url = $cfg['central_base_url'] . '/api/website-catalog.php';
    $ch = curl_init($url);
    curl_setopt_array($ch,[
        CURLOPT_POST=>true,
        CURLOPT_POSTFIELDS=>$raw,
        CURLOPT_HTTPHEADER=>[
            'Content-Type: application/json',
            'Accept: application/json',
            'X-SPM-Timestamp: '.$timestamp,
            'X-SPM-Nonce: '.$nonce,
            'X-SPM-Signature: '.$signature,
        ],
        CURLOPT_RETURNTRANSFER=>true,
        CURLOPT_CONNECTTIMEOUT=>10,
        CURLOPT_TIMEOUT=>45,
        CURLOPT_SSL_VERIFYPEER=>true,
        CURLOPT_SSL_VERIFYHOST=>2,
    ]);
    $response = curl_exec($ch);
    $curlError = curl_error($ch);
    $status = (int)curl_getinfo($ch,CURLINFO_HTTP_CODE);
    curl_close($ch);
    if (!is_string($response)) return ['success'=>false,'message'=>'Koneksi katalog AIStarparts gagal: '.($curlError!==''?$curlError:'respons kosong')];
    $decoded = json_decode($response,true);
    if (!is_array($decoded)) return ['success'=>false,'message'=>'Respons katalog AIStarparts tidak valid (HTTP '.$status.').'];
    if ($status<200 || $status>=300 || empty($decoded['success']) || !is_array($decoded['products']??null)) {
        return ['success'=>false,'message'=>trim((string)($decoded['message']??'AIStarparts menolak permintaan katalog.'))];
    }
    return ['success'=>true,'data'=>$decoded];
}

function spm_ecom_central_catalog_all(): array {
    $all = [];
    $seen = [];
    $page = 1;
    $perPage = 700;
    $expectedTotal = null;
    do {
        $result = spm_ecom_central_catalog_page($page,$perPage);
        if (empty($result['success'])) return ['success'=>false,'message'=>(string)($result['message']??'Gagal membaca katalog AIStarparts.')];
        $data = $result['data'];
        $reportedTotal = max(0,(int)($data['total']??0));
        if ($expectedTotal === null) $expectedTotal = $reportedTotal;
        elseif ($reportedTotal !== $expectedTotal) return ['success'=>false,'message'=>'Jumlah katalog AIStarparts berubah saat proses pembacaan. Sinkronisasi dibatalkan agar data tidak setengah tersalin.'];
        foreach (($data['products']??[]) as $row) {
            if (!is_array($row)) continue;
            $code = trim((string)($row['sap_item_code']??''));
            $name = trim((string)($row['name']??''));
            if ($code==='' || $name==='' || isset($seen[$code])) continue;
            $seen[$code] = true;
            $row['sap_item_code'] = $code;
            $all[] = $row;
        }
        $page++;
        if ($page>30) return ['success'=>false,'message'=>'Katalog AIStarparts melebihi batas halaman sinkronisasi yang aman.'];
    } while (count($all)<$expectedTotal && count($data['products']??[])>0);
    if (!$all) return ['success'=>false,'message'=>'AIStarparts tidak mengirim produk SAP aktif yang dapat disinkronkan. Tidak ada data website yang diubah.'];
    if ($expectedTotal>0 && count($all)<$expectedTotal) return ['success'=>false,'message'=>'Data katalog yang diterima belum lengkap. Sinkronisasi dibatalkan tanpa mengubah mapping aktif.'];
    return ['success'=>true,'products'=>$all,'total'=>$expectedTotal];
}

function spm_ecom_match_normalize(string $value, bool $removeTireSize = true): string {
    $value = html_entity_decode(strip_tags($value), ENT_QUOTES | ENT_HTML5, 'UTF-8');
    if (function_exists('iconv')) {
        $ascii = @iconv('UTF-8', 'ASCII//TRANSLIT//IGNORE', $value);
        if (is_string($ascii)) $value = $ascii;
    }
    $value = strtoupper($value);

    // Canonicalize the numbered SPORT MP series used by the website and SAP.
    // The numeric series number remains a distinct token (MP 27 != MP 57).
    $value = preg_replace('/(?<![A-Z0-9])SPORT[\s_-]*MP[\s_-]*(27|57|76|96)(?![A-Z0-9])/', 'SPORT MP $1', $value) ?? $value;

    // SAP frequently stores Osram wattage as 100/90W, 60/55W, 35/35W,
    // while the image/catalogues use compact forms such as 10090W or 6055W.
    $value = preg_replace_callback('/(?<![A-Z0-9])(\d{2,3})(\d{2})W\b/', static fn(array $m): string => $m[1] . '/' . $m[2] . 'W', $value) ?? $value;

    // SAP's structured PATTERN field removes spaces from some known FDR names.
    $aliases = [
        'COSSAPRO' => 'COSSA PRO',
        'CITYFORCE' => 'CITY FORCE',
        'CITYPOWER' => 'CITY POWER',
        'CITYGO' => 'CITY GO',
        'SPORTXREVO' => 'SPORT XR EVO',
        'SPORTXR' => 'SPORT XR',
        'SPORTXT' => 'SPORT XT',
        'SPORTFR' => 'SPORT FR',
        'SPORTMP' => 'SPORT MP',
        'SPORTXTRACE' => 'SPORT X TRACE',
        'FACIOEST' => 'FACIO EST',
    ];
    foreach ($aliases as $from => $to) {
        $value = preg_replace('/(?<![A-Z0-9])' . preg_quote($from, '/') . '(?![A-Z0-9])/', $to, $value) ?? $value;
    }

    if ($removeTireSize) {
        $value = preg_replace('/(?<!\d)(?:\d{1,2}[.,]\d{1,2}|\d{2,3}\s*\/\s*\d{2,3})\s*-\s*\d{2,3}(?!\d)/', ' ', $value) ?? $value;
    }
    $value = preg_replace('/[^A-Z0-9]+/', ' ', $value) ?? $value;
    return trim(preg_replace('/\s+/', ' ', $value) ?? $value);
}

function spm_ecom_match_tokens(string $value, bool $removeTireSize = true): array {
    $normalized = spm_ecom_match_normalize($value, $removeTireSize);
    if ($normalized === '') return [];
    $stop = array_fill_keys([
        'FDR','OSRAM','TIRE','TIRES','TYRE','TYRES','BAN','MOTOR','MCTR','LUAR','LAMP','LAMPU',
        'PRODUCT','PRODUK','TL','TT','TTR','TTRP','TLRP','TUBELESS','ULTIMATE','SPORT'
    ], true);
    $tokens = [];
    foreach (explode(' ', $normalized) as $token) {
        if ($token === '' || isset($stop[$token])) continue;
        $tokens[$token] = true;
    }
    return array_keys($tokens);
}

function spm_ecom_tokens_equal(array $left, array $right): bool {
    // PHP converts numeric-string array keys (e.g. "27") to integers in array_keys().
    // Normalize token scalar types before strict comparison so MP 27 matches MP-27.
    $left = array_map('strval', $left);
    $right = array_map('strval', $right);
    sort($left, SORT_STRING);
    sort($right, SORT_STRING);
    return $left !== [] && $left === $right;
}

function spm_ecom_tokens_are_subset(array $needles, array $haystack): bool {
    if (!$needles) return false;
    $available = array_fill_keys($haystack, true);
    foreach ($needles as $needle) if (!isset($available[$needle])) return false;
    return true;
}

function spm_ecom_extract_tire_sizes(string $text): array {
    if ($text === '') return [];
    // Supports metric tyres (90/80-17), inch tyres (2.50-17), and inner-tube
    // ranges written by SAP with decimal commas (3,00/3,25-17).
    $pattern = '/(?<!\d)((?:\d{1,2}[.,]\d{1,2}\s*\/\s*\d{1,2}[.,]\d{1,2}|\d{2,3}\s*\/\s*\d{2,3}|\d{1,2}[.,]\d{1,2})\s*-\s*\d{2,3})(?!\d)/';
    preg_match_all($pattern, $text, $matches);
    $out = [];
    foreach (($matches[1] ?? []) as $match) {
        $size = str_replace(',', '.', preg_replace('/\s+/', '', trim((string)$match)) ?? '');
        if ($size !== '') $out[$size] = $size;
    }
    return array_values($out);
}

function spm_ecom_detect_tire_type(string $text): string {
    $value = strtoupper(html_entity_decode(strip_tags($text), ENT_QUOTES | ENT_HTML5, 'UTF-8'));
    if (preg_match('/\bTL(?:R|RP)?\b|TUBELESS/', $value)) return 'TL';
    if (preg_match('/\bTT(?:R|RP)?\b|TUBE[- ]?TYPE/', $value)) return 'TT';
    return '';
}

function spm_ecom_sap_tire_type(array $row): string {
    $jenis = strtoupper(trim((string)($row['sap_jenis'] ?? '')));
    // SAP's type field may contain TL/TLR/TLRP or TT/TTR/TTRP compact codes.
    // All of these describe the same public TL/TT variant families.
    if (preg_match('/^(?:TL|TLR|TLRP)$|\bTUBELESS\b/', $jenis)) return 'TL';
    if (preg_match('/^(?:TT|TTR|TTRP)$|\bTUBE[- ]?TYPE\b/', $jenis)) return 'TT';
    if ($jenis === 'TB' || strpos($jenis, 'BAN DALAM') !== false) return 'TB';
    return spm_ecom_detect_tire_type((string)($row['name'] ?? ''));
}

function spm_ecom_extract_tire_size_requests(string $text, string $defaultType = ''): array {
    $text = preg_replace('/<\s*br\s*\/?>|<\s*\/\s*(?:li|p|div)\s*>|<\s*li\b[^>]*>/i', "\n", $text) ?? $text;
    $text = html_entity_decode(strip_tags($text), ENT_QUOTES | ENT_HTML5, 'UTF-8');
    $segments = preg_split('/[\r\n;|•]+/', $text) ?: [$text];
    $requests = [];
    foreach ($segments as $segment) {
        $sizes = spm_ecom_extract_tire_sizes((string)$segment);
        if (!$sizes) continue;
        $type = spm_ecom_detect_tire_type((string)$segment);
        if ($type === '' && in_array($defaultType, ['TL','TT'], true)) $type = $defaultType;
        foreach ($sizes as $size) $requests[$size . '|' . $type] = ['size'=>$size, 'type'=>$type];
    }
    return array_values($requests);
}

function spm_ecom_is_fdr_inner_tube(array $site): bool {
    $name = strtoupper((string)($site['name'] ?? ''));
    $slug = strtolower((string)($site['slug'] ?? ''));
    return strpos($slug, 'fdr-tube') !== false || preg_match('/\bTUBE\b|INNER\s*TUBE|BAN\s*DALAM/', $name) === 1;
}

function spm_ecom_fdr_sub_preference(array $rows, string $categorySlug): array {
    if (count($rows) < 2) return $rows;
    $wanted = '';
    if (strpos($categorySlug, 'fdr-ultimate') !== false) $wanted = 'ULTIMATE';
    elseif (strpos($categorySlug, 'fdr-champion') !== false) $wanted = 'RACE';
    elseif (strpos($categorySlug, 'fdr-tire') !== false) $wanted = 'REG';
    if ($wanted === '') return $rows;
    $preferred = array_values(array_filter($rows, static function(array $row) use ($wanted): bool {
        return strpos(strtoupper((string)($row['sap_sub'] ?? '')), $wanted) !== false;
    }));
    return $preferred ?: $rows;
}

function spm_ecom_osram_identifier(string $name): string {
    $name = strtoupper(trim($name));
    if (preg_match('/^([A-Z]{0,3}\d{3,}[A-Z0-9]*)\b/', $name, $m)) {
        $id = (string)$m[1];
        // Compact power values such as 10090W are specifications, not part numbers.
        if (preg_match('/^\d{4,}W$/', $id)) return '';
        return $id;
    }
    return '';
}

function spm_ecom_osram_technical_signature(string $text): array {
    $text = strtoupper(html_entity_decode(strip_tags($text), ENT_QUOTES | ENT_HTML5, 'UTF-8'));
    $text = preg_replace_callback('/(?<![A-Z0-9])(\d{2,3})(\d{2})W\b/', static fn(array $m): string => $m[1] . '/' . $m[2] . 'W', $text) ?? $text;
    $result = ['voltage'=>'', 'power'=>'', 'socket'=>''];
    // Some OSRAM records omit the space between voltage and socket, e.g. 13,5VP15D-25-1.
    // Treat the V as a voltage terminator even when the next character is the socket's P.
    if (preg_match('/\b(\d{1,3}(?:[.,]\d+)?)\s*V(?=P|[^A-Z0-9]|$)/', $text, $m)) $result['voltage'] = str_replace(',', '.', $m[1]) . 'V';
    if (preg_match('/\b(\d{1,3}(?:\/\d{1,3})?)\s*W\b/', $text, $m)) $result['power'] = preg_replace('/\s+/', '', $m[1]) . 'W';
    // Socket codes may directly follow the voltage without a separator (13,5VP15D...).
    if (preg_match('/(?:(?<![A-Z0-9])|(?<=V))(P[A-Z0-9]+(?:-[A-Z0-9]+)*)\b/', $text, $m)) $result['socket'] = str_replace(',', '.', $m[1]);
    return $result;
}

function spm_ecom_osram_candidates(string $siteName, array $sapProducts): array {
    $siteTokens = spm_ecom_match_tokens($siteName, false);
    $exact = [];
    $subset = [];
    foreach ($sapProducts as $row) {
        if (strpos(strtoupper(trim((string)($row['brand'] ?? ''))), 'OSRAM') === false) continue;
        $tokens = spm_ecom_match_tokens((string)($row['name'] ?? ''), false);
        if (spm_ecom_tokens_equal($siteTokens, $tokens)) $exact[] = $row;
        elseif (spm_ecom_tokens_are_subset($siteTokens, $tokens)) $subset[] = $row;
    }
    if ($exact) return $exact;
    if (count($subset) === 1) return $subset;

    // A few OSRAM catalogue names carry the same part-number core but differ in
    // how compact wattage/packaging is written. Only accept a unique code match
    // when voltage and socket agree; when the item name itself starts with the
    // exact identifier, the wattage notation may be an approved compact variant.
    $identifier = spm_ecom_osram_identifier($siteName);
    if ($identifier === '') return $subset;
    $numericCore = preg_replace('/^([A-Z]*\d+).*/', '$1', $identifier) ?? $identifier;
    $siteTech = spm_ecom_osram_technical_signature($siteName);
    $byCode = [];
    foreach ($sapProducts as $row) {
        if (strpos(strtoupper(trim((string)($row['brand'] ?? ''))), 'OSRAM') === false) continue;
        $code = strtoupper(trim((string)($row['sap_item_code'] ?? '')));
        $candidateName = strtoupper(trim((string)($row['name'] ?? '')));
        $exactNamePrefix = $identifier !== '' && str_starts_with($candidateName, $identifier);
        $codePrefix = $numericCore !== '' && str_starts_with($code, $numericCore);
        if (!$exactNamePrefix && !$codePrefix) continue;
        $sapTech = spm_ecom_osram_technical_signature($candidateName);
        if ($siteTech['voltage'] === '' || $siteTech['socket'] === '' || $sapTech['voltage'] !== $siteTech['voltage'] || $sapTech['socket'] !== $siteTech['socket']) continue;
        if (!$exactNamePrefix && ($siteTech['power'] === '' || $sapTech['power'] !== $siteTech['power'])) continue;
        $byCode[] = $row;
    }
    return $byCode ?: $subset;
}

function spm_ecom_variant_label_limit(string $value): string {
    $value = trim(preg_replace('/\s+/', ' ', $value) ?? $value);
    if ($value === '') $value = 'Varian';
    if (function_exists('mb_substr')) return (string)mb_substr($value, 0, 160, 'UTF-8');
    return substr($value, 0, 160);
}

/**
 * Automatically match the curated website catalogue against the structured
 * active SAP master in AIStarparts. SAP PATTERN/JENIS/SUB are preferred over
 * free-text guessing; only unique item codes are activated.
 */
function spm_ecom_sync_catalog(): array {
    global $pdo;
    $central = spm_ecom_central_catalog_all();
    if (empty($central['success'])) return ['success'=>false,'message'=>(string)($central['message']??'Gagal membaca katalog pusat.')];
    $sapProducts = $central['products'];

    $websiteProducts = $pdo->query("SELECT p.id,p.name,p.slug,p.short_description,p.description,p.specifications,c.name AS category_name,c.slug AS category_slug
        FROM products p LEFT JOIN product_categories c ON c.id=p.category_id
        WHERE p.is_active=1 ORDER BY p.name ASC")->fetchAll(PDO::FETCH_ASSOC) ?: [];
    if (!$websiteProducts) return ['success'=>false,'message'=>'Tidak ada produk katalog website aktif untuk dicocokkan.'];

    $fdrDetails = [];
    if (spm_ecom_optional_table_exists('fdr_product_details')) {
        try {
            $rows = $pdo->query('SELECT product_id,sizes_text,tire_type FROM fdr_product_details')->fetchAll(PDO::FETCH_ASSOC) ?: [];
            foreach ($rows as $row) $fdrDetails[(int)$row['product_id']] = [
                'sizes_text'=>(string)($row['sizes_text']??''),
                'tire_type'=>(string)($row['tire_type']??'other'),
            ];
        } catch (Throwable $e) { $fdrDetails = []; }
    }

    $sapByCode = [];
    foreach ($sapProducts as $sapRow) {
        $code = trim((string)($sapRow['sap_item_code'] ?? ''));
        if ($code !== '') $sapByCode[$code] = $sapRow;
    }

    $plan = [];
    $unmatched = [];
    $ambiguous = [];
    $matchedWebsiteProducts = 0;

    foreach ($websiteProducts as $site) {
        $siteId = (int)($site['id'] ?? 0);
        $siteName = trim((string)($site['name'] ?? ''));
        $siteSlug = strtolower(trim((string)($site['slug'] ?? '')));
        $categorySlug = strtolower(trim((string)($site['category_slug'] ?? '')));
        $categoryName = strtolower(trim((string)($site['category_name'] ?? '')));
        $brand = '';
        if (strpos($categorySlug, 'fdr') !== false || strpos($categoryName, 'fdr') !== false || preg_match('/\bFDR\b/i', $siteName)) $brand = 'FDR';
        elseif (strpos($categorySlug, 'osram') !== false || strpos($categoryName, 'osram') !== false || preg_match('/\bOSRAM\b/i', $siteName)) $brand = 'OSRAM';

        if ($brand === '') continue;

        if ($brand === 'FDR') {
            $innerTube = spm_ecom_is_fdr_inner_tube($site);
            $siteTokens = spm_ecom_match_tokens($siteName, true);
            // SPORT XR EVO and SPORT XR EVO EST share the same SAP PATTERN.
            // Keep EST as a separate variant edition under the existing website page.
            $isSportXrEvoPage = spm_ecom_tokens_equal($siteTokens, ['XR', 'EVO']);
            $candidates = [];
            foreach ($sapProducts as $sap) {
                if (strtoupper(trim((string)($sap['brand'] ?? ''))) !== 'FDR') continue;
                $code = strtoupper(trim((string)($sap['sap_item_code'] ?? '')));
                $sapName = (string)($sap['name'] ?? '');
                if (strpos($code, 'TEST') === 0 || preg_match('/\bTEST\b|\bECOM\s+TEST\b/i', $sapName)) continue;

                $mainGroup = strtoupper(trim((string)($sap['sap_maingroup'] ?? '')));
                $itemGroup = strtoupper(trim((string)($sap['category'] ?? '')));
                $pattern = strtoupper(trim((string)($sap['sap_pattern'] ?? '')));
                if ($innerTube) {
                    $isInner = strpos($mainGroup, 'FDR BAN DALAM') !== false
                        || strpos($itemGroup, 'FDR BAN DALAM') !== false
                        || $pattern === 'TB'
                        || preg_match('/^MCTB\b/i', $sapName) === 1;
                    if (!$isInner) continue;
                } else {
                    // Prefer the structured SAP PATTERN. For the affected FDR series,
                    // SAP abbreviates PATTERN (SPORTMP / BLAZE MP); use the full SAP item
                    // name only as an exact fallback. This cannot cross-match MP 27/57/76/96.
                    $sapPatternTokens = $pattern !== '' ? spm_ecom_match_tokens($pattern, true) : [];
                    if (!spm_ecom_tokens_equal($siteTokens, $sapPatternTokens)) {
                        $knownAbbreviatedSeries = [
                            ['MP', '27'], ['MP', '57'], ['MP', '76'], ['MP', '96'],
                            ['BLAZE', 'MP', 'ROAD'], ['BLAZE', 'MP', 'TOURER'],
                        ];
                        $isAffectedSeries = false;
                        foreach ($knownAbbreviatedSeries as $knownSeriesTokens) {
                            if (spm_ecom_tokens_equal($siteTokens, $knownSeriesTokens)) {
                                $isAffectedSeries = true;
                                break;
                            }
                        }
                        if (!$isAffectedSeries
                            || !spm_ecom_tokens_equal($siteTokens, spm_ecom_match_tokens($sapName, true))) continue;
                    }
                }

                $sizeText = trim((string)($sap['size'] ?? '') . ' ' . $sapName);
                $sizes = spm_ecom_extract_tire_sizes($sizeText);
                // The FDR BAN DALAM group also contains a few non-merchandise/test
                // records. Only sellable inner-tube records with a readable size are
                // eligible for the public catalogue variant list.
                if ($innerTube && !$sizes) continue;
                $sap['__size'] = $sizes[0] ?? '';
                $sap['__type'] = $innerTube ? 'TB' : spm_ecom_sap_tire_type($sap);
                // Only the Sport XR Evo page uses EST as a separate sales variant.
                // Do not change duplicate-candidate handling for any other FDR series.
                $sap['__edition'] = ($isSportXrEvoPage && preg_match('/\bEST\b/i', $sapName) === 1) ? 'EST' : '';
                $candidates[] = $sap;
            }

            $detail = $fdrDetails[$siteId] ?? ['sizes_text'=>'','tire_type'=>'other'];
            $detailTypeText = (string)($detail['tire_type'] ?? '');
            $defaultType = spm_ecom_detect_tire_type($detailTypeText);
            if ($defaultType === '') {
                $defaultType = strtolower($detailTypeText) === 'tubeless' ? 'TL'
                    : (strtolower($detailTypeText) === 'tubetype' ? 'TT' : '');
            }
            $siteSizeText = trim((string)($detail['sizes_text'] ?? '') . ' '
                . (string)($site['short_description'] ?? '') . ' '
                . (string)($site['specifications'] ?? '') . ' '
                . (string)($site['description'] ?? ''));
            $requestedSizes = $innerTube ? [] : spm_ecom_extract_tire_size_requests($siteSizeText, $defaultType);

            // When the website explicitly identifies TL/TT (in its product details or
            // per-size text), retain only that type. If no type is specified, TL and TT
            // are separate selectable variants rather than an ambiguous duplicate.
            $requestedTypesBySize = [];
            foreach ($requestedSizes as $request) {
                $requestType = (string)($request['type'] ?? '');
                if ($requestType !== '') $requestedTypesBySize[(string)$request['size']][$requestType] = true;
            }
            if ($requestedTypesBySize) {
                $candidates = array_values(array_filter($candidates, static function(array $row) use ($requestedTypesBySize): bool {
                    $size = (string)($row['__size'] ?? '');
                    $type = (string)($row['__type'] ?? '');
                    return !isset($requestedTypesBySize[$size]) || isset($requestedTypesBySize[$size][$type]);
                }));
            }

            if (!$candidates) {
                if ($requestedSizes) {
                    foreach ($requestedSizes as $request) {
                        $unmatched[] = ['name'=>$siteName,'variant'=>$request['size'] . (!empty($request['type']) ? ' ' . $request['type'] : ''),
                            'reason'=>'Model/pattern ini belum tersedia sebagai produk FDR aktif di AIStarparts.'];
                    }
                } else {
                    $unmatched[] = ['name'=>$siteName,'variant'=>'','reason'=>$innerTube
                        ? 'Belum ditemukan item SAP aktif pada kelompok FDR BAN DALAM.'
                        : 'Model/pattern FDR ini tidak ditemukan pada master SAP aktif AIStarparts.'];
                }
                continue;
            }

            // The SAP master is authoritative for available variants. The website's
            // old text-size list is used only to report sizes that no longer exist;
            // it does not prevent newly-added SAP variants from appearing online.
            $groups = [];
            foreach ($candidates as $row) {
                $size = (string)($row['__size'] ?? '');
                if ($size === '') {
                    $ambiguous[] = ['name'=>$siteName,'variant'=>'','reason'=>'Item SAP cocok berdasarkan pattern, tetapi ukuran tidak dapat dibaca dari master SAP.'];
                    continue;
                }
                $type = (string)($row['__type'] ?? '');
                $edition = (string)($row['__edition'] ?? '');
                $groups[$size][$type][$edition][] = $row;
            }

            $localPlan = [];
            $availableRequests = [];
            foreach ($groups as $size => $typeGroups) {
                $typeCount = count($typeGroups);
                foreach ($typeGroups as $type => $editionGroups) {
                    foreach ($editionGroups as $edition => $rows) {
                        $rows = spm_ecom_fdr_sub_preference($rows, $categorySlug);
                        // A category hint can resolve SAP duplicate classes, e.g. BL REG
                        // versus BL ULTIMATE TIRE. For Sport XR Evo only, EST is an
                        // explicit second dimension so regular/EST items of the same
                        // size do not collide. Same-edition duplicates remain review-only.
                        if (count($rows) === 1) {
                            $label = $size . ($edition === 'EST' ? ' EST' : '')
                                . (($typeCount > 1 && $type !== '') ? ' ' . $type : '');
                            $localPlan[] = ['product_id'=>$siteId,'variant_label'=>$label,'sap_item_code'=>(string)$rows[0]['sap_item_code']];
                            $availableRequests[$size . '|' . $type] = true;
                        } else {
                            $ambiguousVariant = $size . ($edition === 'EST' ? ' EST' : '') . ($type !== '' ? ' ' . $type : '');
                            $ambiguousReason = $edition === 'EST'
                                ? 'Masih ada beberapa ItemCode SAP aktif dengan pattern, ukuran, tipe, kelas, dan edisi EST yang sama; sistem tidak memilih SKU secara acak.'
                                : 'Masih ada beberapa ItemCode SAP aktif dengan pattern, ukuran, tipe, dan kelas yang sama; sistem tidak memilih SKU secara acak.';
                            $ambiguous[] = ['name'=>$siteName,'variant'=>$ambiguousVariant,'reason'=>$ambiguousReason];
                        }
                    }
                }
            }

            foreach ($requestedSizes as $request) {
                $size = (string)$request['size'];
                $type = (string)($request['type'] ?? '');
                $matches = $type !== '' ? isset($availableRequests[$size . '|' . $type])
                    : (isset($availableRequests[$size . '|']) || isset($availableRequests[$size . '|TL']) || isset($availableRequests[$size . '|TT']));
                if (!$matches) {
                    $unmatched[] = ['name'=>$siteName,'variant'=>$size . ($type !== '' ? ' ' . $type : ''),
                        'reason'=>'Ukuran yang tercantum pada katalog website tidak tersedia pada pattern tersebut di AIStarparts.'];
                }
            }

            if ($localPlan) {
                foreach ($localPlan as $item) $item['variant_label'] = spm_ecom_variant_label_limit((string)$item['variant_label']);
                $plan = array_merge($plan, $localPlan);
                $matchedWebsiteProducts++;
            }
            continue;
        }

        // OSRAM: compare normalized full technical description first, then use a
        // unique part-number core plus matching voltage/socket where the catalogue
        // uses compact names (e.g. 7935YE or 9012CLC).
        $candidates = spm_ecom_osram_candidates($siteName, $sapProducts);
        if (count($candidates) === 1) {
            $row = $candidates[0];
            $plan[] = ['product_id'=>$siteId,'variant_label'=>spm_ecom_variant_label_limit($siteName),'sap_item_code'=>(string)$row['sap_item_code']];
            $matchedWebsiteProducts++;
        } elseif (count($candidates) > 1) {
            $ambiguous[] = ['name'=>$siteName,'variant'=>'','reason'=>'Ditemukan beberapa kandidat OSRAM dengan spesifikasi/part number yang beririsan; sistem tidak memilih ItemCode secara acak.'];
        } else {
            $unmatched[] = ['name'=>$siteName,'variant'=>'','reason'=>'Part number dan spesifikasi produk tidak ditemukan secara cukup pasti pada katalog SAP aktif AIStarparts.'];
        }
    }

    // Never allow one central SAP code to be linked to two separate website pages.
    $codeCounts = [];
    foreach ($plan as $item) $codeCounts[(string)$item['sap_item_code']] = ($codeCounts[(string)$item['sap_item_code']] ?? 0) + 1;
    $duplicateCodes = array_fill_keys(array_keys(array_filter($codeCounts, static fn(int $count): bool => $count > 1)), true);
    if ($duplicateCodes) {
        $affected = [];
        $plan = array_values(array_filter($plan, static function(array $item) use ($duplicateCodes, &$affected): bool {
            $code = (string)$item['sap_item_code'];
            if (!isset($duplicateCodes[$code])) return true;
            $affected[(int)$item['product_id']] = true;
            return false;
        }));
        foreach (array_keys($affected) as $productId) {
            $name = '';
            foreach ($websiteProducts as $site) if ((int)$site['id'] === (int)$productId) { $name = (string)$site['name']; break; }
            $ambiguous[] = ['name'=>$name,'variant'=>'','reason'=>'ItemCode SAP yang sama terpilih untuk lebih dari satu halaman katalog website.'];
        }
    }

    $matchedWebsiteProducts = count(array_unique(array_map(static fn(array $item): int => (int)$item['product_id'], $plan)));
    if (!$plan) {
        return [
            'success'=>false,
            'message'=>'Belum ada pasangan produk yang cukup pasti. Mapping lama tidak diubah.',
            'central_count'=>count($sapProducts),'website_count'=>count($websiteProducts),'matched_products'=>0,'matched_variants'=>0,
            'unmatched'=>array_slice($unmatched,0,100),'ambiguous'=>array_slice($ambiguous,0,100),
            'unmatched_count'=>count($unmatched),'ambiguous_count'=>count($ambiguous),
        ];
    }

    $labelColumn = spm_ecom_variant_label_column();
    if ($labelColumn === null || !spm_ecom_has_column('spm_ecom_variants','sort_order') || !spm_ecom_has_column('spm_ecom_variants','is_active')) {
        return ['success'=>false,'message'=>'Struktur tabel varian website belum mendukung sinkronisasi otomatis. Mapping lama tidak diubah.'];
    }

    try {
        $pdo->beginTransaction();
        // Refresh the local SKU FK cache and the customer-visible price snapshot.
        // AIStarparts remains authoritative; checkout still recalculates all prices.
        if (spm_ecom_optional_table_exists('spm_ecom_sap_items')) {
            $cacheColumns = spm_ecom_table_columns('spm_ecom_sap_items');
            if (!isset($cacheColumns['item_code'], $cacheColumns['item_name'])) throw new RuntimeException('Tabel cache SAP website tidak memiliki kolom item_code/item_name yang diperlukan.');
            if (isset($cacheColumns['is_active'])) $pdo->exec('UPDATE spm_ecom_sap_items SET is_active=0');
            $fields = ['item_code','item_name'];
            if (isset($cacheColumns['brand'])) $fields[] = 'brand';
            if (isset($cacheColumns['item_group'])) $fields[] = 'item_group';
            if (isset($cacheColumns['is_active'])) $fields[] = 'is_active';
            if (isset($cacheColumns['last_synced_at'])) $fields[] = 'last_synced_at';
            $valueSql = [];
            foreach ($fields as $field) $valueSql[] = $field === 'is_active' ? '1' : ($field === 'last_synced_at' ? 'NOW()' : '?');
            $updates = [];
            foreach ($fields as $field) if ($field !== 'item_code') $updates[] = $field . '=VALUES(' . $field . ')';
            $sql = 'INSERT INTO spm_ecom_sap_items (`' . implode('`,`', $fields) . '`) VALUES (' . implode(',', $valueSql) . ') ON DUPLICATE KEY UPDATE ' . implode(',', $updates);
            $cacheInsert = $pdo->prepare($sql);
            foreach ($sapProducts as $row) {
                $params = [(string)$row['sap_item_code'], (string)$row['name']];
                if (in_array('brand', $fields, true)) $params[] = (string)($row['brand'] ?? '');
                if (in_array('item_group', $fields, true)) $params[] = (string)($row['category'] ?? '');
                $cacheInsert->execute($params);
            }
        }

        $pdo->exec('UPDATE spm_ecom_variants SET is_active=0');
        $variantColumns = spm_ecom_table_columns('spm_ecom_variants');
        $labelSql = '`' . $labelColumn . '`';
        $insertColumns = ['product_id', $labelColumn, 'sap_item_code'];
        $valueSql = ['?', '?', '?'];
        $updates = ['product_id=VALUES(product_id)', $labelSql . '=VALUES(' . $labelSql . ')'];
        foreach ([
            'retail_price'=>'public_price',
            'retail_base_price'=>'public_base_price',
            'retail_price_ex_vat'=>'public_price_ex_vat',
            'retail_base_price_ex_vat'=>'public_base_price_ex_vat',
            'retail_discount_label'=>'discount_label',
        ] as $column=>$sourceField) {
            if (isset($variantColumns[$column])) {
                $insertColumns[] = $column; $valueSql[] = '?';
                $updates[] = '`' . $column . '`=VALUES(`' . $column . '`)';
            }
        }
        if (isset($variantColumns['price_synced_at'])) {
            $insertColumns[] = 'price_synced_at'; $valueSql[] = 'NOW()';
            $updates[] = 'price_synced_at=NOW()';
        }
        $insertColumns[] = 'sort_order'; $valueSql[] = '?';
        $updates[] = 'sort_order=VALUES(sort_order)';
        $insertColumns[] = 'is_active'; $valueSql[] = '1';
        $updates[] = 'is_active=1';
        if (isset($variantColumns['updated_at'])) $updates[] = 'updated_at=NOW()';
        $quotedColumns = array_map(static fn(string $column): string => '`' . $column . '`', $insertColumns);
        $upsert = $pdo->prepare('INSERT INTO spm_ecom_variants (' . implode(',', $quotedColumns) . ') VALUES (' . implode(',', $valueSql) . ') ON DUPLICATE KEY UPDATE ' . implode(',', $updates));
        $sortByProduct = [];
        foreach ($plan as $item) {
            $productId = (int)$item['product_id'];
            $sort = $sortByProduct[$productId] ?? 0;
            $sortByProduct[$productId] = $sort + 1;
            $code = trim((string)$item['sap_item_code']);
            $centralRow = $sapByCode[$code] ?? [];
            $params = [$productId, (string)$item['variant_label'], $code];
            foreach ([
                'retail_price'=>'public_price',
                'retail_base_price'=>'public_base_price',
                'retail_price_ex_vat'=>'public_price_ex_vat',
                'retail_base_price_ex_vat'=>'public_base_price_ex_vat',
                'retail_discount_label'=>'discount_label',
            ] as $column=>$sourceField) {
                if (isset($variantColumns[$column])) {
                    $value = $centralRow[$sourceField] ?? null;
                    $params[] = is_numeric($value) && (float)$value > 0 ? round((float)$value, 2) : null;
                    if ($column === 'retail_discount_label') $params[count($params)-1] = trim((string)$value) !== '' ? trim((string)$value) : null;
                }
            }
            $params[] = $sort;
            $upsert->execute($params);
        }
        $pdo->commit();
    } catch (Throwable $e) {
        if ($pdo->inTransaction()) $pdo->rollBack();
        return ['success'=>false,'message'=>'Sinkronisasi dibatalkan; mapping lama tetap dipertahankan. ' . $e->getMessage()];
    }

    return [
        'success'=>true,'message'=>'Sinkronisasi katalog otomatis berdasarkan SAP PATTERN, ukuran, tipe, dan part number berhasil.',
        'central_count'=>count($sapProducts),'website_count'=>count($websiteProducts),'matched_products'=>$matchedWebsiteProducts,'matched_variants'=>count($plan),
        'unmatched'=>array_slice($unmatched,0,100),'ambiguous'=>array_slice($ambiguous,0,100),
        'unmatched_count'=>count($unmatched),'ambiguous_count'=>count($ambiguous),
    ];
}

function spm_ecom_render_styles(): void {
    static $done = false;
    if ($done) return; $done = true;
    echo '<style>
    .spm-ecom-buybox{margin:18px 0;padding:17px;border:1px solid #dbe2ec;border-radius:14px;background:#fff;box-shadow:0 7px 22px rgba(20,35,60,.06);max-width:520px;color:#182337}
    .spm-ecom-buybox>label{display:block;font-size:13px;font-weight:800;margin-bottom:8px}
    .spm-ecom-buybox select{width:100%;min-height:44px;border:1px solid #cbd5e1;border-radius:9px;padding:8px 12px;background:#fff;color:#172033}
    .spm-ecom-buyrow{display:flex;align-items:end;gap:12px;margin-top:12px;flex-wrap:wrap}
    .spm-ecom-buyrow label{font-size:12px;font-weight:700;display:grid;gap:6px}
    .spm-ecom-buyrow input{width:90px;min-height:42px;border:1px solid #cbd5e1;border-radius:9px;padding:7px 10px}
    .spm-ecom-buyrow button{border:0;border-radius:9px;min-height:44px;padding:0 17px;background:#c82027;color:#fff;font-weight:800;cursor:pointer}
    .spm-ecom-buybox small{display:block;margin-top:10px;color:#64748b;font-size:11px}
    .spm-ecom-pricebox{margin:12px 0 4px;padding:12px 14px;border-radius:12px;background:#f8fafc;border:1px solid #e7ebf1}
    .spm-ecom-price-caption{display:block;color:#64748b;font-size:11px;font-weight:800;letter-spacing:.02em;margin-bottom:4px}
    .spm-ecom-price-values{display:flex;align-items:baseline;gap:9px;flex-wrap:wrap}
    .spm-ecom-price-values del{color:#94a3b8;font-size:13px}
    .spm-ecom-price-values strong{color:#c82027;font-size:22px;font-weight:900;letter-spacing:-.03em}
    .spm-ecom-discount{display:inline-flex;padding:3px 7px;border-radius:20px;background:#fff0f0;color:#b4232c;font-size:10px;font-weight:800}
    .spm-ecom-pricebox small{display:block;margin-top:4px;color:#64748b;font-size:10px}
    .spm-ecom-unmapped{padding:13px 15px;background:#fff8e8;border:1px solid #f4dfb3;border-radius:10px;color:#725018;font-size:13px;margin:12px 0}
    .spm-commerce-nav{display:inline-flex;align-items:center;gap:7px;margin-left:8px;color:inherit;text-decoration:none;font-weight:700}
    .spm-commerce-count{display:inline-grid;place-items:center;min-width:19px;height:19px;padding:0 5px;border-radius:20px;background:#c82027;color:#fff;font-size:10px}
    </style>';
}
