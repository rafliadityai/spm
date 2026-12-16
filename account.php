<?php
declare(strict_types=1);
require_once __DIR__ . '/config.php';
require_once __DIR__ . '/includes/functions.php';
require_once __DIR__ . '/includes/marketplace.php';
require_once __DIR__ . '/includes/ecommerce.php';

$pageRobots = 'noindex,follow';
$pageTitle = 'Akun Toko / Mitra | PT Star Parts Motor';
$pageDescription = 'Daftar atau masuk akun toko Star Parts Motor.';
$bodyClass = 'spm-account-page';
$error = ''; $success = '';
$marketplaceOrderActionMessage = '';
$marketplaceOrderActionError = '';
if (isset($_GET['logout'])) { unset($_SESSION['spm_ecom_customer_id']); redirect(site_url('account.php?logged_out=1')); }
if (isset($_GET['logged_out'])) $success = 'Anda sudah keluar dari akun toko.';
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    if (!verify_csrf()) $error = 'Sesi keamanan berakhir. Muat ulang halaman.';
    elseif (!spm_ecom_tables_ready()) $error = 'Modul akun toko belum diaktifkan administrator.';
    else {
        global $pdo;
        $action = (string)($_POST['action'] ?? 'login');
        if ($action === 'register') {
            $company = trim((string)($_POST['company_name'] ?? ''));
            $name = trim((string)($_POST['contact_name'] ?? ''));
            $email = strtolower(trim((string)($_POST['email'] ?? '')));
            $phone = normalize_indonesian_phone($_POST['phone'] ?? '', true);
            $password = (string)($_POST['password'] ?? '');
            if ($company === '' || $name === '' || filter_var($email, FILTER_VALIDATE_EMAIL) === false || strlen($phone) < 10 || strlen($phone) > 15 || strlen($password) < 10) $error = 'Lengkapi nama toko, nama kontak, email, nomor telepon dan password minimal 10 karakter.';
            else {
                try {
                    $columns = spm_ecom_table_columns('spm_ecom_customers');
                    $statusColumn = spm_ecom_customer_status_column();
                    if (!$columns || $statusColumn === null) throw new RuntimeException('Struktur tabel akun toko belum sesuai.');
                    $insert = [];
                    if (isset($columns['customer_type'])) $insert['customer_type'] = 'b2b';
                    $insert['company_name'] = $company;
                    $insert['contact_name'] = $name;
                    $insert['email'] = $email;
                    $insert['phone'] = $phone;
                    $insert['password_hash'] = password_hash($password, PASSWORD_DEFAULT);
                    $insert[$statusColumn] = 'pending';
                    if (isset($columns['price_group'])) $insert['price_group'] = 'retail';
                    $insertColumns = array_keys($insert);
                    $quotedColumns = array_map(static fn(string $column): string => '`' . $column . '`', $insertColumns);
                    $placeholders = implode(',', array_fill(0, count($insertColumns), '?'));
                    $sql = 'INSERT INTO spm_ecom_customers (' . implode(',', $quotedColumns) . ') VALUES (' . $placeholders . ')';
                    $st = $pdo->prepare($sql);
                    $st->execute(array_values($insert));
                    $success = 'Pendaftaran berhasil dikirim. Akun Anda menunggu persetujuan Admin Starparts sebelum harga mitra dapat digunakan.';
                } catch (PDOException $e) {
                    $error = ((int)($e->errorInfo[1] ?? 0) === 1062) ? 'Email atau nomor telepon sudah terdaftar.' : 'Pendaftaran belum dapat disimpan. Silakan coba lagi.';
                    error_log('Starparts B2B registration failed: ' . $e->getMessage());
                } catch (Throwable $e) {
                    $error = 'Struktur akun toko belum siap. Silakan hubungi Admin Starparts.';
                    error_log('Starparts B2B registration compatibility error: ' . $e->getMessage());
                }
            }
        } elseif ($action === 'login') {
            $identity = trim((string)($_POST['identity'] ?? ''));
            $password = (string)($_POST['password'] ?? '');
            $phoneIdentity = normalize_indonesian_phone($identity, true);
            $statusColumn = spm_ecom_customer_status_column();
            if ($statusColumn === null) {
                $error = 'Kolom status akun toko tidak ditemukan. Hubungi Admin Starparts.';
            } else {
                $statusSql = '`' . $statusColumn . '`';
                $st = $pdo->prepare("SELECT id,password_hash,{$statusSql} AS raw_status FROM spm_ecom_customers WHERE email=? OR phone=? LIMIT 1");
                $st->execute([strtolower($identity),$phoneIdentity]);
                $row = $st->fetch(PDO::FETCH_ASSOC);
                if (!$row || !password_verify($password,(string)$row['password_hash'])) $error = 'Email/nomor telepon atau password tidak sesuai.';
                else {
                    session_regenerate_id(true);
                    $_SESSION['spm_ecom_customer_id'] = (int)$row['id'];
                    if (spm_ecom_has_column('spm_ecom_customers', 'last_login_at')) {
                        $pdo->prepare('UPDATE spm_ecom_customers SET last_login_at=NOW() WHERE id=?')->execute([(int)$row['id']]);
                    }
                    redirect(site_url('account.php'));
                }
            }
        }
    }
}
$customer = spm_ecom_current_customer();
if ($customer && $_SERVER['REQUEST_METHOD']==='POST' && in_array((string)($_POST['action']??''),['confirm_received','request_return','submit_review'],true)) {
    if (!verify_csrf()) $marketplaceOrderActionError='Sesi keamanan berakhir. Muat ulang halaman.';
    else {
        $orderNo=trim((string)($_POST['order_number']??'')); $act=(string)$_POST['action'];
        $reason=trim((string)($_POST['return_reason']??'')); $desc=trim((string)($_POST['return_description']??''));
        if ($act==='submit_review') {
            $productId=(int)($_POST['product_id']??0); $rating=(int)($_POST['rating']??0); $reviewText=trim((string)($_POST['review_text']??''));
            $st=$pdo->prepare("SELECT items_json FROM spm_marketplace_orders WHERE central_order_number=? AND order_status='completed' AND payment_status='paid' AND ((customer_email<>'' AND customer_email=?) OR (customer_phone<>'' AND customer_phone=?)) LIMIT 1");
            $st->execute([$orderNo,strtolower((string)$customer['email']),normalize_indonesian_phone((string)$customer['phone'],true)]); $orderRow=$st->fetch(PDO::FETCH_ASSOC);
            $purchased=false; foreach((is_array($orderRow)?(json_decode((string)$orderRow['items_json'],true)?:[]):[]) as $line){if((int)($line['product_id']??0)===$productId){$purchased=true;break;}}
            if(!$orderRow || !$purchased || $productId<=0 || $rating<1 || $rating>5 || mb_strlen($reviewText)>1200) $marketplaceOrderActionError='Ulasan hanya dapat dikirim untuk produk yang dibeli dan pesanan telah selesai.';
            else { try{$ins=$pdo->prepare("INSERT INTO spm_product_reviews (product_id,central_order_number,customer_name,customer_email,rating,review_text,status,created_at,updated_at) VALUES (?,?,?,?,?,?,'pending',NOW(),NOW())");$ins->execute([$productId,$orderNo,(string)$customer['contact_name'],strtolower((string)$customer['email']),$rating,($reviewText!==''?$reviewText:null)]);$marketplaceOrderActionMessage='Terima kasih. Ulasan Anda dikirim untuk moderasi sebelum ditampilkan.';}catch(PDOException $e){$marketplaceOrderActionError=((int)($e->errorInfo[1]??0)===1062)?'Anda sudah mengirim ulasan untuk produk ini pada pesanan tersebut.':'Ulasan belum dapat disimpan. Silakan coba kembali.';}} 
        } else {
            $res=spm_marketplace_call_central_order_action($orderNo,(string)$customer['phone'],$act,$reason,$desc);
            if(!empty($res['success'])) $marketplaceOrderActionMessage=(string)$res['message']; else $marketplaceOrderActionError=(string)$res['message'];
        }
    }
}
$marketplaceOrders=$customer?spm_marketplace_customer_orders($customer,25):[];
require __DIR__ . '/includes/header.php';
require __DIR__ . '/includes/navbar.php';
?>
<main id="main-content"><section class="section section-white"><div class="container" style="max-width:980px;padding-top:45px;padding-bottom:70px"><div class="breadcrumb"><a href="<?=e(site_url())?>">Beranda</a><span> / </span><span class="current">Akun Toko</span></div><h1 class="section-title">Akun Toko / Mitra</h1><p class="section-description">Akun toko harus disetujui oleh Admin Starparts sebelum memperoleh harga khusus mitra.</p>
<?php if ($error): ?><div class="spm-account-alert error"><?=e($error)?></div><?php endif; ?><?php if ($success): ?><div class="spm-account-alert success"><?=e($success)?></div><?php endif; ?>
<?php if ($customer): ?><?php if($marketplaceOrderActionMessage!==''): ?><div class="spm-account-alert success"><?=e($marketplaceOrderActionMessage)?></div><?php endif; ?><?php if($marketplaceOrderActionError!==''): ?><div class="spm-account-alert error"><?=e($marketplaceOrderActionError)?></div><?php endif; ?><div class="spm-account-card"><span class="spm-status <?=e($customer['status'])?>"><?=e(strtoupper((string)$customer['status']))?></span><h2><?=e((string)$customer['company_name'])?></h2><p>Kontak: <?=e((string)$customer['contact_name'])?><br>Email: <?=e((string)$customer['email'])?><br>Telepon: <?=e((string)$customer['phone'])?></p><?php if ($customer['status']==='approved'): ?><p>Akun Anda disetujui. Saat checkout melalui website, sistem akan mengirim segmen harga mitra ke pusat transaksi.</p><?php elseif ($customer['status']==='pending'): ?><p>Pendaftaran sedang menunggu pemeriksaan Admin. Sebelum disetujui, checkout tetap memakai harga umum.</p><?php else: ?><p>Status akun Anda belum aktif untuk harga mitra. Hubungi tim Starparts untuk informasi lebih lanjut.</p><?php endif; ?><a href="<?=e(site_url('account.php?logout=1'))?>" class="btn btn-outline">Keluar</a></div>
<?php if($marketplaceOrders): ?><section class="spm-account-card" style="margin-top:18px"><h2>Pesanan Saya</h2><p class="spm-account-muted">Konfirmasi penerimaan dan pengajuan retur tersedia selama 7 hari sejak kurir mencatat barang diterima.</p><?php foreach($marketplaceOrders as $mo): $deadline=!empty($mo['completion_due_at'])?strtotime((string)$mo['completion_due_at']):0; $returnStatus=strtolower((string)($mo['return_status']??'')); $returnActive=in_array($returnStatus,['submitted','reviewing','approved'],true); $eligible=$mo['order_status']==='delivered' && $mo['payment_status']==='paid' && $deadline>time() && empty($mo['return_closed_at']); $canConfirm=$eligible && !$returnActive; $canReturn=$eligible && !$returnActive && $returnStatus!=='closed'; ?><article class="spm-order-card"><div><b><?=e((string)$mo['central_order_number'])?></b><span class="spm-order-status"><?=e(strtoupper(str_replace('_',' ',(string)$mo['order_status'])))?></span><small>Rp<?=number_format((float)$mo['total_amount'],0,',','.')?> · Pembayaran <?=e(strtoupper((string)$mo['payment_status']))?></small><?php if($eligible): ?><small>Batas penyelesaian: <?=e(date('d/m/Y H:i',$deadline))?></small><?php elseif($mo['order_status']==='completed'): ?><small>Pesanan sudah diselesaikan.</small><?php endif; ?><?php if($returnStatus!==''): ?><small>Status retur: <?=e(strtoupper($returnStatus))?><?=!empty($mo['return_reason'])?' · '.e((string)$mo['return_reason']):''?></small><?php if(!empty($mo['return_admin_note'])): ?><small>Catatan Starparts: <?=e((string)$mo['return_admin_note'])?></small><?php endif; ?><?php endif; ?></div><?php if($mo['order_status']==='completed' && $mo['payment_status']==='paid'): $reviewItems=json_decode((string)($mo['items_json']??'[]'),true)?:[]; foreach($reviewItems as $reviewItem): $reviewProductId=(int)($reviewItem['product_id']??0); if($reviewProductId<=0)continue; $already=$pdo->prepare('SELECT status FROM spm_product_reviews WHERE central_order_number=? AND product_id=? LIMIT 1'); $already->execute([(string)$mo['central_order_number'],$reviewProductId]); $reviewStatus=$already->fetchColumn(); ?><?php if($reviewStatus===false): ?><form method="post" class="spm-review-form"><?=csrf_input()?><input type="hidden" name="action" value="submit_review"><input type="hidden" name="order_number" value="<?=e((string)$mo['central_order_number'])?>"><input type="hidden" name="product_id" value="<?=$reviewProductId?>"><b>Ulas <?=e((string)($reviewItem['name']??'Produk'))?></b><select name="rating" required><option value="">Pilih bintang</option><?php for($star=5;$star>=1;$star--):?><option value="<?=$star?>"><?=$star?> ★</option><?php endfor;?></select><textarea name="review_text" maxlength="1200" rows="2" placeholder="Bagaimana pengalaman Anda? (opsional)"></textarea><button type="submit">Kirim Ulasan</button></form><?php else: ?><small>Ulasan: <?=e(strtoupper((string)$reviewStatus))?></small><?php endif; ?><?php endforeach; endif; ?><?php if($canConfirm || $canReturn): ?><div class="spm-order-actions"><?php if($canConfirm): ?><form method="post"><?=csrf_input()?><input type="hidden" name="action" value="confirm_received"><input type="hidden" name="order_number" value="<?=e((string)$mo['central_order_number'])?>"><button type="submit" onclick="return confirm('Konfirmasi bahwa pesanan sudah diterima dengan baik?')">Selesaikan Pesanan</button></form><?php endif; ?><?php if($canReturn): ?><details><summary>Ajukan retur</summary><form method="post" class="spm-return-form"><?=csrf_input()?><input type="hidden" name="action" value="request_return"><input type="hidden" name="order_number" value="<?=e((string)$mo['central_order_number'])?>"><select name="return_reason" required><option value="">Pilih alasan retur</option><?php foreach(['Barang rusak/cacat','Produk tidak sesuai pesanan','Ukuran/varian tidak sesuai','Barang kurang','Lainnya'] as $rr): ?><option><?=e($rr)?></option><?php endforeach; ?></select><textarea name="return_description" rows="2" maxlength="2000" placeholder="Keterangan (opsional)"></textarea><button type="submit">Kirim Pengajuan</button></form></details><?php endif; ?></div><?php endif; ?></article><?php endforeach; ?></section><?php endif; ?>
<?php else: ?><div class="spm-account-grid"><section class="spm-account-card"><h2>Masuk Akun Toko</h2><form method="post"><?=csrf_input()?><input type="hidden" name="action" value="login"><label>Email atau Nomor Telepon<input name="identity" required autocomplete="username"></label><label>Password<input type="password" name="password" required autocomplete="current-password"></label><button class="btn btn-primary" type="submit">Masuk</button></form></section><section class="spm-account-card"><h2>Daftar sebagai Toko / Mitra</h2><form method="post"><?=csrf_input()?><input type="hidden" name="action" value="register"><label>Nama Toko / Perusahaan<input name="company_name" required maxlength="180"></label><label>Nama Kontak<input name="contact_name" required maxlength="150"></label><label>Email<input type="email" name="email" required maxlength="190"></label><label>Nomor Telepon / WhatsApp<input name="phone" required inputmode="tel" placeholder="08xxxxxxxxxx"></label><label>Password (minimal 10 karakter)<input type="password" name="password" required minlength="10" autocomplete="new-password"></label><button class="btn btn-primary" type="submit">Kirim Pendaftaran</button></form></section></div><?php endif; ?>
</div></section></main>
<style>.spm-account-grid{display:grid;grid-template-columns:repeat(2,minmax(0,1fr));gap:20px}.spm-account-card{background:#fff;border:1px solid #e1e7ef;border-radius:15px;padding:23px;box-shadow:0 10px 26px rgba(15,23,42,.05)}.spm-account-card h2{margin-top:0}.spm-account-card label{display:block;font-weight:700;font-size:13px;margin:14px 0}.spm-account-card input{display:block;width:100%;padding:11px 12px;margin-top:6px;border:1px solid #cbd5e1;border-radius:9px}.spm-account-alert{padding:12px 15px;border-radius:10px;margin:14px 0}.spm-account-alert.error{background:#fff0ef;color:#992727}.spm-account-alert.success{background:#e9f8ee;color:#1d6b3f}.spm-order-card{display:flex;justify-content:space-between;gap:14px;padding:14px 0;border-top:1px solid #e8edf2}.spm-order-card>div:first-child{display:grid;gap:5px;min-width:0}.spm-order-card small,.spm-account-muted{font-size:12px;color:#6b7789}.spm-order-status{font-size:10px;font-weight:800;color:#b3212a}.spm-order-actions{display:grid;gap:8px;min-width:160px}.spm-order-actions button{border:0;border-radius:8px;background:#c82027;color:#fff;padding:9px 11px;font-weight:800;font-size:11px;cursor:pointer}.spm-order-actions summary{font-size:11px;color:#c82027;font-weight:800;cursor:pointer}.spm-return-form{display:grid;gap:7px;margin-top:7px}.spm-review-form{display:grid;gap:6px;margin-top:12px;padding-top:10px;border-top:1px dashed #e1e6ed}.spm-review-form b{font-size:11px}.spm-review-form select,.spm-review-form textarea{width:100%;border:1px solid #d6dde7;border-radius:7px;padding:8px;font:inherit;font-size:11px}.spm-review-form button{border:0;border-radius:7px;padding:8px;background:#263247;color:#fff;font-size:11px;font-weight:800}.spm-return-form select,.spm-return-form textarea{width:100%;border:1px solid #d6dde7;border-radius:7px;padding:8px;font:inherit;font-size:11px}@media(max-width:650px){.spm-order-card{display:grid}.spm-order-actions{min-width:0}}.spm-status{display:inline-block;font-size:11px;font-weight:800;border-radius:20px;padding:5px 10px;background:#e8edf5}.spm-status.approved{background:#e6f7ed;color:#176a41}.spm-status.pending{background:#fff3dc;color:#895b0a}@media(max-width:700px){.spm-account-grid{grid-template-columns:1fr}}</style>
<?php require __DIR__ . '/includes/footer.php'; ?>
