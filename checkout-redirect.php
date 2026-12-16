<?php
declare(strict_types=1);
require_once __DIR__ . '/config.php';
require_once __DIR__ . '/includes/functions.php';
require_once __DIR__ . '/includes/ecommerce.php';
require_once __DIR__ . '/includes/motorcycle_recommendation.php';
require_once __DIR__ . '/includes/affiliate.php';
require_once __DIR__ . '/includes/marketplace.php';

if ($_SERVER['REQUEST_METHOD'] !== 'POST') { redirect(site_url('cart.php')); }
if (!verify_csrf()) { http_response_code(419); exit('Sesi keamanan berakhir. Kembali ke keranjang dan ulangi.'); }
if (!spm_ecom_tables_ready()) { http_response_code(503); exit('Database ecommerce belum dimigrasikan.'); }
$rows = array_merge(spm_ecom_cart_rows(), spm_motor_recommendation_cart_rows());
if (!$rows) { redirect(site_url('cart.php?empty=1')); }
$customer = spm_ecom_current_customer();
// Tracks checkout intent only; commission still requires a verified paid order.
spm_affiliate_mark_checkout_started();
$promotion = spm_marketplace_checkout_promotion($rows);
$result = spm_ecom_central_checkout($rows, $customer, $promotion);
if (empty($result['success'])) {
    http_response_code(502);
    $message = trim((string)($result['message'] ?? 'Tidak dapat menghubungi checkout pusat.'));
    echo '<!doctype html><html lang="id"><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1"><title>Checkout Belum Dapat Dilanjutkan</title><body style="font:16px/1.6 system-ui;background:#f5f7fb;padding:28px;color:#172033"><main style="max-width:640px;margin:8vh auto;background:#fff;border:1px solid #dce3ec;border-radius:16px;padding:26px"><h1>Checkout belum dapat dilanjutkan</h1><p>' . e($message) . '</p><p>Keranjang Anda tetap tersimpan. Silakan coba kembali atau hubungi administrator website.</p><a href="' . e(site_url('cart.php')) . '">Kembali ke keranjang</a></main></body></html>';
    exit;
}
$_SESSION['spm_ecom_cart'] = [];
$_SESSION['spm_ecom_recommendation_cart'] = [];
unset($_SESSION['spm_marketplace_bundle'], $_SESSION['spm_marketplace_promotion']);
redirect((string)$result['checkout_url']);
