<?php
declare(strict_types=1);

/**
 * Starparts affiliate helpers.
 * Referral attribution is first-party and cookie-based (last approved click wins).
 * Sales commission is only credited after an order is verified by an administrator
 * or by a future signed callback from the central checkout service.
 */

if (!defined('SPM_AFFILIATE_COOKIE')) {
    define('SPM_AFFILIATE_COOKIE', 'SPM_AFF_REF');
}
if (!defined('SPM_AFFILIATE_COOKIE_DAYS')) {
    define('SPM_AFFILIATE_COOKIE_DAYS', 30);
}
if (!defined('SPM_AFFILIATE_MIN_PAYOUT')) {
    define('SPM_AFFILIATE_MIN_PAYOUT', 100000.00);
}

function spm_affiliate_tables_ready(): bool
{
    static $ready = null;
    if ($ready !== null) return $ready;
    global $pdo;
    try {
        foreach (['spm_affiliates', 'spm_affiliate_clicks', 'spm_affiliate_orders', 'spm_affiliate_payouts'] as $table) {
            $st = $pdo->query('SELECT 1 FROM `' . $table . '` LIMIT 1');
            $st->fetchColumn();
        }
        $ready = true;
    } catch (Throwable $e) {
        $ready = false;
    }
    return $ready;
}

function spm_affiliate_social_accounts_ready(): bool
{
    static $ready = null;
    if ($ready !== null) return $ready;
    global $pdo;
    try {
        $st = $pdo->query('SELECT 1 FROM `spm_affiliate_social_accounts` LIMIT 1');
        $st->fetchColumn();
        $ready = true;
    } catch (Throwable $e) {
        $ready = false;
    }
    return $ready;
}

function spm_affiliate_code_normalize(string $code): string
{
    return strtoupper(trim($code));
}

function spm_affiliate_code_make(string $name): string
{
    $base = strtoupper((string)preg_replace('/[^A-Z0-9]/', '', $name));
    $base = substr($base !== '' ? $base : 'STAR', 0, 6);
    return $base . strtoupper(bin2hex(random_bytes(2)));
}

function spm_affiliate_current(): ?array
{
    if (empty($_SESSION['spm_affiliate_id']) || !spm_affiliate_tables_ready()) return null;
    global $pdo;
    $st = $pdo->prepare('SELECT id, affiliate_code, full_name, email, phone, social_platform, social_profile_url, status, commission_rate, payout_method, payout_account_name, payout_account_number, payout_bank, created_at FROM spm_affiliates WHERE id=? LIMIT 1');
    $st->execute([(int)$_SESSION['spm_affiliate_id']]);
    $row = $st->fetch(PDO::FETCH_ASSOC);
    if (!$row) {
        unset($_SESSION['spm_affiliate_id']);
        return null;
    }
    return $row;
}

function spm_affiliate_capture_referral(): void
{
    if (PHP_SAPI === 'cli' || !spm_affiliate_tables_ready()) return;
    global $pdo;

    $requestCode = spm_affiliate_code_normalize((string)($_GET['ref'] ?? ''));
    $fromQuery = $requestCode !== '';
    if (!$fromQuery) {
        if (!empty($_SESSION['spm_affiliate_referral']['affiliate_id'])) return;
        $requestCode = spm_affiliate_code_normalize((string)($_COOKIE[SPM_AFFILIATE_COOKIE] ?? ''));
    }
    if ($requestCode === '' || !preg_match('/^[A-Z0-9]{5,20}$/', $requestCode)) return;

    try {
        $st = $pdo->prepare("SELECT id, affiliate_code FROM spm_affiliates WHERE affiliate_code=? AND status='approved' LIMIT 1");
        $st->execute([$requestCode]);
        $affiliate = $st->fetch(PDO::FETCH_ASSOC);
        if (!$affiliate) return;
        $affiliateId = (int)$affiliate['id'];
        if (!empty($_SESSION['spm_affiliate_id']) && (int)$_SESSION['spm_affiliate_id'] === $affiliateId) return;

        $clickId = null;
        {
            // A cookie-based return visit keeps the 30-day attribution usable after a PHP session expires.
            $visitorHash = hash('sha256', session_id());
            $existing = $pdo->prepare('SELECT id FROM spm_affiliate_clicks WHERE affiliate_id=? AND visitor_hash=? AND created_at >= DATE_SUB(NOW(), INTERVAL 12 HOUR) ORDER BY id DESC LIMIT 1');
            $existing->execute([$affiliateId, $visitorHash]);
            $clickId = $existing->fetchColumn();
            if (!$clickId) {
                $requestPath = (string)(parse_url((string)($_SERVER['REQUEST_URI'] ?? '/'), PHP_URL_PATH) ?: '/');
                $referrer = trim((string)($_SERVER['HTTP_REFERER'] ?? ''));
                $refHost = $referrer !== '' ? (string)(parse_url($referrer, PHP_URL_HOST) ?: '') : '';
                $utmSource = substr(trim((string)($_GET['utm_source'] ?? '')), 0, 100);
                $utmMedium = substr(trim((string)($_GET['utm_medium'] ?? '')), 0, 100);
                $utmCampaign = substr(trim((string)($_GET['utm_campaign'] ?? '')), 0, 150);
                $ins = $pdo->prepare('INSERT INTO spm_affiliate_clicks (affiliate_id, referral_code, landing_path, referrer_host, utm_source, utm_medium, utm_campaign, visitor_hash, created_at) VALUES (?,?,?,?,?,?,?,?,NOW())');
                $ins->execute([$affiliateId, (string)$affiliate['affiliate_code'], substr($requestPath, 0, 500), substr($refHost, 0, 190), $utmSource, $utmMedium, $utmCampaign, $visitorHash]);
                $clickId = (int)$pdo->lastInsertId();
            } else {
                $clickId = (int)$clickId;
            }
        }

        $_SESSION['spm_affiliate_referral'] = [
            'affiliate_id' => $affiliateId,
            'code' => (string)$affiliate['affiliate_code'],
            'click_id' => $clickId ? (int)$clickId : null,
            'captured_at' => time(),
        ];
        $cookieDays = SPM_AFFILIATE_COOKIE_DAYS;
        $cookiePath = (string)(parse_url(BASE_URL, PHP_URL_PATH) ?: '/');
        if ($cookiePath === '') $cookiePath = '/';
        $cookieOptions = [
            'expires' => time() + ($cookieDays * 86400),
            'path' => $cookiePath,
            'secure' => str_starts_with(strtolower(BASE_URL), 'https://'),
            'httponly' => true,
            'samesite' => 'Lax',
        ];
        setcookie(SPM_AFFILIATE_COOKIE, (string)$affiliate['affiliate_code'], $cookieOptions);
    } catch (Throwable $e) {
        error_log('Starparts affiliate referral capture: ' . $e->getMessage());
    }
}

function spm_affiliate_referral_context(): ?array
{
    $context = $_SESSION['spm_affiliate_referral'] ?? null;
    if (!is_array($context) || (int)($context['affiliate_id'] ?? 0) <= 0) return null;
    return [
        'affiliate_id' => (int)$context['affiliate_id'],
        'code' => spm_affiliate_code_normalize((string)($context['code'] ?? '')),
        'click_id' => (int)($context['click_id'] ?? 0) ?: null,
    ];
}

function spm_affiliate_mark_checkout_started(): void
{
    $context = spm_affiliate_referral_context();
    if (!$context || empty($context['click_id']) || !spm_affiliate_tables_ready()) return;
    global $pdo;
    try {
        $st = $pdo->prepare('UPDATE spm_affiliate_clicks SET checkout_started_at=COALESCE(checkout_started_at,NOW()) WHERE id=? AND affiliate_id=?');
        $st->execute([(int)$context['click_id'], (int)$context['affiliate_id']]);
    } catch (Throwable $e) {
        error_log('Starparts affiliate checkout marker: ' . $e->getMessage());
    }
}

function spm_affiliate_build_link(string $code, string $path = ''): string
{
    $code = spm_affiliate_code_normalize($code);
    $path = ltrim(trim($path), '/');
    $base = rtrim(BASE_URL, '/') . '/';
    $url = $base . ($path !== '' ? $path : '');
    $separator = str_contains($url, '?') ? '&' : '?';
    return $url . $separator . http_build_query([
        'ref' => $code,
        'utm_source' => 'affiliate',
        'utm_medium' => 'referral',
        'utm_campaign' => $code,
    ]);
}

function spm_affiliate_dashboard_stats(int $affiliateId): array
{
    global $pdo;
    $stats = [
        'clicks' => 0, 'checkout_starts' => 0, 'pending_orders' => 0,
        'approved_orders' => 0, 'paid_orders' => 0, 'pending_commission' => 0.0,
        'approved_commission' => 0.0, 'paid_commission' => 0.0, 'available_commission' => 0.0,
    ];
    if ($affiliateId <= 0 || !spm_affiliate_tables_ready()) return $stats;
    $st = $pdo->prepare('SELECT COUNT(*) AS clicks, SUM(checkout_started_at IS NOT NULL) AS checkout_starts FROM spm_affiliate_clicks WHERE affiliate_id=?');
    $st->execute([$affiliateId]);
    $row = $st->fetch(PDO::FETCH_ASSOC) ?: [];
    $stats['clicks'] = (int)($row['clicks'] ?? 0);
    $stats['checkout_starts'] = (int)($row['checkout_starts'] ?? 0);
    $st = $pdo->prepare("SELECT status, COUNT(*) AS total_orders, COALESCE(SUM(commission_amount),0) AS total_commission, COALESCE(SUM(CASE WHEN payout_request_id IS NULL AND status='approved' THEN commission_amount ELSE 0 END),0) AS available_commission FROM spm_affiliate_orders WHERE affiliate_id=? GROUP BY status");
    $st->execute([$affiliateId]);
    foreach ($st->fetchAll(PDO::FETCH_ASSOC) ?: [] as $item) {
        $status = (string)$item['status'];
        if ($status === 'pending_review') {
            $stats['pending_orders'] += (int)$item['total_orders'];
            $stats['pending_commission'] += (float)$item['total_commission'];
        } elseif ($status === 'approved') {
            $stats['approved_orders'] += (int)$item['total_orders'];
            $stats['approved_commission'] += (float)$item['total_commission'];
            $stats['available_commission'] += (float)$item['available_commission'];
        } elseif ($status === 'paid') {
            $stats['paid_orders'] += (int)$item['total_orders'];
            $stats['paid_commission'] += (float)$item['total_commission'];
        }
    }
    return $stats;
}

function spm_affiliate_money(mixed $amount): string
{
    return 'Rp' . number_format((float)$amount, 0, ',', '.');
}

function spm_affiliate_platform_label(string $platform): string
{
    return match (strtolower($platform)) {
        'tiktok' => 'TikTok', 'instagram' => 'Instagram', 'youtube' => 'YouTube',
        'facebook' => 'Facebook', 'x' => 'X', 'threads' => 'Threads',
        'linkedin' => 'LinkedIn', 'telegram' => 'Telegram', 'twitch' => 'Twitch',
        'website' => 'Website / Blog', default => 'Lainnya',
    };
}
