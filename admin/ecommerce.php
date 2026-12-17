<?php
declare(strict_types=1);
require_once dirname(__DIR__) . '/config.php';
require_once dirname(__DIR__) . '/includes/functions.php';
require_once dirname(__DIR__) . '/includes/ecommerce.php';
require_admin();
$admin = current_admin();
$error = ''; $success = ''; $syncReport = null;
$ready = spm_ecom_tables_ready();
if ($_SERVER['REQUEST_METHOD'] === 'POST' && verify_csrf()) {
    if (!$ready) $error = 'Import SQL ecommerce bridge terlebih dahulu.';
    else {
        $action = (string)($_POST['action'] ?? '');
        try {
            if ($action === 'sync_catalog') {
                $syncReport = spm_ecom_sync_catalog();
                if (!empty($syncReport['success'])) {
                    $success = 'Sinkronisasi berhasil: ' . (int)($syncReport['matched_products'] ?? 0) . ' produk katalog dan ' . (int)($syncReport['matched_variants'] ?? 0) . ' varian berhasil dicocokkan otomatis.';
                } else {
                    $error = (string)($syncReport['message'] ?? 'Sinkronisasi katalog belum berhasil.');
                }
            } elseif ($action === 'customer_status') {
                $id = (int)($_POST['customer_id'] ?? 0); $status = (string)($_POST['status'] ?? 'pending');
                $statusColumn = spm_ecom_customer_status_column();
                $supportedStatuses = spm_ecom_supported_customer_statuses();
                if ($statusColumn === null || !in_array($status, $supportedStatuses, true)) throw new RuntimeException('Status akun tidak valid untuk struktur database saat ini.');
                $dbStatus = spm_ecom_customer_status_db_value($status, $statusColumn);
                $sets = ['`' . $statusColumn . '`=?'];
                $params = [$dbStatus];
                if (spm_ecom_has_column('spm_ecom_customers', 'approved_by')) { $sets[] = 'approved_by=?'; $params[] = (int)($admin['id'] ?? 0); }
                if (spm_ecom_has_column('spm_ecom_customers', 'approved_at')) { $sets[] = "approved_at=CASE WHEN ? = 'approved' THEN NOW() ELSE NULL END"; $params[] = $status; }
                if (spm_ecom_has_column('spm_ecom_customers', 'updated_at')) $sets[] = 'updated_at=NOW()';
                $params[] = $id;
                $pdo->prepare('UPDATE spm_ecom_customers SET ' . implode(',', $sets) . ' WHERE id=?')->execute($params);
                $success = 'Status akun toko diperbarui.';
            }
        } catch (PDOException $e) {
            $error = ((int)($e->errorInfo[1] ?? 0) === 1062) ? 'ItemCode SAP sudah dipetakan ke varian lain, atau label varian sudah terdaftar pada produk ini.' : 'Perubahan belum dapat disimpan: ' . $e->getMessage();
        } catch (Throwable $e) { $error = $e->getMessage(); }
    }
} elseif ($_SERVER['REQUEST_METHOD'] === 'POST') { $error = 'Token keamanan tidak valid. Muat ulang halaman.'; }
$labelColumn = $ready ? spm_ecom_variant_label_column() : null;
$variants = [];
if ($ready && $labelColumn !== null) {
    $labelSql = '`' . $labelColumn . '`';
    $variants = $pdo->query("SELECT v.*,v.{$labelSql} AS variant_label,p.name AS product_name FROM spm_ecom_variants v INNER JOIN products p ON p.id=v.product_id ORDER BY p.name,v.sort_order,{$labelSql}")->fetchAll(PDO::FETCH_ASSOC) ?: [];
}
$statusColumn = $ready ? spm_ecom_customer_status_column() : null;
$customers = [];
if ($ready && $statusColumn !== null) {
    $statusSql = '`' . $statusColumn . '`';
    $statusExpr = $statusColumn === 'account_status'
        ? "CASE WHEN {$statusSql}='active' THEN 'approved' ELSE {$statusSql} END"
        : $statusSql;
    $customers = $pdo->query("SELECT id,company_name,contact_name,email,phone,{$statusExpr} AS status,created_at FROM spm_ecom_customers ORDER BY FIELD({$statusExpr},'pending','approved','suspended','rejected'),created_at DESC LIMIT 200")->fetchAll(PDO::FETCH_ASSOC) ?: [];
}
$customerStatusOptions = spm_ecom_supported_customer_statuses();
$siteName = (string)get_setting('site_name','PT Star Parts Motor');
?>
<!doctype html><html lang="id"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1"><title>Ecommerce | <?=e($siteName)?></title><link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css"><style>
body{margin:0;background:#f4f6fa;color:#182337;font:14px/1.55 Inter,system-ui,sans-serif}.admin-main{width:auto;max-width:1600px;padding:32px 34px}.ecom-head{display:flex;justify-content:space-between;align-items:center;gap:15px;margin:4px 0 24px;padding-bottom:20px;border-bottom:1px solid #e2e8f0;flex-wrap:wrap}.ecom-head h1{margin:2px 0 4px;font-size:28px}.ecom-head>a{color:#c82027;text-decoration:none;font-weight:800}.ecom-panel{background:#fff;border:1px solid #e3e8f0;border-radius:14px;padding:22px;margin:16px 0;box-shadow:0 8px 24px rgba(15,23,42,.045)}.ecom-panel h2{margin:0 0 10px;font-size:18px}.ecom-grid{display:grid;grid-template-columns:1fr 1fr;gap:16px}.ecom-form{display:grid;grid-template-columns:repeat(4,minmax(0,1fr));gap:10px;align-items:end}.ecom-form label{display:block;font-size:12px;font-weight:750}.ecom-form input,.ecom-form select{width:100%;height:42px;margin-top:5px;padding:8px 10px;border:1px solid #cbd5e1;border-radius:8px;background:#fff}.ecom-btn{border:0;border-radius:8px;background:#c82027;color:#fff;padding:11px 15px;font-weight:800;cursor:pointer;min-height:42px}.ecom-btn.secondary{background:#34445a}.ecom-table-wrap{overflow:auto;border:1px solid #edf0f4;border-radius:10px}.ecom-table{width:100%;border-collapse:collapse;min-width:730px}.ecom-table th,.ecom-table td{text-align:left;border-bottom:1px solid #edf0f4;padding:12px 11px;vertical-align:middle}.ecom-table tbody tr:last-child td{border-bottom:0}.ecom-table th{font-size:11px;text-transform:uppercase;color:#64748b;background:#f8fafc}.ecom-msg{padding:12px 15px;border-radius:9px;margin:12px 0}.ecom-msg.error{background:#fff0ef;color:#9a2929}.ecom-msg.success{background:#eaf8ef;color:#196b41}.ecom-note{color:#64748b;font-size:12px}.ecom-pill{border-radius:30px;padding:4px 9px;font-size:10px;font-weight:800;background:#edf1f6}.ecom-pill.approved{background:#e5f7ec;color:#17623d}.ecom-pill.pending{background:#fff3dc;color:#875609}.inline-form{display:flex;gap:6px;align-items:center}.inline-form select{height:34px;border:1px solid #cbd5e1;border-radius:7px}.inline-form button{padding:8px 10px;background:#334155;color:#fff;border:0;border-radius:7px;cursor:pointer}@media(max-width:980px){.admin-main{padding:20px}.ecom-grid{grid-template-columns:1fr}.ecom-form{grid-template-columns:1fr 1fr}.ecom-head h1{font-size:24px}}@media(max-width:600px){.admin-main{padding:16px}.ecom-form{grid-template-columns:1fr}.ecom-panel{padding:15px}}
</style></head><body>
<?php render_admin_sidebar_assets(); render_admin_sidebar('ecommerce.php'); ?>
<main class="admin-main"><div class="ecom-head"><div><small style="color:#64748b;font-weight:800;letter-spacing:.12em">STARPARTS MOTOR</small><h1>Ecommerce &amp; Integrasi</h1><p class="ecom-note">Sinkronisasi katalog otomatis dari AIStarparts dan persetujuan akun toko.</p></div><a href="<?=e(site_url('cart.php'))?>" target="_blank" rel="noopener">Lihat keranjang publik ↗</a></div>
<?php if($error): ?><div class="ecom-msg error"><?=e($error)?></div><?php endif; ?><?php if($success): ?><div class="ecom-msg success"><?=e($success)?></div><?php endif; ?>
<?php if(!$ready): ?><div class="ecom-panel"><h2>Aktivasi database ecommerce</h2><p>Import file <code>database/phase21_central_ecommerce_bridge.sql</code> pada database website, kemudian muat ulang halaman ini.</p></div><?php else: ?>
<div class="ecom-panel"><h2>Sinkronisasi Otomatis Katalog AIStarparts</h2><p class="ecom-note">Website akan mengambil katalog SAP aktif dari AIStarparts, lalu mencocokkan nama produk, merek, model, dan ukuran secara massal. Anda tidak perlu memasukkan ItemCode atau ukuran satu per satu. Nama, foto, deskripsi, dan halaman produk website tetap dipertahankan. Harga, diskon, stok, dan validasi transaksi tetap hanya dikelola AIStarparts.</p>
<form method="post" style="margin:15px 0" onsubmit="return confirm('Sinkronkan seluruh katalog website dengan katalog SAP aktif dari AIStarparts sekarang? Mapping lama akan diperbarui berdasarkan kecocokan yang pasti. Produk yang tidak cocok atau ambigu tidak akan diaktifkan untuk checkout.')"><?=csrf_input()?><input type="hidden" name="action" value="sync_catalog"><button class="ecom-btn" type="submit"><i class="fa-solid fa-arrows-rotate"></i> Sinkronkan Semua Katalog Otomatis</button></form>
<p class="ecom-note">Pencocokan memakai merek, SAP PATTERN, ukuran, JENIS (TL/TT), SUB/kelas ban, serta part number OSRAM jika tersedia. Sistem memisahkan varian TL dan TT, memakai kelas kategori website untuk membedakan REG/ULTIMATE/RACE, dan tidak memilih SKU secara acak bila masih ada duplikasi yang benar-benar sama. Produk yang belum cocok tetap tampil di katalog website, tetapi pembelian online tetap nonaktif sampai data pusatnya dapat diverifikasi.</p>
<?php if(is_array($syncReport)): ?><div class="ecom-msg <?=!empty($syncReport['success'])?'success':'error'?>"><strong>Hasil sinkronisasi:</strong> <?=e((string)($syncReport['message']??''))?><br>Katalog AIStarparts: <?= (int)($syncReport['central_count']??0) ?> SKU aktif · Produk website diperiksa: <?= (int)($syncReport['website_count']??0) ?> · Produk cocok: <?= (int)($syncReport['matched_products']??0) ?> · Varian terhubung: <?= (int)($syncReport['matched_variants']??0) ?> · Belum cocok: <?= (int)($syncReport['unmatched_count']??0) ?> · Perlu pemeriksaan: <?= (int)($syncReport['ambiguous_count']??0) ?></div>
<?php if(!empty($syncReport['unmatched'])): ?><p><strong>Produk belum ditemukan di AIStarparts</strong></p><ul><?php foreach($syncReport['unmatched'] as $item): ?><li><?=e((string)($item['name']??''))?><?=!empty($item['variant'])?' · '.e((string)$item['variant']):''?> — <?=e((string)($item['reason']??''))?></li><?php endforeach; ?></ul><?php endif; ?>
<?php if(!empty($syncReport['ambiguous'])): ?><p><strong>Produk dengan lebih dari satu kandidat</strong></p><ul><?php foreach($syncReport['ambiguous'] as $item): ?><li><?=e((string)($item['name']??''))?><?=!empty($item['variant'])?' · '.e((string)$item['variant']):''?> — <?=e((string)($item['reason']??''))?></li><?php endforeach; ?></ul><?php endif; ?>
<?php endif; ?>
<div class="ecom-table-wrap" style="margin-top:17px"><table class="ecom-table"><thead><tr><th>Produk website</th><th>Varian / ukuran</th><th>ItemCode SAP pusat</th><th>Status</th></tr></thead><tbody><?php foreach($variants as $v): ?><tr><td><?=e((string)$v['product_name'])?></td><td><?=e((string)$v['variant_label'])?></td><td><code><?=e((string)$v['sap_item_code'])?></code></td><td><span class="ecom-pill <?=((int)$v['is_active']===1?'approved':'')?>"><?=((int)$v['is_active']===1?'Aktif':'Nonaktif')?></span></td></tr><?php endforeach; ?><?php if(!$variants): ?><tr><td colspan="4">Belum ada varian yang tersinkron. Jalankan sinkronisasi otomatis di atas.</td></tr><?php endif; ?></tbody></table></div></div>
<div class="ecom-panel"><h2>Persetujuan Akun Toko / B2B</h2><p class="ecom-note">Hanya akun berstatus Approved yang akan menerima segmen harga Mitra dari pusat checkout. Akun Pending tetap menggunakan harga umum.</p><div class="ecom-table-wrap"><table class="ecom-table"><thead><tr><th>Perusahaan</th><th>Kontak</th><th>Email / Telepon</th><th>Status</th><th>Ubah Status</th></tr></thead><tbody><?php foreach($customers as $c): ?><tr><td><?=e((string)$c['company_name'])?></td><td><?=e((string)$c['contact_name'])?></td><td><?=e((string)$c['email'])?><br><?=e((string)$c['phone'])?></td><td><span class="ecom-pill <?=e((string)$c['status'])?>"><?=e(strtoupper((string)$c['status']))?></span></td><td><form method="post" class="inline-form"><?=csrf_input()?><input type="hidden" name="action" value="customer_status"><input type="hidden" name="customer_id" value="<?= (int)$c['id']?>"><select name="status"><?php foreach($customerStatusOptions as $statusOption): ?><option value="<?=e($statusOption)?>" <?=$c['status']===$statusOption?'selected':''?>><?=e(ucfirst($statusOption))?></option><?php endforeach; ?></select><button type="submit">Simpan</button></form></td></tr><?php endforeach; ?><?php if(!$customers): ?><tr><td colspan="5">Belum ada pendaftaran akun toko.</td></tr><?php endif; ?></tbody></table></div></div>
<div class="ecom-panel"><h2>Harga, Diskon, Stok, Pembayaran dan Monitoring</h2><p>Seluruh sumber data transaksional dikelola di AIStarparts agar harga dan status pesanan WhatsApp maupun website konsisten.</p><p><a href="https://order.starpartsmotor.com/website-integration.php" target="_blank" rel="noopener">Buka konfigurasi integrasi di AIStarparts ↗</a></p><p class="ecom-note">Pastikan shared secret pada commerce.local.php cocok dengan secret yang dibuat dari menu Integrasi Website di AIStarparts. Secret tidak disimpan di database website.</p></div>
<?php endif; ?></main></body></html>
