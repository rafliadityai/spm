<?php
declare(strict_types=1);
require_once dirname(__DIR__) . '/config.php';
require_once dirname(__DIR__) . '/includes/functions.php';
require_once dirname(__DIR__) . '/includes/affiliate.php';
require_admin_role(['superadmin','admin','seller']);
$admin = current_admin();
$error = '';
$success = '';
$ready = spm_affiliate_tables_ready();

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    if (!verify_csrf()) {
        $error = 'Token keamanan tidak valid. Muat ulang halaman.';
    } elseif (!$ready) {
        $error = 'Jalankan database/phase22_affiliate_program.sql terlebih dahulu.';
    } else {
        $action = (string)($_POST['action'] ?? '');
        try {
            if ($action === 'affiliate_update') {
                $id = (int)($_POST['affiliate_id'] ?? 0);
                $status = (string)($_POST['status'] ?? 'pending');
                $rate = (float)($_POST['commission_rate'] ?? 5);
                if ($id <= 0 || !in_array($status, ['pending','approved','rejected','suspended'], true) || $rate < 0 || $rate > 50) {
                    throw new RuntimeException('Status atau rate komisi tidak valid. Rate dibatasi 0–50%.');
                }
                if ($status === 'approved') {
                    $v=$pdo->prepare("SELECT document_status,whatsapp_status FROM spm_affiliate_verifications WHERE affiliate_id=? LIMIT 1"); $v->execute([$id]); $verified=$v->fetch(PDO::FETCH_ASSOC);
                    if (!$verified || $verified['document_status']!=='verified' || $verified['whatsapp_status']!=='verified') throw new RuntimeException('Affiliate belum dapat disetujui. Verifikasi dokumen KTP/NPWP dan WhatsApp harus berstatus Verified.');
                }
                $st = $pdo->prepare('UPDATE spm_affiliates SET status=?,commission_rate=?,updated_at=NOW() WHERE id=?');
                $st->execute([$status,$rate,$id]);
                $success = 'Status dan rate komisi affiliate berhasil diperbarui.';
            } elseif ($action === 'verification_update') {
                $affiliateId=(int)($_POST['affiliate_id']??0); $documentStatus=(string)($_POST['document_status']??'pending'); $whatsappStatus=(string)($_POST['whatsapp_status']??'pending'); $note=trim((string)($_POST['admin_note']??''));
                if($affiliateId<=0 || !in_array($documentStatus,['incomplete','pending','verified','rejected'],true) || !in_array($whatsappStatus,['pending','verified','rejected'],true)) throw new RuntimeException('Status verifikasi tidak valid.');
                $pdo->prepare("UPDATE spm_affiliate_verifications SET document_status=?,whatsapp_status=?,admin_note=?,verified_at=IF(?='verified' AND ?='verified',NOW(),NULL),verified_by=IF(?='verified' AND ?='verified',?,NULL),updated_at=NOW() WHERE affiliate_id=?")
                    ->execute([$documentStatus,$whatsappStatus,($note!==''?mb_substr($note,0,500):null),$documentStatus,$whatsappStatus,$documentStatus,$whatsappStatus,(int)($admin['id']??0),$affiliateId]);
                if($documentStatus==='verified' && $whatsappStatus==='verified') {
                    $pdo->prepare("UPDATE spm_affiliate_orders SET status='approved',verification_note='Dokumen dan WhatsApp telah diverifikasi; pesanan telah selesai.' ,verified_by=?,verified_at=NOW(),updated_at=NOW() WHERE affiliate_id=? AND status='pending_review' AND EXISTS(SELECT 1 FROM spm_marketplace_orders mo WHERE mo.central_order_number=spm_affiliate_orders.order_ref AND mo.order_status='completed' AND mo.payment_status='paid')")
                        ->execute([(int)($admin['id']??0),$affiliateId]);
                }
                $success='Status verifikasi affiliate berhasil diperbarui.';
            } elseif ($action === 'conversion_add') {
                $affiliateId = (int)($_POST['affiliate_id'] ?? 0);
                $orderRef = trim((string)($_POST['order_ref'] ?? ''));
                $orderTotal = (float)($_POST['order_total'] ?? 0);
                $note = trim((string)($_POST['verification_note'] ?? ''));
                if ($affiliateId <= 0 || $orderRef === '' || mb_strlen($orderRef) > 80 || $orderTotal <= 0 || $orderTotal > 100000000000) {
                    throw new RuntimeException('Affiliate, nomor order, dan nilai order harus diisi dengan benar.');
                }
                $st = $pdo->prepare('SELECT id,commission_rate,status FROM spm_affiliates WHERE id=? LIMIT 1');
                $st->execute([$affiliateId]); $affiliate = $st->fetch(PDO::FETCH_ASSOC);
                if (!$affiliate || (string)$affiliate['status'] !== 'approved') throw new RuntimeException('Affiliate harus berstatus Approved untuk mencatat order referral.');
                $ver=$pdo->prepare("SELECT document_status,whatsapp_status FROM spm_affiliate_verifications WHERE affiliate_id=? LIMIT 1"); $ver->execute([$affiliateId]); $v=$ver->fetch(PDO::FETCH_ASSOC);
                if(!$v || $v['document_status']!=='verified' || $v['whatsapp_status']!=='verified') throw new RuntimeException('Verifikasi KTP, NPWP, dan WhatsApp affiliate belum lengkap.');
                $mo=$pdo->prepare("SELECT commission_base FROM spm_marketplace_orders WHERE central_order_number=? AND affiliate_id=? AND order_status='completed' AND payment_status='paid' LIMIT 1");
                $mo->execute([$orderRef,$affiliateId]); $commissionBase=$mo->fetchColumn();
                if($commissionBase===false || (float)$commissionBase<=0) throw new RuntimeException('Komisi hanya boleh dicatat dari order website yang sudah lunas dan selesai diterima (manual atau otomatis hari ke-7).');
                $rate=(float)$affiliate['commission_rate']; $commission=round((float)$commissionBase*$rate/100,2);
                $ins=$pdo->prepare("INSERT INTO spm_affiliate_orders (affiliate_id,order_ref,order_total,commission_rate,commission_amount,status,verification_note,created_at,updated_at) VALUES (?,?,?,?,?,'approved',?,NOW(),NOW())");
                $ins->execute([$affiliateId,$orderRef,(float)$commissionBase,$rate,$commission,($note!==''?mb_substr($note,0,500):'Order lunas dan selesai; lolos verifikasi.')]);
                $success='Order referral selesai dicatat. Komisi masuk ke saldo dapat dicairkan.';
            } elseif ($action === 'conversion_status') {
                $id = (int)($_POST['conversion_id'] ?? 0);
                $status = (string)($_POST['status'] ?? 'pending_review');
                $note = trim((string)($_POST['verification_note'] ?? ''));
                if ($id <= 0 || !in_array($status, ['approved','rejected'], true)) throw new RuntimeException('Status konversi tidak valid.');
                if ($status==='approved') {
                    $gate=$pdo->prepare("SELECT 1 FROM spm_affiliate_orders ao INNER JOIN spm_marketplace_orders mo ON mo.central_order_number=ao.order_ref AND mo.order_status='completed' AND mo.payment_status='paid' INNER JOIN spm_affiliate_verifications av ON av.affiliate_id=ao.affiliate_id AND av.document_status='verified' AND av.whatsapp_status='verified' WHERE ao.id=? LIMIT 1"); $gate->execute([$id]);
                    if(!$gate->fetchColumn()) throw new RuntimeException('Komisi hanya dapat disetujui setelah pesanan selesai, lunas, dan verifikasi affiliate lengkap.');
                }
                $st = $pdo->prepare('UPDATE spm_affiliate_orders SET status=?,verification_note=?,verified_by=?,verified_at=NOW(),updated_at=NOW() WHERE id=? AND status="pending_review"');
                $st->execute([$status,($note !== '' ? mb_substr($note,0,500) : null),(int)($admin['id'] ?? 0),$id]);
                if ($st->rowCount() < 1) throw new RuntimeException('Order sudah diproses atau tidak ditemukan.');
                $success = $status === 'approved'
                    ? 'Konversi disetujui. Komisi masuk ke saldo affiliate.'
                    : 'Konversi ditolak dan tidak dihitung sebagai komisi.';
            } elseif ($action === 'payout_status') {
                $id = (int)($_POST['payout_id'] ?? 0);
                $status = (string)($_POST['status'] ?? 'pending');
                $note = trim((string)($_POST['admin_note'] ?? ''));
                if ($id <= 0 || !in_array($status, ['approved','paid','rejected'], true)) throw new RuntimeException('Status pencairan tidak valid.');
                $pdo->beginTransaction();
                $st = $pdo->prepare('SELECT id,status,scheduled_for FROM spm_affiliate_payouts WHERE id=? FOR UPDATE');
                $st->execute([$id]);
                $payout = $st->fetch(PDO::FETCH_ASSOC);
                if (!$payout) throw new RuntimeException('Permintaan pencairan tidak ditemukan.');
                if ($status==='paid' && !empty($payout['scheduled_for']) && strtotime((string)$payout['scheduled_for'])>time()) throw new RuntimeException('Pencairan baru dapat ditandai dibayar mulai tanggal '.date('d/m/Y',strtotime((string)$payout['scheduled_for'])).'.');
                $pdo->prepare('UPDATE spm_affiliate_payouts SET status=?,admin_note=?,processed_at=NOW(),processed_by=? WHERE id=?')->execute([$status,($note !== '' ? mb_substr($note,0,500) : null),(int)($admin['id'] ?? 0),$id]);
                if ($status === 'paid') {
                    $pdo->prepare("UPDATE spm_affiliate_orders SET status='paid',updated_at=NOW() WHERE payout_request_id=? AND status='approved'")->execute([$id]);
                } elseif ($status === 'rejected') {
                    $pdo->prepare("UPDATE spm_affiliate_orders SET payout_request_id=NULL,updated_at=NOW() WHERE payout_request_id=? AND status='approved'")->execute([$id]);
                }
                $pdo->commit();
                $success = 'Status pencairan affiliate berhasil diperbarui.';
            }
        } catch (Throwable $e) {
            if ($pdo->inTransaction()) $pdo->rollBack();
            $error = $e instanceof RuntimeException ? $e->getMessage() : 'Perubahan belum dapat disimpan. Pastikan nomor order belum pernah dicatat.';
            if (!$e instanceof RuntimeException) error_log('Starparts affiliate admin error: ' . $e->getMessage());
        }
    }
}

$affiliates = [];
$affiliateSocialAccounts = [];
$affiliateVerifications = [];
$conversions = [];
$payouts = [];
$summary = ['affiliates'=>0,'pending'=>0,'clicks'=>0,'checkouts'=>0,'pending_commission'=>0,'approved_commission'=>0,'paid_commission'=>0];
if ($ready) {
    $affiliates = $pdo->query("SELECT a.*,COALESCE(c.clicks,0) AS clicks,COALESCE(o.orders_total,0) AS orders_total,COALESCE(o.commission_total,0) AS commission_total FROM spm_affiliates a LEFT JOIN (SELECT affiliate_id,COUNT(*) AS clicks FROM spm_affiliate_clicks GROUP BY affiliate_id) c ON c.affiliate_id=a.id LEFT JOIN (SELECT affiliate_id,COUNT(*) AS orders_total,SUM(commission_amount) AS commission_total FROM spm_affiliate_orders GROUP BY affiliate_id) o ON o.affiliate_id=a.id ORDER BY FIELD(a.status,'pending','approved','suspended','rejected'),orders_total DESC,clicks DESC,a.created_at DESC LIMIT 300")->fetchAll(PDO::FETCH_ASSOC) ?: [];
    if (spm_affiliate_social_accounts_ready()) {
        try {
            $socialRows = $pdo->query('SELECT affiliate_id,platform,account_label,profile_url FROM spm_affiliate_social_accounts ORDER BY affiliate_id,created_at DESC')->fetchAll(PDO::FETCH_ASSOC) ?: [];
            foreach ($socialRows as $socialRow) $affiliateSocialAccounts[(int)$socialRow['affiliate_id']][] = $socialRow;
        } catch (Throwable $e) {
            error_log('Starparts affiliate social list unavailable: ' . $e->getMessage());
        }
    }
    foreach ($pdo->query('SELECT * FROM spm_affiliate_verifications')->fetchAll(PDO::FETCH_ASSOC) ?: [] as $vr) $affiliateVerifications[(int)$vr['affiliate_id']]=$vr;
    $conversions = $pdo->query('SELECT o.*,a.full_name,a.affiliate_code FROM spm_affiliate_orders o INNER JOIN spm_affiliates a ON a.id=o.affiliate_id ORDER BY o.created_at DESC LIMIT 150')->fetchAll(PDO::FETCH_ASSOC) ?: [];
    $payouts = $pdo->query('SELECT p.*,a.full_name,a.affiliate_code FROM spm_affiliate_payouts p INNER JOIN spm_affiliates a ON a.id=p.affiliate_id ORDER BY FIELD(p.status,\'pending\',\'approved\',\'paid\',\'rejected\'),p.requested_at DESC LIMIT 150')->fetchAll(PDO::FETCH_ASSOC) ?: [];
    $summary['affiliates'] = (int)$pdo->query('SELECT COUNT(*) FROM spm_affiliates')->fetchColumn();
    $summary['pending'] = (int)$pdo->query("SELECT COUNT(*) FROM spm_affiliates WHERE status='pending'")->fetchColumn();
    $summary['clicks'] = (int)$pdo->query('SELECT COUNT(*) FROM spm_affiliate_clicks')->fetchColumn();
    $summary['checkouts'] = (int)$pdo->query('SELECT COUNT(*) FROM spm_affiliate_clicks WHERE checkout_started_at IS NOT NULL')->fetchColumn();
    foreach ($pdo->query('SELECT status,SUM(commission_amount) AS total FROM spm_affiliate_orders GROUP BY status')->fetchAll(PDO::FETCH_ASSOC) ?: [] as $r) {
        if ($r['status'] === 'pending_review') $summary['pending_commission'] = (float)$r['total'];
        if ($r['status'] === 'approved') $summary['approved_commission'] = (float)$r['total'];
        if ($r['status'] === 'paid') $summary['paid_commission'] = (float)$r['total'];
    }
}
$siteName = (string)get_setting('site_name','PT Star Parts Motor');
?>
<!doctype html><html lang="id"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1"><title>Affiliate | <?=e($siteName)?></title><link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css"><style>
body .admin-main,
body .aff-panel,
body .aff-grid-two > .aff-panel {
    min-width: 0;
}

body .admin-main {
    max-width: 1600px;
    padding: 32px 34px;
}

body .aff-table-wrap {
    min-width: 0;
    max-width: 100%;
    overflow-x: auto;
    border: 1px solid #edf0f4;
    border-radius: 10px;
}

body .aff-head {
    margin: 4px 0 24px;
    padding-bottom: 20px;
    border-bottom: 1px solid #e2e8f0;
}

body .aff-head h1 {
    margin: 2px 0 4px;
    font-size: 28px;
}

body .aff-panel {
    border-radius: 14px;
    box-shadow: 0 8px 24px rgba(15, 23, 42, .045);
}

body .aff-table th {
    background: #f8fafc;
}

body .aff-grid-two {
    grid-template-columns: repeat(2, minmax(0, 1fr));
}

@media (max-width: 1050px) {
    body .aff-grid-two {
        grid-template-columns: minmax(0, 1fr);
    }
}

body{margin:0;background:#f5f7fb;color:#182337;font:14px/1.55 Inter,system-ui,sans-serif}.admin-main{padding:28px;max-width:1600px}.aff-head{display:flex;align-items:center;justify-content:space-between;gap:14px;flex-wrap:wrap;margin:8px 0 22px}.aff-head h1{margin:0}.aff-muted{color:#68758a;font-size:12px}.aff-panels{display:grid;grid-template-columns:repeat(4,1fr);gap:12px;margin:16px 0}.aff-stat{background:#fff;border:1px solid #e3e9f1;border-radius:13px;padding:15px}.aff-stat span{display:block;font-size:11px;color:#6d788a;font-weight:800}.aff-stat strong{display:block;font-size:22px;margin-top:5px}.aff-panel{background:#fff;border:1px solid #e3e9f1;border-radius:15px;padding:20px;margin:16px 0;box-shadow:0 6px 20px rgba(15,23,42,.035)}.aff-panel h2{margin:0 0 10px;font-size:17px}.aff-table-wrap{overflow:auto}.aff-table{width:100%;border-collapse:collapse;min-width:800px}.aff-table th,.aff-table td{padding:10px 9px;text-align:left;vertical-align:middle;border-bottom:1px solid #edf0f4;font-size:11px}.aff-table th{color:#748197;text-transform:uppercase;font-size:9px;letter-spacing:.06em}.aff-table small{display:block;color:#8792a3;font-size:10px}.aff-pill{display:inline-flex;border-radius:30px;padding:4px 8px;background:#eef1f5;font-size:9px;font-weight:900}.aff-pill.approved,.aff-pill.paid{background:#e7f7ed;color:#17633d}.aff-pill.pending,.aff-pill.pending_review{background:#fff3dc;color:#875a0c}.aff-pill.rejected,.aff-pill.suspended{background:#fff0ef;color:#9e282e}.aff-form-inline{display:flex;gap:5px;align-items:center;flex-wrap:wrap}.aff-form-inline input,.aff-form-inline select{max-width:120px;height:31px;border:1px solid #d3dae5;border-radius:7px;padding:5px 7px;font-size:10px}.aff-btn{border:0;border-radius:7px;background:#c82027;color:#fff;padding:8px 10px;font-size:10px;font-weight:850;cursor:pointer}.aff-btn.secondary{background:#34445a}.aff-btn.green{background:#18794e}.aff-grid-two{display:grid;grid-template-columns:1fr 1fr;gap:15px}.aff-message{padding:11px 14px;border-radius:9px;margin:12px 0;font-size:12px}.aff-message.error{background:#fff0ef;color:#98282e}.aff-message.success{background:#eaf8ef;color:#17643b}.aff-add-form{display:grid;grid-template-columns:1.1fr 1fr 1fr 1.3fr auto;gap:9px;align-items:end}.aff-add-form label{font-size:11px;font-weight:800}.aff-add-form input,.aff-add-form select{display:block;width:100%;height:38px;margin-top:5px;border:1px solid #cbd5e1;border-radius:8px;padding:7px 9px}.aff-note{font-size:11px;color:#778397;line-height:1.7}@media(max-width:1050px){.admin-main{padding:18px}.aff-panels{grid-template-columns:repeat(2,1fr)}.aff-add-form{grid-template-columns:1fr 1fr}.aff-add-form button{align-self:end}.aff-grid-two{grid-template-columns:1fr}}@media(max-width:620px){.aff-panels{grid-template-columns:1fr 1fr}.aff-panel{padding:14px}.aff-add-form{grid-template-columns:1fr}.aff-add-form button{width:100%}}
</style></head><body>
<?php render_admin_sidebar_assets(); render_admin_sidebar('affiliates.php'); ?>
<main class="admin-main"><div class="aff-head"><div><small style="color:#64748b;font-weight:800;letter-spacing:.12em">STARPARTS MOTOR</small><h1>Affiliate Management</h1><p class="aff-muted">Kelola pendaftar, link referral, order referral, komisi, dan pencairan.</p></div><a href="<?=e(site_url('affiliate.php'))?>" target="_blank" rel="noopener">Lihat halaman affiliate ↗</a></div>
<?php if($error): ?><div class="aff-message error"><?=e($error)?></div><?php endif; ?><?php if($success): ?><div class="aff-message success"><?=e($success)?></div><?php endif; ?>
<?php if(!$ready): ?><section class="aff-panel"><h2>Aktivasi modul affiliate</h2><p>Import <code>database/phase22_affiliate_program.sql</code> ke database website lalu muat ulang halaman ini.</p></section><?php else: ?>
<div class="aff-panels"><article class="aff-stat"><span>Total affiliate</span><strong><?=number_format($summary['affiliates'])?></strong></article><article class="aff-stat"><span>Menunggu persetujuan</span><strong><?=number_format($summary['pending'])?></strong></article><article class="aff-stat"><span>Klik / Checkout mulai</span><strong><?=number_format($summary['clicks'])?> / <?=number_format($summary['checkouts'])?></strong></article><article class="aff-stat"><span>Komisi disetujui</span><strong><?=e(spm_affiliate_money($summary['approved_commission']))?></strong></article></div>
<section class="aff-panel"><h2>Daftar Affiliate</h2><p class="aff-muted">Admin dapat menyetujui akun, melihat kanal sosial yang ditambahkan affiliate, dan mengatur rate komisi (0–50%). Referral link aktif setelah status Approved.</p><div class="aff-table-wrap"><table class="aff-table"><thead><tr><th>Affiliate</th><th>Platform sosial</th><th>Aktivitas</th><th>Status &amp; komisi</th><th>Aksi</th></tr></thead><tbody><?php foreach($affiliates as $a): ?><tr><td><strong><?=e((string)$a['full_name'])?></strong><small><?=e((string)$a['email'])?> · <?=e((string)$a['phone'])?></small><small>Kode: <b><?=e((string)$a['affiliate_code'])?></b></small></td><td><?php if (!empty($affiliateSocialAccounts[(int)$a['id']])): foreach ($affiliateSocialAccounts[(int)$a['id']] as $socialAccount): ?><a href="<?=e((string)$socialAccount['profile_url'])?>" target="_blank" rel="noopener noreferrer"><?=e(spm_affiliate_platform_label((string)$socialAccount['platform']))?> ↗</a><?php if (!empty($socialAccount['account_label'])): ?><small><?=e((string)$socialAccount['account_label'])?></small><?php endif; ?><?php endforeach; elseif (filter_var((string)$a['social_profile_url'], FILTER_VALIDATE_URL)): ?><?=e(spm_affiliate_platform_label((string)$a['social_platform']))?><small><a href="<?=e((string)$a['social_profile_url'])?>" target="_blank" rel="noopener noreferrer">Lihat profil ↗</a></small><?php else: ?><span class="aff-muted">Belum ada akun</span><?php endif; ?></td><td><?=number_format((int)$a['clicks'])?> klik<small><?=number_format((int)$a['orders_total'])?> order referral · <?=e(spm_affiliate_money($a['commission_total']))?> total komisi</small></td><td><span class="aff-pill <?=e((string)$a['status'])?>"><?=e(strtoupper((string)$a['status']))?></span></td><td><form method="post" class="aff-form-inline"><?=csrf_input()?><input type="hidden" name="action" value="affiliate_update"><input type="hidden" name="affiliate_id" value="<?=(int)$a['id']?>"><select name="status"><?php foreach(['pending','approved','rejected','suspended'] as $option): ?><option value="<?=e($option)?>" <?=$a['status']===$option?'selected':''?>><?=e(ucfirst($option))?></option><?php endforeach; ?></select><input name="commission_rate" type="number" step="0.25" min="0" max="50" value="<?=e((string)$a['commission_rate'])?>" title="Rate komisi %"><button class="aff-btn" type="submit">Simpan</button></form></td></tr><?php endforeach; ?><?php if(!$affiliates): ?><tr><td colspan="5">Belum ada pendaftar affiliate.</td></tr><?php endif; ?></tbody></table></div></section>
<section class="aff-panel"><h2>Verifikasi Identitas Affiliate</h2><p class="aff-note">Buka file KTP/NPWP melalui tautan aman ini. Status WhatsApp ditandai Verified setelah admin menghubungi dan memastikan nomor benar.</p><div class="aff-table-wrap"><table class="aff-table"><thead><tr><th>Affiliate</th><th>Dokumen</th><th>WhatsApp</th><th>Catatan &amp; Status</th><th>Aksi</th></tr></thead><tbody><?php foreach($affiliates as $a): $v=$affiliateVerifications[(int)$a['id']]??null; ?><tr><td><b><?=e((string)$a['full_name'])?></b><small><?=e((string)$a['email'])?> · <?=e((string)$a['phone'])?></small></td><td><?php if(!empty($v['ktp_file_path'])):?><a href="<?=e(base_url('admin/affiliate-document.php?affiliate_id='.(int)$a['id'].'&type=ktp'))?>">Lihat KTP ↗</a><?php else: ?>KTP belum ada<?php endif; ?><small><?php if(!empty($v['npwp_file_path'])):?><a href="<?=e(base_url('admin/affiliate-document.php?affiliate_id='.(int)$a['id'].'&type=npwp'))?>">Lihat NPWP ↗</a><?php else: ?>NPWP belum ada<?php endif; ?></small><small>KTP: <?=e((string)($v['ktp_number']??'-'))?> · NPWP: <?=e((string)($v['npwp_number']??'-'))?></small></td><td><?=e(strtoupper((string)($v['whatsapp_status']??'pending')))?><small><?=e((string)$a['phone'])?></small></td><td><?=e((string)($v['admin_note']??''))?><small>Dokumen: <?=e(strtoupper((string)($v['document_status']??'incomplete')))?></small></td><td><form method="post" class="aff-form-inline"><?=csrf_input()?><input type="hidden" name="action" value="verification_update"><input type="hidden" name="affiliate_id" value="<?=(int)$a['id']?>"><select name="document_status"><option value="incomplete" <?=($v['document_status']??'incomplete')==='incomplete'?'selected':''?>>Belum lengkap</option><option value="pending" <?=($v['document_status']??'')==='pending'?'selected':''?>>Menunggu</option><option value="verified" <?=($v['document_status']??'')==='verified'?'selected':''?>>Verified</option><option value="rejected" <?=($v['document_status']??'')==='rejected'?'selected':''?>>Ditolak</option></select><select name="whatsapp_status"><option value="pending" <?=($v['whatsapp_status']??'pending')==='pending'?'selected':''?>>WA menunggu</option><option value="verified" <?=($v['whatsapp_status']??'')==='verified'?'selected':''?>>WA Verified</option><option value="rejected" <?=($v['whatsapp_status']??'')==='rejected'?'selected':''?>>WA ditolak</option></select><input name="admin_note" placeholder="Catatan" value="<?=e((string)($v['admin_note']??''))?>"><button class="aff-btn">Simpan</button></form></td></tr><?php endforeach; ?></tbody></table></div></section>
<section class="aff-panel"><h2>Catat Order Referral</h2><p class="aff-note">Gunakan setelah nomor order dan pembayaran lunas terverifikasi di AIStarparts. Masukkan subtotal produk yang layak dihitung komisi (setelah diskon, tanpa ongkir); komisi belum menjadi saldo affiliate sampai admin menyetujui konversinya.</p><form method="post" class="aff-add-form"><?=csrf_input()?><input type="hidden" name="action" value="conversion_add"><label>Affiliate<select name="affiliate_id" required><option value="">Pilih affiliate</option><?php foreach($affiliates as $a): if($a['status']!=='approved') continue; ?><option value="<?=(int)$a['id']?>"><?=e((string)$a['full_name'].' · '.$a['affiliate_code'])?></option><?php endforeach; ?></select></label><label>Nomor order pusat<input name="order_ref" required maxlength="80" placeholder="Contoh: WEB-2026-0001"></label><label>Subtotal produk layak komisi (Rp)<input name="order_total" type="number" step="1" min="1" required placeholder="500000"></label><label>Catatan verifikasi<input name="verification_note" maxlength="500" placeholder="Pembayaran lunas terkonfirmasi"></label><button class="aff-btn" type="submit">Catat Order</button></form></section>
<div class="aff-grid-two"><section class="aff-panel"><h2>Verifikasi Konversi</h2><div class="aff-table-wrap"><table class="aff-table"><thead><tr><th>Order / Affiliate</th><th>Nilai</th><th>Komisi</th><th>Status / Aksi</th></tr></thead><tbody><?php foreach($conversions as $o): ?><tr><td><strong><?=e((string)$o['order_ref'])?></strong><small><?=e((string)$o['full_name'])?> · <?=e((string)$o['affiliate_code'])?></small></td><td><?=e(spm_affiliate_money($o['order_total']))?></td><td><?=e(number_format((float)$o['commission_rate'],2,',','.'))?>%<small><?=e(spm_affiliate_money($o['commission_amount']))?></small></td><td><span class="aff-pill <?=e((string)$o['status'])?>"><?=e(strtoupper(str_replace('_',' ',(string)$o['status'])))?></span><?php if($o['status']==='pending_review'): ?><form method="post" class="aff-form-inline" style="margin-top:6px"><?=csrf_input()?><input type="hidden" name="action" value="conversion_status"><input type="hidden" name="conversion_id" value="<?=(int)$o['id']?>"><input name="verification_note" placeholder="Catatan"><button class="aff-btn green" name="status" value="approved">Setujui</button><button class="aff-btn secondary" name="status" value="rejected">Tolak</button></form><?php endif; ?></td></tr><?php endforeach; ?><?php if(!$conversions): ?><tr><td colspan="4">Belum ada order referral.</td></tr><?php endif; ?></tbody></table></div></section>
<section class="aff-panel"><h2>Permintaan Pencairan</h2><div class="aff-table-wrap"><table class="aff-table"><thead><tr><th>Affiliate</th><th>Jumlah</th><th>Jadwal bayar</th><th>Tujuan</th><th>Status / Aksi</th></tr></thead><tbody><?php foreach($payouts as $p): ?><tr><td><strong><?=e((string)$p['full_name'])?></strong><small><?=e((string)$p['affiliate_code'])?> · <?=e(date('d/m/Y',strtotime((string)$p['requested_at'])?:time()))?></small></td><td><?=e(spm_affiliate_money($p['amount']))?></td><td><strong><?=e(!empty($p['scheduled_for'])?date('d/m/Y',strtotime((string)$p['scheduled_for'])):'Belum dijadwalkan')?></strong></td><td><?=e((string)$p['payout_method'])?><small><?=e((string)$p['account_name'])?> · <?=e((string)$p['account_number'])?></small><small><?=e((string)$p['bank_name'])?></small></td><td><span class="aff-pill <?=e((string)$p['status'])?>"><?=e(strtoupper((string)$p['status']))?></span><?php if(in_array($p['status'],['pending','approved'],true)): ?><form method="post" class="aff-form-inline" style="margin-top:6px"><?=csrf_input()?><input type="hidden" name="action" value="payout_status"><input type="hidden" name="payout_id" value="<?=(int)$p['id']?>"><input name="admin_note" placeholder="Catatan"><button class="aff-btn green" name="status" value="paid">Tandai dibayar</button><button class="aff-btn secondary" name="status" value="rejected">Tolak</button></form><?php endif; ?></td></tr><?php endforeach; ?><?php if(!$payouts): ?><tr><td colspan="5">Belum ada permintaan pencairan.</td></tr><?php endif; ?></tbody></table></div></section></div>
<div class="aff-panel"><h2>Catatan mekanisme komisi</h2><p class="aff-note">Klik, checkout-start, status pengiriman, dan penyelesaian order disinkronkan dari checkout pusat melalui callback bertanda tangan. Komisi hanya dibuat sekali setelah pembayaran lunas, pesanan selesai, tidak ada retur aktif, dan identitas affiliate terverifikasi. Admin dapat meninjau komisi yang masih menunggu verifikasi.</p></div>
<?php endif; ?></main></body></html>
