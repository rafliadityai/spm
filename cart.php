<?php
declare(strict_types=1);
require_once __DIR__ . '/config.php';
require_once __DIR__ . '/includes/functions.php';
require_once __DIR__ . '/includes/ecommerce.php';
require_once __DIR__ . '/includes/motorcycle_recommendation.php';
require_once __DIR__ . '/includes/marketplace.php';

$pageRobots = 'noindex,follow';
$pageTitle = 'Keranjang Belanja | PT Star Parts Motor';
$pageDescription = 'Keranjang belanja Star Parts Motor.';
$bodyClass = 'spm-cart-page';
$flash = (string)($_SESSION['spm_cart_flash_notice'] ?? '');
unset($_SESSION['spm_cart_flash_notice']);
$error = '';
$campaignRedirect = '';
$action = strtolower(trim((string)($_POST['action'] ?? '')));
$isAjaxCartRequest = $_SERVER['REQUEST_METHOD'] === 'POST'
    && (strtolower((string)($_SERVER['HTTP_X_REQUESTED_WITH'] ?? '')) === 'xmlhttprequest'
        || str_contains(strtolower((string)($_SERVER['HTTP_ACCEPT'] ?? '')), 'application/json'));
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    if (!verify_csrf()) { http_response_code(419); $error = 'Sesi keamanan berakhir. Silakan muat ulang halaman.'; }
    elseif (!spm_ecom_tables_ready()) { $error = 'Modul ecommerce belum diaktifkan oleh administrator.'; }
    else {
        $cart = spm_ecom_cart();
        $recommendationCart = spm_motor_recommendation_cart();
        if ($action === 'add') {
            $variantId = (int)($_POST['variant_id'] ?? 0);
            $qty = filter_var($_POST['quantity'] ?? 1, FILTER_VALIDATE_INT);
            if ($variantId <= 0 || $qty === false || $qty < 1 || $qty > 20) $error = 'Varian atau jumlah pembelian tidak valid.';
            else {
                global $pdo;
                $st = $pdo->prepare("SELECT v.id FROM spm_ecom_variants v INNER JOIN products p ON p.id=v.product_id WHERE v.id=? AND v.is_active=1 AND p.is_active=1 LIMIT 1");
                $st->execute([$variantId]);
                if (!$st->fetchColumn()) $error = 'Varian tidak tersedia untuk dibeli.';
                elseif (!isset($cart[$variantId]) && count($cart) + count($recommendationCart) >= 5) $error = 'Keranjang maksimal 5 jenis varian. Selesaikan checkout dahulu.';
                else {
                    $cart[$variantId] = min(20, (int)($cart[$variantId] ?? 0) + (int)$qty);
                    $_SESSION['spm_ecom_cart'] = $cart;
                    $flash = 'Produk berhasil ditambahkan ke keranjang.';
                }
            }
        } elseif ($action === 'add_recommendation') {
            $vehicleId = trim((string)($_POST['vehicle_id'] ?? ''));
            $sapCode = trim((string)($_POST['sap_item_code'] ?? ''));
            $qty = filter_var($_POST['quantity'] ?? 1, FILTER_VALIDATE_INT);
            if ($qty === false || $qty < 1 || $qty > 20) $error = 'Jumlah pembelian tidak valid.';
            else {
                $added = spm_motor_recommendation_add_to_cart($vehicleId, $sapCode, (int)$qty);
                if (!empty($added['success'])) $flash = (string)($added['message'] ?? 'Produk berhasil ditambahkan ke keranjang.');
                else $error = (string)($added['message'] ?? 'Produk rekomendasi tidak dapat ditambahkan ke keranjang.');
            }
        } elseif ($action === 'add_flash_sale') {
            $saleId = (int)($_POST['sale_id'] ?? 0);
            $variantId = (int)($_POST['variant_id'] ?? 0);
            $qty = filter_var($_POST['quantity'] ?? 1, FILTER_VALIDATE_INT);
            if ($saleId <= 0 || $variantId <= 0 || $qty === false || $qty < 1 || $qty > 20) {
                $error = 'Pilihan Flash Sale atau jumlah pembelian tidak valid.';
            } else {
                $added = spm_marketplace_add_flash_sale_item($saleId, $variantId, (int)$qty);
                if (!empty($added['success'])) {
                    $flash = (string)($added['message'] ?? 'Produk Flash Sale ditambahkan ke keranjang.');
                    $campaignRedirect = 'flash-sale';
                } else $error = (string)($added['message'] ?? 'Produk Flash Sale tidak dapat ditambahkan.');
            }
        } elseif ($action === 'add_bundle') {
            $bundleId = (int)($_POST['bundle_id'] ?? 0);
            $added = $bundleId > 0 ? spm_marketplace_bundle_add($bundleId) : ['success'=>false,'message'=>'Paket bundling tidak valid.'];
            if (!empty($added['success'])) {
                $flash = (string)($added['message'] ?? 'Paket berhasil dimasukkan ke keranjang.');
                $campaignRedirect = 'bundle';
            } else $error = (string)($added['message'] ?? 'Paket tidak dapat dimasukkan ke keranjang.');
        } elseif ($action === 'update' && isset($_POST['remove_variant_id'])) {
            unset($cart[(int)($_POST['remove_variant_id'] ?? 0)]);
            $_SESSION['spm_ecom_cart'] = $cart;
            $flash = 'Varian dihapus dari keranjang.';
        } elseif ($action === 'update' && isset($_POST['remove_sap_item_code'])) {
            $sapCode = strtoupper(trim((string)$_POST['remove_sap_item_code']));
            unset($recommendationCart[$sapCode]);
            $_SESSION['spm_ecom_recommendation_cart'] = $recommendationCart;
            $flash = 'Produk rekomendasi dihapus dari keranjang.';
        } elseif ($action === 'update' && isset($_POST['clear_cart'])) {
            $_SESSION['spm_ecom_cart'] = [];
            $_SESSION['spm_ecom_recommendation_cart'] = [];
            $flash = 'Keranjang dikosongkan.';
        } elseif ($action === 'update') {
            foreach (($_POST['quantity'] ?? []) as $key => $qtyRaw) {
                $qty = filter_var($qtyRaw, FILTER_VALIDATE_INT);
                $key = (string)$key;
                if (str_starts_with($key, 'sap:')) {
                    $sapCode = strtoupper(trim(substr($key, 4)));
                    if (!array_key_exists($sapCode, $recommendationCart)) continue;
                    if ($qty === false || $qty <= 0) unset($recommendationCart[$sapCode]);
                    else $recommendationCart[$sapCode]['quantity'] = min(20, (int)$qty);
                    continue;
                }
                $id = (int)$key;
                if ($id <= 0 || !array_key_exists($id, $cart)) continue;
                if ($qty === false || $qty <= 0) unset($cart[$id]);
                else $cart[$id] = min(20, (int)$qty);
            }
            $_SESSION['spm_ecom_cart'] = $cart;
            $_SESSION['spm_ecom_recommendation_cart'] = $recommendationCart;
            $flash = 'Keranjang diperbarui.';
        }
    }
}

/* JSON response for asynchronous add-to-cart requests. Normal cart-page POSTs
 * continue to render the full cart page exactly as before. */
if ($isAjaxCartRequest && in_array($action, ['add', 'add_recommendation', 'add_flash_sale', 'add_bundle'], true)) {
    $success = $error === '';
    http_response_code($success ? 200 : ($error === 'Sesi keamanan berakhir. Silakan muat ulang halaman.' ? 419 : 422));
    header('Content-Type: application/json; charset=utf-8');
    header('Cache-Control: no-store, max-age=0');
    echo json_encode([
        'success' => $success,
        'message' => $success ? ($flash !== '' ? $flash : 'Produk berhasil ditambahkan ke keranjang.') : $error,
        'count' => function_exists('spm_ecom_cart_count') ? spm_ecom_cart_count() : 0,
        'cart_url' => site_url('cart.php'),
    ], JSON_UNESCAPED_UNICODE | JSON_UNESCAPED_SLASHES);
    exit;
}

if ($campaignRedirect !== '' && $error === '') {
    $_SESSION['spm_cart_flash_notice'] = $flash !== '' ? $flash : 'Promo berhasil dimasukkan ke keranjang.';
    redirect(site_url('cart.php?campaign=' . rawurlencode($campaignRedirect)));
}

$rows = array_merge(spm_ecom_cart_rows(), spm_motor_recommendation_cart_rows());
$cartCampaign = spm_marketplace_checkout_promotion($rows);
$validIds = array_map(static fn($r) => (int)$r['variant_id'], array_filter($rows, static fn($r) => empty($r['is_recommendation_only'])));
$cart = spm_ecom_cart();
foreach (array_keys($cart) as $id) if (!in_array((int)$id, $validIds, true)) unset($cart[$id]);
$_SESSION['spm_ecom_cart'] = $cart;
require __DIR__ . '/includes/header.php';
require __DIR__ . '/includes/navbar.php';
spm_ecom_render_styles();
?>
<main id="main-content" class="spm-cart-view"><section class="section section-white"><div class="container spm-cart-container">
<div class="spm-cart-heading"><div><div class="breadcrumb"><a href="<?=e(site_url())?>">Beranda</a><span> / </span><span class="current">Keranjang</span></div><h1>Keranjang Belanja</h1><p>Periksa produk dan jumlah sebelum melanjutkan checkout.</p></div><a class="spm-cart-continue" href="<?=e(site_url('products.php'))?>"><i class="fa-solid fa-arrow-left"></i> Lanjut Belanja</a></div>
<?php if ($flash !== ''): ?><div class="spm-ecom-alert success"><?=e($flash)?></div><?php endif; ?>
<?php if ($error !== ''): ?><div class="spm-ecom-alert error"><?=e($error)?></div><?php endif; ?>
<?php if (!spm_ecom_tables_ready()): ?><div class="spm-ecom-alert error">Database ecommerce belum dimigrasikan. Administrator perlu mengimpor <code>database/phase21_central_ecommerce_bridge.sql</code>.</div>
<?php elseif (!$rows): ?><div class="spm-cart-empty"><div class="spm-cart-empty-icon"><i class="fa-solid fa-basket-shopping"></i></div><h2>Keranjang masih kosong</h2><p>Pilih produk dan ukuran dari katalog Starparts untuk mulai berbelanja.</p><a class="spm-cart-primary" href="<?=e(site_url('products.php'))?>">Jelajahi Katalog <i class="fa-solid fa-arrow-right"></i></a></div>
<?php else: ?>
<?php
$cartSubtotal = 0.0;
$cartPpn = 0.0;
$cartTotalAfterPpn = 0.0;
$cartPricesComplete = true;
foreach ($rows as $cartRow) {
    $unit = is_numeric($cartRow['retail_price'] ?? null) ? (float)round((float)$cartRow['retail_price']) : 0.0;
    $qty = max(1, (int)$cartRow['quantity']);
    if ($unit <= 0) {
        $cartPricesComplete = false;
        continue;
    }
    // Match AIStarparts rounding: calculate VAT per unit, then multiply by quantity.
    $unitWithPpn = (float)round($unit * 1.11);
    $cartSubtotal += $unit * $qty;
    $cartPpn += max(0.0, $unitWithPpn - $unit) * $qty;
}
$cartTotalAfterPpn = $cartSubtotal + $cartPpn;
?>
<div class="spm-cart-layout">
<form method="post" class="spm-cart-form"><?=csrf_input()?><input type="hidden" name="action" value="update">
<div class="spm-cart-panel-head"><strong>Produk dipilih</strong><span><?=count($rows)?> jenis produk · <?=spm_ecom_cart_count()?> pcs</span></div>
<div class="spm-cart-items">
<?php foreach ($rows as $row):
    $unitPrice = is_numeric($row['retail_price'] ?? null) ? (float)$row['retail_price'] : 0.0;
    $basePrice = is_numeric($row['retail_base_price'] ?? null) ? (float)$row['retail_base_price'] : 0.0;
    $lineTotal = $unitPrice > 0 ? $unitPrice * (int)$row['quantity'] : 0.0;
    $isRecommendationOnly = !empty($row['is_recommendation_only']);
    $cartKey = $isRecommendationOnly ? (string)($row['cart_key'] ?? ('sap:' . (string)$row['sap_item_code'])) : (string)(int)$row['variant_id'];
    $cartInputId = 'qty-' . substr(hash('sha256', $cartKey), 0, 12);
?>
<article class="spm-cart-item">
<div class="spm-cart-product-image"><?php if (trim((string)($row['image'] ?? '')) !== ''): ?><img src="<?=e(media_url((string)$row['image']))?>" alt="<?=e((string)$row['name'])?>" loading="lazy"><?php else: ?><i class="fa-solid fa-box-open"></i><?php endif; ?></div>
<div class="spm-cart-product-info"><?php if (!$isRecommendationOnly && trim((string)($row['slug'] ?? '')) !== ''): ?><a class="spm-cart-product-name" href="<?=e(product_url((string)$row['slug']))?>"><?=e((string)$row['name'])?></a><?php else: ?><strong class="spm-cart-product-name"><?=e((string)$row['name'])?></strong><?php endif; ?><span class="spm-cart-variant"><?=e((string)$row['variant_label'])?></span><?php if ($isRecommendationOnly && !empty($row['vehicle_name'])): ?><span class="spm-cart-sku">Rekomendasi untuk <?=e((string)$row['vehicle_name'])?></span><?php endif; ?><span class="spm-cart-sku">SKU SAP: <?=e((string)$row['sap_item_code'])?></span></div>
<div class="spm-cart-price"><?php if ($unitPrice > 0): ?><?php if ($basePrice > $unitPrice): ?><del><?=e(spm_ecom_money_inclusive($basePrice))?></del><?php endif; ?><strong><?=e(spm_ecom_money_inclusive($unitPrice))?></strong><small>/ pcs</small><?php else: ?><strong class="spm-price-pending">Harga belum tersedia</strong><?php endif; ?></div>
<div class="spm-cart-qty"><label for="<?=e($cartInputId)?>">Qty</label><input id="<?=e($cartInputId)?>" type="number" name="quantity[<?=e($cartKey)?>]" min="1" max="20" value="<?= (int)$row['quantity']?>" inputmode="numeric"></div>
<?php if ($isRecommendationOnly): ?><button type="submit" name="remove_sap_item_code" value="<?=e((string)$row['sap_item_code'])?>" class="spm-cart-remove" formnovalidate aria-label="Hapus <?=e((string)$row['name'])?>"><i class="fa-regular fa-trash-can"></i><span>Hapus</span></button><?php else: ?><button type="submit" name="remove_variant_id" value="<?= (int)$row['variant_id']?>" class="spm-cart-remove" formnovalidate aria-label="Hapus <?=e((string)$row['name'])?>"><i class="fa-regular fa-trash-can"></i><span>Hapus</span></button><?php endif; ?>
</article>
<?php endforeach; ?>
</div>
<div class="spm-cart-manage"><button class="spm-cart-update" type="submit"><i class="fa-solid fa-rotate"></i> Perbarui</button><button class="spm-cart-clear" type="submit" name="clear_cart" value="1" onclick="return confirm('Kosongkan keranjang?')">Kosongkan keranjang</button></div>
</form>
<aside class="spm-cart-summary"><div class="spm-cart-summary-title"><span>Ringkasan Pesanan</span><span class="spm-cart-summary-count"><?=spm_ecom_cart_count()?> pcs</span></div>
<?php if ($cartCampaign): ?><div class="spm-cart-campaign-note"><strong><i class="fa-solid fa-tags"></i> Promo <?=e(strtoupper((string)$cartCampaign['type']))?> aktif</strong><span><?=e((string)($cartCampaign['title'] ?? 'Promo Starparts'))?> · Komposisi dan diskon akan divalidasi kembali saat checkout.</span></div><?php endif; ?>
<div class="spm-cart-summary-row"><span>Jenis produk</span><strong><?=count($rows)?> item</strong></div>
<div class="spm-cart-summary-row spm-cart-total-row"><span>Total Belanja</span><strong><?php if ($cartPricesComplete): ?><?=e(spm_ecom_money($cartTotalAfterPpn))?><?php else: ?>Dikonfirmasi saat checkout<?php endif; ?></strong></div>
<form method="post" action="<?=e(site_url('checkout-redirect.php'))?>" class="spm-cart-checkout-form"><?=csrf_input()?><button class="spm-cart-primary" type="submit">Lanjut ke Checkout <i class="fa-solid fa-arrow-right"></i></button></form>
<div class="spm-cart-secure"><i class="fa-solid fa-shield-halved"></i> Harga dan ketersediaan diverifikasi kembali sebelum pembayaran.</div>
</aside>
</div>
<?php endif; ?>
</div></section></main>
<style>
.spm-cart-view{--spm-red:#c82027;--spm-ink:#171b24;--spm-muted:#64748b;--spm-line:#e8edf3}
.spm-cart-container{max-width:1120px!important;padding-top:18px!important;padding-bottom:26px!important}
.spm-cart-heading{display:flex;justify-content:space-between;align-items:end;gap:16px;margin:0 0 16px}
.spm-cart-heading .breadcrumb{margin:0 0 7px;font-size:11px;color:#8791a0}
.spm-cart-heading h1{margin:0;font-size:clamp(24px,3vw,32px);line-height:1.08;font-weight:900;letter-spacing:-.04em;color:var(--spm-ink)}
.spm-cart-heading p{margin:6px 0 0;color:var(--spm-muted);font-size:12px}
.spm-cart-continue{white-space:nowrap;text-decoration:none;color:var(--spm-ink);font-size:12px;font-weight:800;border:1px solid var(--spm-line);padding:9px 12px;border-radius:10px}
.spm-cart-layout{display:grid;grid-template-columns:minmax(0,1.65fr) minmax(260px,.85fr);gap:16px;align-items:start}
.spm-cart-form,.spm-cart-summary{min-width:0;border:1px solid var(--spm-line);border-radius:15px;background:#fff;box-shadow:0 8px 24px rgba(15,23,42,.045)}
.spm-cart-panel-head{display:flex;justify-content:space-between;align-items:center;padding:14px 16px;border-bottom:1px solid var(--spm-line);gap:10px}
.spm-cart-panel-head strong{font-size:14px;color:var(--spm-ink)}.spm-cart-panel-head span{font-size:11px;color:var(--spm-muted)}
.spm-cart-items{padding:0 16px}
.spm-cart-item{display:grid;grid-template-columns:60px minmax(0,1fr) minmax(112px,auto) 68px 54px;gap:12px;align-items:center;padding:13px 0;border-bottom:1px solid #f0f2f6}
.spm-cart-item:last-child{border-bottom:0}
.spm-cart-product-image{width:60px;height:60px;border-radius:10px;background:#f5f6f8;display:grid;place-items:center;overflow:hidden;color:#a0a8b4;font-size:21px}
.spm-cart-product-image img{width:100%;height:100%;object-fit:contain;padding:4px}
.spm-cart-product-info{min-width:0;display:grid;gap:4px}
.spm-cart-product-name{color:var(--spm-ink);font-size:13px;font-weight:850;text-decoration:none;line-height:1.25}
.spm-cart-variant{justify-self:start;border-radius:6px;padding:3px 7px;background:#f2f4f7;color:#344054;font-size:10px;font-weight:750}
.spm-cart-sku{font-size:9px;color:#98a2b3;overflow-wrap:anywhere}
.spm-cart-price{display:grid;gap:1px;min-width:0}.spm-cart-price del{font-size:10px;color:#9aa3b2}.spm-cart-price strong{font-size:14px;color:var(--spm-red);font-weight:900;white-space:nowrap}.spm-cart-price small{font-size:9px;color:#98a2b3}.spm-cart-price .spm-price-pending{font-size:11px;color:#8a5a14;white-space:normal}
.spm-cart-qty{display:grid;gap:4px}.spm-cart-qty label{font-size:9px;font-weight:800;color:var(--spm-muted)}.spm-cart-qty input{width:66px;height:34px;border:1px solid #d6dce5;border-radius:8px;padding:5px 8px;font-weight:750;color:var(--spm-ink);font-size:12px}
.spm-cart-remove{display:inline-flex;align-items:center;justify-content:center;gap:4px;padding:7px 3px;border:0;background:transparent;color:#b4232c;cursor:pointer;font-size:10px;font-weight:750}
.spm-cart-manage{display:flex;justify-content:space-between;align-items:center;gap:10px;padding:12px 16px;border-top:1px solid var(--spm-line)}
.spm-cart-update{border:0;border-radius:9px;background:#f1f3f6;color:#252b36;padding:9px 13px;font-size:11px;font-weight:850;cursor:pointer}.spm-cart-clear{border:0;background:transparent;color:#9b2630;padding:8px;font-size:11px;font-weight:750;cursor:pointer}
.spm-cart-summary{padding:16px;position:sticky;top:92px}
.spm-cart-summary-title{display:flex;justify-content:space-between;align-items:center;font-size:14px;font-weight:900;color:var(--spm-ink);padding-bottom:12px;border-bottom:1px solid var(--spm-line)}
.spm-cart-summary-count{border-radius:20px;background:#f3f4f6;color:#475467;padding:4px 8px;font-size:10px}
.spm-cart-summary-row{display:flex;justify-content:space-between;gap:12px;padding:11px 0;font-size:11px;color:var(--spm-muted)}.spm-cart-summary-row strong{color:var(--spm-ink);text-align:right;font-size:12px}
.spm-cart-total-row{border-top:1px solid var(--spm-line);margin-top:2px;padding-top:13px}.spm-cart-total-row strong{font-size:15px;color:var(--spm-red)}
.spm-cart-primary{display:flex;align-items:center;justify-content:center;gap:9px;width:100%;min-height:43px;padding:10px 14px;border:0;border-radius:10px;background:var(--spm-red);color:white;text-decoration:none;font-size:12px;font-weight:850;cursor:pointer;box-shadow:0 5px 12px rgba(200,32,39,.16)}
.spm-cart-primary:hover{background:#aa1720;color:#fff}.spm-cart-secure{display:flex;justify-content:center;align-items:center;gap:6px;margin-top:10px;color:#8892a1;font-size:9px;text-align:center}
.spm-cart-empty{max-width:520px;margin:34px auto 12px;padding:34px 22px;text-align:center;border:1px solid var(--spm-line);border-radius:16px;background:#fff;box-shadow:0 8px 24px rgba(15,23,42,.04)}.spm-cart-empty-icon{width:54px;height:54px;display:grid;place-items:center;margin:0 auto 12px;border-radius:16px;background:#fff0f0;color:var(--spm-red);font-size:22px}.spm-cart-empty h2{font-size:20px;margin:0 0 6px}.spm-cart-empty p{color:var(--spm-muted);font-size:12px;margin:0 0 16px}
.spm-ecom-alert{padding:10px 13px;border-radius:9px;margin:0 0 12px;font-size:12px}.spm-ecom-alert.success{background:#eaf8ef;color:#17653a}.spm-ecom-alert.error{background:#fff0ef;color:#9e2929}
@media(max-width:860px){.spm-cart-layout{grid-template-columns:minmax(0,1fr) 275px;gap:12px}.spm-cart-item{grid-template-columns:54px minmax(0,1fr) minmax(100px,auto) 60px 46px;gap:9px}.spm-cart-product-image{width:54px;height:54px}.spm-cart-items{padding:0 12px}.spm-cart-panel-head,.spm-cart-manage{padding-left:12px;padding-right:12px}}
@media(max-width:680px){.spm-cart-container{padding-top:12px!important;padding-bottom:18px!important}.spm-cart-heading{align-items:center;margin-bottom:12px}.spm-cart-heading h1{font-size:23px}.spm-cart-heading p{font-size:10px;max-width:260px}.spm-cart-continue{font-size:0;padding:9px 10px}.spm-cart-continue i{font-size:13px}.spm-cart-layout{display:flex;flex-direction:column;gap:10px}.spm-cart-form,.spm-cart-summary{width:100%;border-radius:13px}.spm-cart-item{grid-template-columns:48px minmax(0,1fr) auto;gap:9px;padding:11px 0;align-items:start}.spm-cart-product-image{width:48px;height:48px;grid-row:1 / span 2}.spm-cart-product-info{grid-column:2;grid-row:1;align-self:center}.spm-cart-price{grid-column:2;grid-row:2;display:flex;align-items:baseline;gap:6px;flex-wrap:wrap}.spm-cart-price strong{font-size:13px}.spm-cart-price small{font-size:9px}.spm-cart-qty{grid-column:3;grid-row:1;align-self:center}.spm-cart-qty input{width:58px;height:32px}.spm-cart-remove{grid-column:3;grid-row:2;align-self:center;font-size:10px}.spm-cart-remove span{display:none}.spm-cart-sku{display:none}.spm-cart-summary{position:sticky;bottom:8px;top:auto;z-index:5;padding:12px 13px;box-shadow:0 10px 30px rgba(15,23,42,.13);border-color:#dfe4eb}.spm-cart-summary-title{font-size:13px;padding-bottom:8px}.spm-cart-summary-row{padding:7px 0;font-size:10px}.spm-cart-total-row{padding-top:9px}.spm-cart-total-row strong{font-size:14px}.spm-cart-primary{min-height:41px}.spm-cart-secure{font-size:8px;margin-top:6px}.spm-cart-manage{padding:9px 12px}.spm-cart-update,.spm-cart-clear{font-size:10px}.spm-cart-empty{margin:16px auto 8px;padding:28px 15px}}
@media(max-width:380px){.spm-cart-heading h1{font-size:21px}.spm-cart-heading p{max-width:200px}.spm-cart-item{grid-template-columns:42px minmax(0,1fr) 54px;gap:7px}.spm-cart-product-image{width:42px;height:42px}.spm-cart-qty input{width:52px}}
</style>
<?php require __DIR__ . '/includes/footer.php'; ?>
