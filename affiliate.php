<?php
declare(strict_types=1);
require_once __DIR__ . '/config.php';
require_once __DIR__ . '/includes/functions.php';
require_once __DIR__ . '/includes/marketplace.php';
require_once __DIR__ . '/includes/affiliate.php';

$pageTitle = 'Program Affiliate Starparts | PT Star Parts Motor';
$pageDescription = 'Daftar program affiliate Starparts, bagikan rekomendasi produk, pantau klik, dan kelola komisi Anda.';
$pageRobots = 'noindex,follow';
$bodyClass = 'spm-affiliate-page';
$error = '';
$success = '';

if (isset($_GET['logout'])) {
    unset($_SESSION['spm_affiliate_id']);
    redirect(site_url('affiliate.php?logged_out=1'));
}
if (isset($_GET['logged_out'])) $success = 'Anda telah keluar dari akun affiliate.';
$affiliateMinPayout = (float)spm_marketplace_setting('affiliate_minimum_payout', '100000');
$affiliatePayoutDay = max(1,min(28,(int)spm_marketplace_setting('affiliate_payout_day','25')));
$verificationDir = __DIR__ . '/storage/affiliate-verification';

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    if (!verify_csrf()) {
        $error = 'Sesi keamanan berakhir. Muat ulang halaman dan coba kembali.';
    } elseif (!spm_affiliate_tables_ready()) {
        $error = 'Modul affiliate belum diaktifkan. Admin perlu menjalankan database/phase22_affiliate_program.sql.';
    } else {
        $action = (string)($_POST['action'] ?? '');
        try {
            if ($action === 'register') {
                $name = trim((string)($_POST['full_name'] ?? ''));
                $email = strtolower(trim((string)($_POST['email'] ?? '')));
                $phone = normalize_indonesian_phone($_POST['phone'] ?? '', true);
                $password = (string)($_POST['password'] ?? '');
                // Social accounts can be added after registration from the affiliate dashboard.
                // Keep legacy columns populated with neutral values for backward compatibility.
                if (mb_strlen($name) < 2 || mb_strlen($name) > 150 || filter_var($email, FILTER_VALIDATE_EMAIL) === false || strlen($phone) < 10 || strlen($phone) > 15 || strlen($password) < 10) {
                    $error = 'Lengkapi nama, email, nomor WhatsApp, dan password minimal 10 karakter.';
                } else {
                    $inserted = false;
                    for ($attempt = 0; $attempt < 4 && !$inserted; $attempt++) {
                        $code = spm_affiliate_code_make($name);
                        try {
                            $st = $pdo->prepare("INSERT INTO spm_affiliates (affiliate_code,full_name,email,phone,password_hash,social_platform,social_profile_url,status,commission_rate,created_at,updated_at) VALUES (?,?,?,?,?,'other','','pending',5.00,NOW(),NOW())");
                            $st->execute([$code,$name,$email,$phone,password_hash($password, PASSWORD_DEFAULT)]);
                            $affiliateId = (int)$pdo->lastInsertId();
                            session_regenerate_id(true);
                            $_SESSION['spm_affiliate_id'] = $affiliateId;
                            $inserted = true;
                            $success = 'Pendaftaran berhasil. Akun Anda sedang menunggu verifikasi tim Starparts.';
                        } catch (PDOException $e) {
                            if ((int)($e->errorInfo[1] ?? 0) === 1062 && $attempt < 3) {
                                // Retry code collision; a duplicate email/phone will be caught below.
                                $dupe = $pdo->prepare('SELECT id FROM spm_affiliates WHERE email=? OR phone=? LIMIT 1');
                                $dupe->execute([$email,$phone]);
                                if ($dupe->fetchColumn()) throw new RuntimeException('Email atau nomor WhatsApp sudah digunakan akun affiliate lain.');
                                continue;
                            }
                            throw $e;
                        }
                    }
                    if (!$inserted) $error = 'Kode affiliate belum berhasil dibuat. Silakan ulangi pendaftaran.';
                }
            } elseif ($action === 'login') {
                $identity = trim((string)($_POST['identity'] ?? ''));
                $phoneIdentity = normalize_indonesian_phone($identity, true);
                $st = $pdo->prepare('SELECT id,password_hash,status FROM spm_affiliates WHERE email=? OR phone=? LIMIT 1');
                $st->execute([strtolower($identity),$phoneIdentity]);
                $row = $st->fetch(PDO::FETCH_ASSOC);
                if (!$row || !password_verify((string)($_POST['password'] ?? ''), (string)$row['password_hash'])) {
                    $error = 'Email/nomor WhatsApp atau password tidak sesuai.';
                } else {
                    session_regenerate_id(true);
                    $_SESSION['spm_affiliate_id'] = (int)$row['id'];
                    $pdo->prepare('UPDATE spm_affiliates SET last_login_at=NOW() WHERE id=?')->execute([(int)$row['id']]);
                    redirect(site_url('affiliate.php'));
                }
            } elseif ($action === 'social_add') {
                $affiliate = spm_affiliate_current();
                if (!$affiliate) throw new RuntimeException('Silakan masuk kembali ke akun affiliate Anda.');
                if (!spm_affiliate_social_accounts_ready()) throw new RuntimeException('Fitur akun media sosial belum diaktifkan. Admin perlu menjalankan database/phase23_affiliate_social_accounts.sql.');
                $platform = strtolower(trim((string)($_POST['social_platform'] ?? 'other')));
                $profileUrl = trim((string)($_POST['social_profile_url'] ?? ''));
                $label = trim((string)($_POST['account_label'] ?? ''));
                $allowedPlatforms = ['tiktok','instagram','youtube','facebook','x','threads','linkedin','telegram','twitch','website','other'];
                $urlParts = $profileUrl !== '' ? parse_url($profileUrl) : false;
                $validUrl = strlen($profileUrl) <= 500 && filter_var($profileUrl, FILTER_VALIDATE_URL) !== false
                    && is_array($urlParts)
                    && in_array(strtolower((string)($urlParts['scheme'] ?? '')), ['http','https'], true)
                    && trim((string)($urlParts['host'] ?? '')) !== '';
                if (!in_array($platform, $allowedPlatforms, true) || !$validUrl || mb_strlen($label) > 100) {
                    throw new RuntimeException('Pilih platform dan masukkan tautan profil yang valid (http/https).');
                }
                $urlHash = hash('sha256', rtrim(strtolower(trim($profileUrl)), '/'));
                try {
                    $st = $pdo->prepare('INSERT INTO spm_affiliate_social_accounts (affiliate_id,platform,account_label,profile_url,url_hash,created_at) VALUES (?,?,?,?,?,NOW())');
                    $st->execute([(int)$affiliate['id'],$platform,($label !== '' ? $label : null),$profileUrl,$urlHash]);
                } catch (PDOException $e) {
                    if ((int)($e->errorInfo[1] ?? 0) === 1062) throw new RuntimeException('Tautan akun media sosial tersebut sudah ditambahkan.');
                    throw $e;
                }
                $success = 'Akun media sosial berhasil ditambahkan.';
            } elseif ($action === 'social_delete') {
                $affiliate = spm_affiliate_current();
                if (!$affiliate) throw new RuntimeException('Silakan masuk kembali ke akun affiliate Anda.');
                if (!spm_affiliate_social_accounts_ready()) throw new RuntimeException('Fitur akun media sosial belum diaktifkan.');
                $socialId = (int)($_POST['social_account_id'] ?? 0);
                if ($socialId <= 0) throw new RuntimeException('Akun media sosial tidak ditemukan.');
                $st = $pdo->prepare('DELETE FROM spm_affiliate_social_accounts WHERE id=? AND affiliate_id=?');
                $st->execute([$socialId,(int)$affiliate['id']]);
                if ($st->rowCount() < 1) throw new RuntimeException('Akun media sosial sudah dihapus atau tidak ditemukan.');
                $success = 'Akun media sosial berhasil dihapus.';
            } elseif ($action === 'verification_submit') {
                $affiliate = spm_affiliate_current();
                if (!$affiliate || !spm_marketplace_table_ready('spm_affiliate_verifications')) throw new RuntimeException('Sesi affiliate atau modul verifikasi belum tersedia.');
                $ktp=preg_replace('/\D+/', '', (string)($_POST['ktp_number']??'')) ?? '';
                $npwp=preg_replace('/\D+/', '', (string)($_POST['npwp_number']??'')) ?? '';
                $wa=normalize_indonesian_phone((string)($_POST['verification_phone']??''),true);
                if (!preg_match('/^\d{16}$/',$ktp) || !preg_match('/^(\d{15}|\d{16})$/',$npwp) || strlen($wa)<10 || strlen($wa)>15) throw new RuntimeException('Nomor KTP harus 16 digit, NPWP 15–16 digit, dan WhatsApp harus valid.');
                if (!is_dir($verificationDir) && !mkdir($verificationDir,0700,true) && !is_dir($verificationDir)) throw new RuntimeException('Folder penyimpanan verifikasi belum dapat dibuat.');
                $savePrivateUpload = static function(string $field,string $prefix,string $directory): ?string {
                    if (empty($_FILES[$field]) || !is_array($_FILES[$field]) || (int)($_FILES[$field]['error']??UPLOAD_ERR_NO_FILE)===UPLOAD_ERR_NO_FILE) return null;
                    $f=$_FILES[$field]; if ((int)($f['error']??UPLOAD_ERR_OK)!==UPLOAD_ERR_OK || (int)($f['size']??0)>5*1024*1024) throw new RuntimeException('File '.$prefix.' harus berukuran maksimal 5 MB.');
                    $tmp=(string)($f['tmp_name']??''); if (!is_uploaded_file($tmp)) throw new RuntimeException('Upload '.$prefix.' tidak valid.');
                    $mime=(new finfo(FILEINFO_MIME_TYPE))->file($tmp); $ext=['image/jpeg'=>'jpg','image/png'=>'png','application/pdf'=>'pdf'][$mime]??null;
                    if (!$ext) throw new RuntimeException('File '.$prefix.' harus JPG, PNG, atau PDF.');
                    $name=$prefix.'-'.bin2hex(random_bytes(18)).'.'.$ext; $dest=$directory.'/'.$name;
                    if (!move_uploaded_file($tmp,$dest)) throw new RuntimeException('File '.$prefix.' tidak dapat disimpan.'); @chmod($dest,0600);
                    return 'storage/affiliate-verification/'.$name;
                };
                $ktpPath=$savePrivateUpload('ktp_file','ktp',$verificationDir);
                $npwpPath=$savePrivateUpload('npwp_file','npwp',$verificationDir);
                $pdo->beginTransaction();
                $pdo->prepare('UPDATE spm_affiliates SET phone=?,updated_at=NOW() WHERE id=?')->execute([$wa,(int)$affiliate['id']]);
                $existing=$pdo->prepare('SELECT ktp_file_path,npwp_file_path FROM spm_affiliate_verifications WHERE affiliate_id=? FOR UPDATE'); $existing->execute([(int)$affiliate['id']]); $old=$existing->fetch(PDO::FETCH_ASSOC)?:[];
                $ktpPath=$ktpPath ?? ($old['ktp_file_path']??null); $npwpPath=$npwpPath ?? ($old['npwp_file_path']??null);
                $documentStatus=($ktpPath && $npwpPath)?'pending':'incomplete';
                $pdo->prepare("INSERT INTO spm_affiliate_verifications (affiliate_id,ktp_number,npwp_number,ktp_file_path,npwp_file_path,whatsapp_status,document_status,admin_note,submitted_at,created_at,updated_at) VALUES (?,?,?,?,?,'pending',?,NULL,NOW(),NOW(),NOW()) ON DUPLICATE KEY UPDATE ktp_number=VALUES(ktp_number),npwp_number=VALUES(npwp_number),ktp_file_path=VALUES(ktp_file_path),npwp_file_path=VALUES(npwp_file_path),whatsapp_status='pending',document_status=VALUES(document_status),admin_note=NULL,submitted_at=NOW(),verified_at=NULL,verified_by=NULL,updated_at=NOW()")
                    ->execute([(int)$affiliate['id'],$ktp,$npwp,$ktpPath,$npwpPath,$documentStatus]);
                $pdo->commit(); $success='Data verifikasi berhasil dikirim. Tim Starparts akan memeriksa dokumen dan nomor WhatsApp Anda.';
            } elseif ($action === 'request_payout') {
                $affiliate = spm_affiliate_current();
                if (!$affiliate || (string)$affiliate['status'] !== 'approved') throw new RuntimeException('Hanya affiliate aktif yang dapat mengajukan pencairan.');
                $ver=$pdo->prepare("SELECT document_status,whatsapp_status FROM spm_affiliate_verifications WHERE affiliate_id=? LIMIT 1"); $ver->execute([(int)$affiliate['id']]); $vs=$ver->fetch(PDO::FETCH_ASSOC);
                if (!$vs || $vs['document_status']!=='verified' || $vs['whatsapp_status']!=='verified') throw new RuntimeException('Verifikasi KTP, NPWP, dan WhatsApp harus disetujui Admin sebelum pencairan.');
                $method = strtolower(trim((string)($_POST['payout_method'] ?? '')));
                $accountName = trim((string)($_POST['account_name'] ?? ''));
                $accountNumber = preg_replace('/\s+/', '', trim((string)($_POST['account_number'] ?? ''))) ?? '';
                $bankName = trim((string)($_POST['bank_name'] ?? ''));
                if (!in_array($method, ['bank','ewallet'], true) || $accountName === '' || $accountNumber === '' || ($method === 'bank' && $bankName === '')) {
                    throw new RuntimeException('Lengkapi metode, nama pemilik, nomor rekening/e-wallet, dan nama bank bila memilih transfer bank.');
                }
                $pdo->beginTransaction();
                // Serialize payout requests for this affiliate before reading the eligible balance.
                $lockStmt = $pdo->prepare('SELECT id FROM spm_affiliates WHERE id=? FOR UPDATE');
                $lockStmt->execute([(int)$affiliate['id']]);
                if (!$lockStmt->fetchColumn()) throw new RuntimeException('Akun affiliate tidak ditemukan.');
                $balanceStmt = $pdo->prepare("SELECT COALESCE(SUM(commission_amount),0) FROM spm_affiliate_orders WHERE affiliate_id=? AND status='approved' AND payout_request_id IS NULL");
                $balanceStmt->execute([(int)$affiliate['id']]);
                $available = (float)$balanceStmt->fetchColumn();
                $minimumPayout=(float)spm_marketplace_setting('affiliate_minimum_payout','100000');
                if ($available < $minimumPayout) throw new RuntimeException('Saldo yang dapat dicairkan minimal ' . spm_affiliate_money($minimumPayout) . '.');
                $pdo->prepare('UPDATE spm_affiliates SET payout_method=?,payout_account_name=?,payout_account_number=?,payout_bank=?,updated_at=NOW() WHERE id=?')->execute([$method,$accountName,$accountNumber,($method === 'bank' ? $bankName : null),(int)$affiliate['id']]);
                $scheduledFor = spm_marketplace_next_payout_at($affiliatePayoutDay);
                $ins = $pdo->prepare("INSERT INTO spm_affiliate_payouts (affiliate_id,amount,payout_method,account_name,account_number,bank_name,status,scheduled_for,requested_at) VALUES (?,?,?,?,?,?,'pending',?,NOW())");
                $ins->execute([(int)$affiliate['id'],$available,$method,$accountName,$accountNumber,($method === 'bank' ? $bankName : null),$scheduledFor]);
                $payoutId = (int)$pdo->lastInsertId();
                $pdo->prepare("UPDATE spm_affiliate_orders SET payout_request_id=? WHERE affiliate_id=? AND status='approved' AND payout_request_id IS NULL")->execute([$payoutId,(int)$affiliate['id']]);
                $pdo->commit();
                $success = 'Permintaan pencairan berhasil dikirim dan menunggu pemeriksaan Admin Starparts.';
            }
        } catch (Throwable $e) {
            if ($pdo->inTransaction()) $pdo->rollBack();
            $error = $e instanceof RuntimeException ? $e->getMessage() : 'Permintaan belum dapat diproses. Silakan periksa data dan coba lagi.';
            if (!($e instanceof RuntimeException)) error_log('Starparts affiliate action failed: ' . $e->getMessage());
        }
    }
}

$affiliate = spm_affiliate_current();
$stats = $affiliate ? spm_affiliate_dashboard_stats((int)$affiliate['id']) : [];
$recentOrders = [];
$payoutRows = [];
$productRows = [];
$socialRows = [];
$socialAccountsReady = spm_affiliate_social_accounts_ready();
$verification = null;
if ($affiliate && spm_marketplace_table_ready('spm_affiliate_verifications')) { $vs=$pdo->prepare('SELECT ktp_number,npwp_number,ktp_file_path,npwp_file_path,whatsapp_status,document_status,admin_note,submitted_at FROM spm_affiliate_verifications WHERE affiliate_id=? LIMIT 1'); $vs->execute([(int)$affiliate['id']]); $verification=$vs->fetch(PDO::FETCH_ASSOC)?:null; }
$shareLink = '';
$shareCaption = 'Saya merekomendasikan produk otomotif dari Starparts. Cek produk dan rekomendasi ban motor di sini:';
$selectedProductSlug = trim((string)($_GET['product'] ?? ''));
if ($affiliate && spm_affiliate_tables_ready()) {
    if ($socialAccountsReady) {
        $st = $pdo->prepare('SELECT id,platform,account_label,profile_url FROM spm_affiliate_social_accounts WHERE affiliate_id=? ORDER BY created_at DESC,id DESC');
        $st->execute([(int)$affiliate['id']]);
        $socialRows = $st->fetchAll(PDO::FETCH_ASSOC) ?: [];
    }
    $st = $pdo->prepare('SELECT order_ref,order_total,commission_amount,status,created_at FROM spm_affiliate_orders WHERE affiliate_id=? ORDER BY created_at DESC LIMIT 10');
    $st->execute([(int)$affiliate['id']]);
    $recentOrders = $st->fetchAll(PDO::FETCH_ASSOC) ?: [];
    $st = $pdo->prepare('SELECT amount,payout_method,account_name,account_number,bank_name,status,scheduled_for,requested_at,processed_at FROM spm_affiliate_payouts WHERE affiliate_id=? ORDER BY requested_at DESC LIMIT 8');
    $st->execute([(int)$affiliate['id']]);
    $payoutRows = $st->fetchAll(PDO::FETCH_ASSOC) ?: [];
    $productRows = $pdo->query('SELECT slug,name FROM products WHERE is_active=1 ORDER BY name ASC LIMIT 250')->fetchAll(PDO::FETCH_ASSOC) ?: [];
    $destination = '';
    if ($selectedProductSlug !== '') {
        foreach ($productRows as $productRow) {
            if (hash_equals((string)$productRow['slug'], $selectedProductSlug)) {
                $destination = 'produk/' . rawurlencode((string)$productRow['slug']);
                $shareCaption = 'Cek produk ' . (string)$productRow['name'] . ' dari Starparts. Detail produk dan pilihan pembelian ada di sini:';
                break;
            }
        }
    }
    if ($destination === '') $selectedProductSlug = '';
    $shareLink = (string)$affiliate['status'] === 'approved' ? spm_affiliate_build_link((string)$affiliate['affiliate_code'], $destination) : '';
}

require __DIR__ . '/includes/header.php';
require __DIR__ . '/includes/navbar.php';
?>
<main id="main-content" class="spm-affiliate-shell">
    <section class="section section-white spm-affiliate-section"><div class="container spm-affiliate-container">
        <?php if ($error !== ''): ?><div class="spm-aff-alert error"><?=e($error)?></div><?php endif; ?>
        <?php if ($success !== ''): ?><div class="spm-aff-alert success"><?=e($success)?></div><?php endif; ?>
        <?php if (!spm_affiliate_tables_ready()): ?>
            <div class="spm-aff-card"><h2>Program affiliate belum diaktifkan</h2><p>Admin perlu mengimpor file <code>database/phase22_affiliate_program.sql</code> terlebih dahulu. Setelah itu, halaman pendaftaran dan dashboard akan tersedia.</p></div>
        <?php elseif ($affiliate): ?>
            <div class="spm-aff-dashboard-head"><div><span class="spm-aff-kicker">DASHBOARD AFFILIATE</span><h2>Halo, <?=e((string)$affiliate['full_name'])?>!</h2><p>Pantau aktivitas promosi dan perkembangan komisi Anda.</p></div><div class="spm-aff-head-actions"><span class="spm-aff-status <?=e((string)$affiliate['status'])?>"><?=e(strtoupper((string)$affiliate['status']))?></span><a href="<?=e(site_url('affiliate.php?logout=1'))?>" class="spm-aff-logout">Keluar</a></div></div>
            <?php if ((string)$affiliate['status'] !== 'approved'): ?><div class="spm-aff-card spm-aff-pending"><h3><?=((string)$affiliate['status']==='pending'?'Pendaftaran sedang ditinjau':'Status akun affiliate: '.strtoupper((string)$affiliate['status']))?></h3><p><?=((string)$affiliate['status']==='pending'?'Tim Starparts akan memeriksa profil dan akun sosial Anda. Link referral dan pencatatan klik akan aktif setelah akun disetujui.':'Silakan hubungi tim Starparts untuk informasi lebih lanjut mengenai status akun Anda.')?></p></div><?php else: ?>
                <div class="spm-aff-stats-grid">
                    <article class="spm-aff-stat"><span>Total klik link</span><strong><?=number_format((int)$stats['clicks'])?></strong><small>Pengunjung dari link Anda</small></article>
                    <article class="spm-aff-stat"><span>Mulai checkout</span><strong><?=number_format((int)$stats['checkout_starts'])?></strong><small>Checkout yang diarahkan dari website</small></article>
                    <article class="spm-aff-stat"><span>Order menunggu verifikasi</span><strong><?=number_format((int)$stats['pending_orders'])?></strong><small>Komisi <?=e(spm_affiliate_money($stats['pending_commission']))?></small></article>
                    <article class="spm-aff-stat accent"><span>Saldo dapat dicairkan</span><strong><?=e(spm_affiliate_money($stats['available_commission']))?></strong><small><?=number_format((int)$stats['approved_orders'])?> order terverifikasi</small></article>
                </div>
                <div class="spm-aff-dashboard-grid">
                    <section class="spm-aff-card spm-aff-share-card"><div class="spm-aff-section-head"><div><span class="spm-aff-kicker">LINK PROMOSI</span><h3>Bagikan ke audiens Anda</h3></div><span class="spm-aff-code"><?=e((string)$affiliate['affiliate_code'])?></span></div>
                        <form method="get" class="spm-aff-product-link"><label for="spmAffProduct">Pilih halaman yang ingin dipromosikan</label><select id="spmAffProduct" name="product"><option value="">Homepage Starparts</option><option value="__finder" <?=($_GET['product']??'')==='__finder'?'selected':''?>>Cari ban sesuai motor</option><option value="__catalog" <?=($_GET['product']??'')==='__catalog'?'selected':''?>>Katalog produk</option><?php foreach ($productRows as $productRow): ?><option value="<?=e((string)$productRow['slug'])?>" <?=$selectedProductSlug===(string)$productRow['slug']?'selected':''?>><?=e((string)$productRow['name'])?></option><?php endforeach; ?></select><button type="submit">Buat link</button></form>
                        <?php
                            if (($_GET['product'] ?? '') === '__finder') $shareLink = spm_affiliate_build_link((string)$affiliate['affiliate_code'], 'rekomendasi-ban.php');
                            elseif (($_GET['product'] ?? '') === '__catalog') $shareLink = spm_affiliate_build_link((string)$affiliate['affiliate_code'], 'products.php');
                            elseif ($shareLink === '') $shareLink = spm_affiliate_build_link((string)$affiliate['affiliate_code']);
                        ?>
                        <div class="spm-aff-link-row"><input id="spmAffiliateLink" readonly value="<?=e($shareLink)?>"><button type="button" data-copy-affiliate="spmAffiliateLink"><i class="fa-regular fa-copy"></i> Salin link</button></div>
                        <div class="spm-aff-share-actions"><a target="_blank" rel="noopener" href="https://wa.me/?text=<?=rawurlencode($shareCaption.' '.$shareLink)?>"><i class="fa-brands fa-whatsapp"></i> WhatsApp</a><a target="_blank" rel="noopener" href="https://www.facebook.com/sharer/sharer.php?u=<?=rawurlencode($shareLink)?>"><i class="fa-brands fa-facebook"></i> Facebook</a><button type="button" data-copy-caption><i class="fa-regular fa-message"></i> Salin caption</button><button type="button" data-native-share><i class="fa-solid fa-share-nodes"></i> Bagikan</button></div>
                        <p class="spm-aff-note">Cookie referral berlaku 30 hari dengan metode last-click: link affiliate terakhir yang dikunjungi akan menjadi sumber atribusi.</p>
                        <textarea id="spmAffiliateCaption" readonly><?=e($shareCaption.' '.$shareLink)?></textarea>
                    </section>
                    <section class="spm-aff-card"><div class="spm-aff-section-head"><div><span class="spm-aff-kicker">KOMISI</span><h3>Ringkasan penghasilan</h3></div></div><div class="spm-aff-earn-row"><span>Komisi menunggu verifikasi</span><strong><?=e(spm_affiliate_money($stats['pending_commission']))?></strong></div><div class="spm-aff-earn-row"><span>Komisi disetujui</span><strong><?=e(spm_affiliate_money($stats['approved_commission']))?></strong></div><div class="spm-aff-earn-row"><span>Komisi sudah dibayarkan</span><strong><?=e(spm_affiliate_money($stats['paid_commission']))?></strong></div><div class="spm-aff-earn-row total"><span>Rate komisi akun</span><strong><?=e(number_format((float)$affiliate['commission_rate'],2,',','.'))?>%</strong></div><p class="spm-aff-note">Komisi baru masuk setelah pesanan selesai diterima atau otomatis selesai pada hari ke-7. Pencairan dijadwalkan tanggal <?=e((string)$affiliatePayoutDay)?>. Tanggal proses permintaan Anda: <?=e(date('d/m/Y',strtotime(spm_marketplace_next_payout_at($affiliatePayoutDay))))?>.</p></section>
                </div>
                <section class="spm-aff-card spm-aff-payout-card"><div class="spm-aff-section-head"><div><span class="spm-aff-kicker">WITHDRAWAL</span><h3>Ajukan pencairan komisi</h3></div><span class="spm-aff-minimum">Minimum <?=e(spm_affiliate_money($affiliateMinPayout))?> · Jadwal tanggal <?=e((string)$affiliatePayoutDay)?> setiap bulan</span></div><form method="post" class="spm-aff-payout-form"><?=csrf_input()?><input type="hidden" name="action" value="request_payout"><label>Metode pencairan<select name="payout_method" required><option value="bank">Transfer bank</option><option value="ewallet">E-wallet</option></select></label><label>Nama pemilik<input name="account_name" required maxlength="150" value="<?=e((string)($affiliate['payout_account_name']??''))?>"></label><label>Nomor rekening / e-wallet<input name="account_number" required maxlength="100" value="<?=e((string)($affiliate['payout_account_number']??''))?>"></label><label>Nama bank (untuk transfer bank)<input name="bank_name" maxlength="100" value="<?=e((string)($affiliate['payout_bank']??''))?>" placeholder="Contoh: BCA"></label><button type="submit" <?=((float)$stats['available_commission'] < $affiliateMinPayout)?'disabled':''?>>Ajukan pencairan</button></form></section>
                <details class="spm-aff-history"><summary>Riwayat order dan pencairan <span>Lihat detail</span></summary><div class="spm-aff-dashboard-grid">
                    <section class="spm-aff-card"><div class="spm-aff-section-head"><div><span class="spm-aff-kicker">ORDER REFERRAL</span><h3>Riwayat order</h3></div></div><div class="spm-aff-table-wrap"><table class="spm-aff-table"><thead><tr><th>Order</th><th>Nilai order</th><th>Komisi</th><th>Status</th></tr></thead><tbody><?php foreach($recentOrders as $order): ?><tr><td><?=e((string)$order['order_ref'])?><small><?=e(date('d/m/Y',strtotime((string)$order['created_at'])?:time()))?></small></td><td><?=e(spm_affiliate_money($order['order_total']))?></td><td><?=e(spm_affiliate_money($order['commission_amount']))?></td><td><span class="spm-aff-status <?=e((string)$order['status'])?>"><?=e(strtoupper(str_replace('_',' ',(string)$order['status'])))?></span></td></tr><?php endforeach; ?><?php if(!$recentOrders): ?><tr><td colspan="4">Belum ada order yang dicatat.</td></tr><?php endif; ?></tbody></table></div></section>
                    <section class="spm-aff-card"><div class="spm-aff-section-head"><div><span class="spm-aff-kicker">PAYOUT</span><h3>Riwayat pencairan</h3></div></div><div class="spm-aff-table-wrap"><table class="spm-aff-table"><thead><tr><th>Pengajuan</th><th>Jadwal</th><th>Jumlah</th><th>Tujuan</th><th>Status</th></tr></thead><tbody><?php foreach($payoutRows as $payout): ?><tr><td><?=e(date('d/m/Y',strtotime((string)$payout['requested_at'])?:time()))?></td><td><?=e(!empty($payout['scheduled_for'])?date('d/m/Y',strtotime((string)$payout['scheduled_for'])):'—')?></td><td><?=e(spm_affiliate_money($payout['amount']))?></td><td><?=e((string)$payout['payout_method'])?><small><?=e((string)$payout['account_number'])?></small></td><td><span class="spm-aff-status <?=e((string)$payout['status'])?>"><?=e(strtoupper((string)$payout['status']))?></span></td></tr><?php endforeach; ?><?php if(!$payoutRows): ?><tr><td colspan="5">Belum ada permintaan pencairan.</td></tr><?php endif; ?></tbody></table></div></section>
                </div></details>
            <?php endif; ?>
            <section class="spm-aff-card spm-aff-verify-card">
                <div class="spm-aff-section-head"><div><span class="spm-aff-kicker">VERIFIKASI AKUN</span><h3>Verifikasi KTP, NPWP & WhatsApp</h3></div><span class="spm-aff-status <?=e((string)($verification['document_status']??'incomplete'))?>"><?=e(strtoupper((string)($verification['document_status']??'BELUM LENGKAP')))?></span></div>
                <?php if (!empty($verification['admin_note'])): ?><p class="spm-aff-note"><?=e((string)$verification['admin_note'])?></p><?php endif; ?>
                <p class="spm-aff-note">Lengkapi data dan unggah foto/dokumen KTP serta NPWP. WhatsApp akan diperiksa oleh Admin. Dokumen hanya dapat diakses petugas yang berwenang.</p>
                <form method="post" enctype="multipart/form-data" class="spm-aff-verify-form"><?=csrf_input()?><input type="hidden" name="action" value="verification_submit">
                    <label>Nomor KTP<input name="ktp_number" inputmode="numeric" maxlength="16" pattern="[0-9]{16}" value="<?=e((string)($verification['ktp_number']??''))?>" required></label>
                    <label>Nomor NPWP<input name="npwp_number" inputmode="numeric" maxlength="16" pattern="[0-9]{15,16}" value="<?=e((string)($verification['npwp_number']??''))?>" required></label>
                    <label>Nomor WhatsApp untuk verifikasi<input name="verification_phone" inputmode="tel" value="<?=e((string)$affiliate['phone'])?>" required></label>
                    <label>Unggah KTP (JPG/PNG/PDF, maks. 5 MB)<input type="file" name="ktp_file" accept="image/jpeg,image/png,application/pdf" <?=empty($verification['ktp_file_path'])?'required':''?>></label>
                    <label>Unggah NPWP (JPG/PNG/PDF, maks. 5 MB)<input type="file" name="npwp_file" accept="image/jpeg,image/png,application/pdf" <?=empty($verification['npwp_file_path'])?'required':''?>></label>
                    <div class="spm-aff-verify-status"><span>Dokumen: <b><?=e(strtoupper((string)($verification['document_status']??'incomplete')))?></b></span><span>WhatsApp: <b><?=e(strtoupper((string)($verification['whatsapp_status']??'pending')))?></b></span></div>
                    <button type="submit">Kirim / Perbarui Verifikasi</button>
                </form>
            </section>
            <section class="spm-aff-card spm-aff-social-card">
                <div class="spm-aff-section-head"><div><span class="spm-aff-kicker">KANAL PROMOSI</span><h3>Akun media sosial Anda</h3></div><span class="spm-aff-social-count"><?=count($socialRows)?> akun</span></div>
                <?php if (!$socialAccountsReady): ?><p class="spm-aff-note">Aktifkan pengelolaan akun sosial dengan menjalankan <code>database/phase23_affiliate_social_accounts.sql</code>.</p><?php else: ?>
                    <?php if ($socialRows): ?><div class="spm-aff-social-list"><?php foreach ($socialRows as $social): ?><div class="spm-aff-social-item"><div><strong><?=e(spm_affiliate_platform_label((string)$social['platform']))?></strong><?php if (!empty($social['account_label'])): ?><small><?=e((string)$social['account_label'])?></small><?php endif; ?><a href="<?=e((string)$social['profile_url'])?>" target="_blank" rel="noopener noreferrer"><?=e((string)$social['profile_url'])?></a></div><form method="post" onsubmit="return confirm('Hapus akun media sosial ini?');"><?=csrf_input()?><input type="hidden" name="action" value="social_delete"><input type="hidden" name="social_account_id" value="<?=(int)$social['id']?>"><button type="submit" class="spm-aff-social-remove" aria-label="Hapus akun sosial"><i class="fa-solid fa-trash"></i></button></form></div><?php endforeach; ?></div><?php else: ?><p class="spm-aff-social-empty">Belum ada akun yang ditambahkan. Tambahkan akun yang biasa Anda gunakan untuk promosi.</p><?php endif; ?>
                    <form method="post" class="spm-aff-social-form"><?=csrf_input()?><input type="hidden" name="action" value="social_add"><label>Platform<select name="social_platform" required><option value="tiktok">TikTok</option><option value="instagram">Instagram</option><option value="youtube">YouTube</option><option value="facebook">Facebook</option><option value="x">X</option><option value="threads">Threads</option><option value="linkedin">LinkedIn</option><option value="telegram">Telegram</option><option value="twitch">Twitch</option><option value="website">Website / Blog</option><option value="other">Lainnya</option></select></label><label>Nama akun (opsional)<input name="account_label" maxlength="100" placeholder="Contoh: @starpartsreview"></label><label>Link profil<input type="url" name="social_profile_url" maxlength="500" required placeholder="https://..."></label><button type="submit"><i class="fa-solid fa-plus"></i> Tambah akun</button></form>
                <?php endif; ?>
            </section>
        <?php else: ?>
            <div class="spm-aff-guest-head"><span class="spm-aff-kicker">STARPARTS CREATOR & AFFILIATE</span><h1>Area Affiliate Starparts</h1><p>Masuk untuk memantau performa, atau daftar untuk mulai membagikan rekomendasi produk Starparts.</p></div>
            <div class="spm-aff-auth-grid"><section class="spm-aff-card"><span class="spm-aff-kicker">SUDAH TERDAFTAR?</span><h2>Masuk Affiliate</h2><form method="post" class="spm-aff-form"><?=csrf_input()?><input type="hidden" name="action" value="login"><label>Email atau nomor WhatsApp<input name="identity" required autocomplete="username"></label><label>Password<input type="password" name="password" required autocomplete="current-password"></label><button type="submit">Masuk Dashboard <i class="fa-solid fa-arrow-right"></i></button></form></section><section class="spm-aff-card"><span class="spm-aff-kicker">PENDAFTARAN</span><h2>Daftar sebagai Affiliate</h2><form method="post" class="spm-aff-form spm-aff-register-form"><?=csrf_input()?><input type="hidden" name="action" value="register"><label>Nama lengkap<input name="full_name" required maxlength="150" autocomplete="name"></label><label>Email<input type="email" name="email" required maxlength="190" autocomplete="email"></label><label>Nomor WhatsApp<input name="phone" required inputmode="tel" placeholder="08xxxxxxxxxx" autocomplete="tel"></label><label>Password (minimal 10 karakter)<input type="password" name="password" required minlength="10" autocomplete="new-password"></label><button type="submit">Kirim Pendaftaran <i class="fa-solid fa-arrow-right"></i></button></form><p class="spm-aff-note">Akun media sosial dapat ditambahkan dan dikelola setelah Anda masuk ke dashboard.</p></section></div>
        <?php endif; ?>
    </div></section>
</main>
<style>
.spm-affiliate-shell{--aff-red:#c82027;--aff-ink:#172033;--aff-muted:#687386;--aff-line:#e5eaf1;color:var(--aff-ink)}
.spm-affiliate-section{padding:0!important;min-height:calc(100vh - 115px)}
.spm-affiliate-container{max-width:1180px;padding-top:18px;padding-bottom:28px}
.spm-aff-kicker{display:inline-flex;align-items:center;gap:7px;color:#d63b41;font-size:9px;font-weight:900;letter-spacing:.12em}
.spm-aff-alert{padding:10px 13px;border-radius:9px;margin:0 0 12px;font-size:12px}
.spm-aff-alert.error{background:#fff0ef;color:#98282e}.spm-aff-alert.success{background:#eaf8ef;color:#17643b}
.spm-aff-card{background:#fff;border:1px solid var(--aff-line);border-radius:14px;padding:16px;box-shadow:0 6px 22px rgba(18,34,58,.04);min-width:0}
.spm-aff-card h2{margin:5px 0 13px;font-size:21px}.spm-aff-card h3{margin:3px 0 0;font-size:14px}
.spm-aff-guest-head{margin:0 0 14px}.spm-aff-guest-head h1{font-size:25px;line-height:1.15;margin:5px 0 4px;font-weight:900;letter-spacing:-.03em}.spm-aff-guest-head p{font-size:12px;color:var(--aff-muted);margin:0}
.spm-aff-intro-grid{display:none}.spm-aff-auth-grid{display:grid;grid-template-columns:minmax(0,.8fr) minmax(0,1.2fr);gap:14px;align-items:start}
.spm-aff-form{display:grid;gap:9px}.spm-aff-form label,.spm-aff-product-link label,.spm-aff-payout-form label,.spm-aff-social-form label{display:grid;gap:5px;font-size:11px;font-weight:800;color:#344054}
.spm-aff-form input,.spm-aff-form select,.spm-aff-product-link select,.spm-aff-payout-form input,.spm-aff-payout-form select,.spm-aff-social-form input,.spm-aff-social-form select{width:100%;min-height:39px;border:1px solid #d4dce7;border-radius:8px;padding:8px 10px;color:#172033;background:#fff;font:inherit;font-size:12px;font-weight:500;min-width:0}
.spm-aff-form button,.spm-aff-payout-form button,.spm-aff-social-form button{border:0;border-radius:9px;min-height:40px;padding:0 14px;background:var(--aff-red);color:#fff;font-size:12px;font-weight:850;cursor:pointer}.spm-aff-form button:hover,.spm-aff-payout-form button:hover,.spm-aff-social-form button:hover{background:#a91b22}
.spm-aff-register-form{grid-template-columns:repeat(2,minmax(0,1fr));gap:8px 10px}.spm-aff-register-form button{grid-column:1/-1}.spm-aff-note{color:#778194;font-size:10px;line-height:1.55;margin:8px 0 0}
.spm-aff-dashboard-head{display:flex;justify-content:space-between;align-items:center;gap:12px;margin-bottom:13px}.spm-aff-dashboard-head h2{margin:3px 0;font-size:23px;line-height:1.15}.spm-aff-dashboard-head p{margin:0;color:var(--aff-muted);font-size:11px}.spm-aff-head-actions{display:flex;align-items:center;gap:10px}.spm-aff-logout{font-size:11px;color:#596579;text-decoration:none;font-weight:800}
.spm-aff-status{display:inline-flex;align-items:center;white-space:nowrap;border-radius:30px;padding:4px 8px;background:#eef1f5;color:#536174;font-size:9px;font-weight:900}.spm-aff-status.approved,.spm-aff-status.paid{background:#e7f7ed;color:#17643c}.spm-aff-status.pending,.spm-aff-status.pending_review{background:#fff4dc;color:#8a5c0e}.spm-aff-status.rejected,.spm-aff-status.suspended{background:#fff0ef;color:#a32a31}
.spm-aff-stats-grid{display:grid;grid-template-columns:repeat(4,minmax(0,1fr));gap:9px;margin-bottom:11px}.spm-aff-stat{background:#fff;border:1px solid var(--aff-line);border-radius:11px;padding:11px 12px;min-width:0}.spm-aff-stat span{display:block;color:#657187;font-size:10px;font-weight:800}.spm-aff-stat strong{display:block;margin:6px 0 3px;font-size:clamp(17px,1.7vw,22px);font-weight:950;letter-spacing:-.04em;overflow-wrap:anywhere}.spm-aff-stat small{display:block;color:#8791a2;font-size:9px}.spm-aff-stat.accent{background:#fff8f8;border-color:#f1d4d5}.spm-aff-stat.accent strong{color:var(--aff-red)}
.spm-aff-dashboard-grid{display:grid;grid-template-columns:repeat(2,minmax(0,1fr));gap:10px;margin-bottom:10px}.spm-aff-section-head{display:flex;justify-content:space-between;align-items:center;gap:10px;margin-bottom:10px}.spm-aff-code{background:#fff0f0;color:var(--aff-red);border-radius:7px;padding:6px 8px;font-size:11px;font-weight:950;letter-spacing:.07em}.spm-aff-product-link{display:grid;grid-template-columns:1fr auto;gap:7px;align-items:end}.spm-aff-product-link label{grid-column:1/-1}.spm-aff-product-link button,.spm-aff-link-row button{min-height:39px;border:0;border-radius:8px;padding:0 11px;background:#263247;color:white;font-size:10px;font-weight:850;cursor:pointer}.spm-aff-link-row{display:flex;gap:7px;margin-top:8px}.spm-aff-link-row input{flex:1;min-width:0;height:39px;border:1px solid #d8dee8;border-radius:8px;padding:7px 9px;background:#f7f9fc;color:#3b4658;font-size:10px}.spm-aff-share-actions{display:flex;gap:6px;flex-wrap:wrap;margin-top:8px}.spm-aff-share-actions a,.spm-aff-share-actions button{display:inline-flex;align-items:center;gap:6px;padding:7px 9px;border:1px solid var(--aff-line);border-radius:8px;color:#3b4658;background:#fff;text-decoration:none;font-size:9px;font-weight:850;cursor:pointer}.spm-aff-share-actions a:first-child{color:#19784a}.spm-aff-share-card textarea{width:100%;height:38px;margin-top:8px;resize:vertical;border:1px solid #e3e8ef;border-radius:8px;padding:7px;background:#fafbfd;color:#667085;font:inherit;font-size:10px;line-height:1.4}
.spm-aff-earn-row{display:flex;justify-content:space-between;gap:10px;padding:8px 0;border-bottom:1px solid #f0f2f6;font-size:11px;color:#667085}.spm-aff-earn-row strong{color:#172033}.spm-aff-earn-row.total{border:0;font-weight:900}.spm-aff-earn-row.total strong{color:var(--aff-red);font-size:14px}.spm-aff-payout-card{margin-bottom:10px}.spm-aff-minimum{color:#778194;font-size:9px;font-weight:800}.spm-aff-verify-form{display:grid;grid-template-columns:repeat(2,minmax(0,1fr));gap:9px}.spm-aff-verify-form label{display:grid;gap:5px;font-size:11px;font-weight:800;color:#344054}.spm-aff-verify-form input{width:100%;min-height:38px;border:1px solid #d4dce7;border-radius:8px;padding:8px 10px;font:inherit;font-size:12px}.spm-aff-verify-form button{grid-column:1/-1;border:0;border-radius:9px;min-height:40px;background:var(--aff-red);color:#fff;font-size:12px;font-weight:850}.spm-aff-verify-status{grid-column:1/-1;display:flex;gap:14px;font-size:10px;color:#657187}.spm-aff-payout-form{display:grid;grid-template-columns:repeat(4,minmax(0,1fr)) auto;gap:8px;align-items:end}.spm-aff-payout-form button{white-space:nowrap}.spm-aff-table-wrap{overflow:auto}.spm-aff-table{width:100%;border-collapse:collapse;min-width:440px}.spm-aff-table th,.spm-aff-table td{padding:8px 7px;border-bottom:1px solid #edf0f4;text-align:left;font-size:10px;vertical-align:middle}.spm-aff-table th{font-size:9px;color:#8791a2;text-transform:uppercase;letter-spacing:.05em}.spm-aff-table td small{display:block;color:#8791a2;font-size:9px;margin-top:2px}
.spm-aff-pending{background:#fffbf2;border-color:#f2e3bd;margin-bottom:10px}.spm-aff-pending h3{color:#82570e}.spm-aff-pending p{color:#725f3d;font-size:12px;line-height:1.6;margin-bottom:0}
.spm-aff-social-card{margin:0 0 10px}.spm-aff-social-count{padding:4px 8px;border-radius:20px;background:#f3f5f8;color:#586579;font-size:9px;font-weight:850}.spm-aff-social-list{display:grid;grid-template-columns:repeat(2,minmax(0,1fr));gap:7px;margin-bottom:9px}.spm-aff-social-item{display:flex;align-items:center;justify-content:space-between;gap:8px;padding:8px 9px;border:1px solid #edf0f4;border-radius:9px;min-width:0}.spm-aff-social-item>div{display:grid;gap:2px;min-width:0}.spm-aff-social-item strong{font-size:10px}.spm-aff-social-item small{font-size:9px;color:#798396}.spm-aff-social-item a{font-size:9px;color:#52627a;overflow:hidden;text-overflow:ellipsis;white-space:nowrap;max-width:100%}.spm-aff-social-item form{flex:0 0 auto}.spm-aff-social-remove{width:28px;height:28px;border:0;border-radius:7px;background:#fff0ef;color:#ae3035;cursor:pointer}.spm-aff-social-empty{margin:0 0 8px;font-size:10px;color:#7a8495}.spm-aff-social-form{display:grid;grid-template-columns:145px minmax(150px,.7fr) minmax(220px,1.4fr) auto;gap:8px;align-items:end}.spm-aff-social-form button{white-space:nowrap}.spm-aff-history{margin:0 0 8px;border:1px solid var(--aff-line);border-radius:11px;background:#fff;overflow:hidden}.spm-aff-history>summary{list-style:none;cursor:pointer;padding:11px 13px;display:flex;align-items:center;justify-content:space-between;font-size:11px;font-weight:850}.spm-aff-history>summary::-webkit-details-marker{display:none}.spm-aff-history>summary:after{content:'+';font-size:17px;color:var(--aff-red)}.spm-aff-history[open]>summary:after{content:'−'}.spm-aff-history>summary span{margin-left:auto;margin-right:10px;color:#8892a2;font-size:9px;font-weight:600}.spm-aff-history .spm-aff-dashboard-grid{padding:0 10px 10px;margin:0}.spm-aff-history .spm-aff-card{box-shadow:none;padding:12px}.spm-aff-history .spm-aff-section-head{margin-bottom:7px}
@media(max-width:900px){.spm-aff-stats-grid{grid-template-columns:repeat(2,minmax(0,1fr))}.spm-aff-payout-form{grid-template-columns:repeat(2,minmax(0,1fr))}.spm-aff-payout-form button{grid-column:1/-1}}
@media(max-width:680px){.spm-affiliate-section{min-height:calc(100vh - 95px)}.spm-affiliate-container{padding:14px 12px 22px}.spm-aff-guest-head h1{font-size:22px}.spm-aff-auth-grid,.spm-aff-dashboard-grid{grid-template-columns:1fr;gap:9px}.spm-aff-card{padding:13px;border-radius:12px}.spm-aff-card h2{font-size:19px}.spm-aff-dashboard-head{align-items:flex-start;margin-bottom:10px}.spm-aff-dashboard-head h2{font-size:20px}.spm-aff-dashboard-head p{font-size:10px}.spm-aff-register-form{grid-template-columns:1fr 1fr}.spm-aff-stats-grid{gap:7px}.spm-aff-stat{padding:9px}.spm-aff-stat span{font-size:9px}.spm-aff-stat strong{font-size:17px}.spm-aff-stat small{font-size:8px}.spm-aff-payout-form{grid-template-columns:1fr 1fr}.spm-aff-social-list{grid-template-columns:1fr}.spm-aff-social-form{grid-template-columns:1fr 1fr}.spm-aff-social-form label:nth-child(4){grid-column:1/-1}.spm-aff-social-form button{grid-column:1/-1}.spm-aff-link-row{align-items:stretch}.spm-aff-link-row input{font-size:9px}.spm-aff-link-row button{white-space:nowrap}.spm-aff-history .spm-aff-dashboard-grid{grid-template-columns:1fr}}
@media(max-width:390px){.spm-aff-register-form{grid-template-columns:1fr}.spm-aff-register-form button{grid-column:1}.spm-aff-payout-form{grid-template-columns:1fr}.spm-aff-verify-form{grid-template-columns:1fr}.spm-aff-verify-form button,.spm-aff-verify-status{grid-column:1}.spm-aff-social-form{grid-template-columns:1fr}.spm-aff-social-form label:nth-child(4),.spm-aff-social-form button{grid-column:1}.spm-aff-dashboard-head{flex-wrap:wrap}.spm-aff-head-actions{width:100%;justify-content:space-between}.spm-aff-share-actions a,.spm-aff-share-actions button{font-size:8px;padding:6px 7px}}
</style>
<script>
(function(){
 function copyText(value){if(navigator.clipboard&&navigator.clipboard.writeText){navigator.clipboard.writeText(value).then(function(){alert('Berhasil disalin.');}).catch(function(){fallback(value);});}else{fallback(value);}}
 function fallback(value){var t=document.createElement('textarea');t.value=value;document.body.appendChild(t);t.select();try{document.execCommand('copy');alert('Berhasil disalin.');}catch(e){alert('Silakan salin teks secara manual.');}t.remove();}
 document.querySelectorAll('[data-copy-affiliate]').forEach(function(button){button.addEventListener('click',function(){var input=document.getElementById(button.getAttribute('data-copy-affiliate'));if(input)copyText(input.value);});});
 var captionButton=document.querySelector('[data-copy-caption]');if(captionButton){captionButton.addEventListener('click',function(){var box=document.getElementById('spmAffiliateCaption');if(box)copyText(box.value);});}
 var shareButton=document.querySelector('[data-native-share]');if(shareButton){shareButton.addEventListener('click',function(){var link=document.getElementById('spmAffiliateLink');var caption=document.getElementById('spmAffiliateCaption');var textValue=caption?caption.value:'';var urlValue=link?link.value:'';if(navigator.share){navigator.share({title:'Starparts Motor',text:textValue,url:urlValue}).catch(function(){});}else{copyText(textValue+' '+urlValue);}});}
 var productSelect=document.getElementById('spmAffProduct');if(productSelect){productSelect.addEventListener('change',function(){if(this.value==='__finder'||this.value==='__catalog'||this.value===''){return;} });}
})();
</script>
<?php require __DIR__ . '/includes/footer.php'; ?>
