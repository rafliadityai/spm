<?php
declare(strict_types=1);

$root = dirname(__DIR__);
$source = 'https://starpartsmotor.com';
$reportPath = __DIR__ . '/media_sync_report.json';

function spmFetch(string $url): ?string
{
    $context = stream_context_create([
        'http' => [
            'method' => 'GET',
            'timeout' => 30,
            'header' => "User-Agent: SPM-Media-Sync/1.0\r\nAccept: text/html,application/xhtml+xml,application/xml;q=0.9,*/*;q=0.8\r\n",
            'ignore_errors' => true,
        ],
        'ssl' => ['verify_peer' => true, 'verify_peer_name' => true],
    ]);
    $value = @file_get_contents($url, false, $context);
    return is_string($value) ? $value : null;
}

function spmMediaUrl(string $rawUrl): ?string
{
    $rawUrl = trim(html_entity_decode($rawUrl, ENT_QUOTES | ENT_HTML5, 'UTF-8'));
    if ($rawUrl === '') return null;
    $absolute = parse_url($rawUrl, PHP_URL_SCHEME) ? $rawUrl : rtrim('https://starpartsmotor.com', '/') . '/' . ltrim($rawUrl, '/');
    $parts = parse_url($absolute);
    $host = strtolower((string)($parts['host'] ?? ''));
    if (!in_array($host, ['starpartsmotor.com', 'www.starpartsmotor.com'], true)) return null;
    $path = rawurldecode((string)($parts['path'] ?? ''));
    if (!str_starts_with($path, '/uploads/') && !str_starts_with($path, '/produk/')) return null;
    $path = '/' . ltrim($path, '/');
    $segments = [];
    foreach (explode('/', $path) as $segment) {
        if ($segment === '' || $segment === '.') continue;
        if ($segment === '..') {
            array_pop($segments);
            continue;
        }
        $segments[] = $segment;
    }
    $normalizedPath = '/' . implode('/', $segments);
    if (!str_starts_with($normalizedPath, '/uploads/') && !str_starts_with($normalizedPath, '/produk/')) return null;
    return 'https://starpartsmotor.com/' . implode('/', array_map('rawurlencode', $segments));
}

$sitemap = spmFetch($source . '/sitemap.xml');
if ($sitemap === null) {
    fwrite(STDERR, "Unable to fetch sitemap\n");
    exit(1);
}
$xml = @simplexml_load_string($sitemap);
$pageUrls = [];
$mediaUrls = [];
if ($xml !== false) {
    foreach ($xml->url as $url) {
        $loc = trim((string)$url->loc);
        $host = strtolower((string)(parse_url($loc, PHP_URL_HOST) ?? ''));
        if (!in_array($host, ['starpartsmotor.com', 'www.starpartsmotor.com'], true)) continue;
        $path = (string)(parse_url($loc, PHP_URL_PATH) ?? '');
        if (str_starts_with(rawurldecode($path), '/uploads/') || str_starts_with(rawurldecode($path), '/produk/')) {
            $mediaUrls[$loc] = true;
        } else {
            $pageUrls[] = $loc;
        }
        foreach ($url->children('http://www.google.com/schemas/sitemap-image/1.1') as $image) {
            $imageLoc = trim((string)$image->loc);
            if ($imageLoc !== '') $mediaUrls[$imageLoc] = true;
        }
    }
}
foreach ([
    $source . '/',
    $source . '/about.php',
    $source . '/products.php',
    $source . '/news.php',
    $source . '/career.php',
    $source . '/contact.php',
] as $priorityPage) {
    array_unshift($pageUrls, $priorityPage);
}
$pageUrls = array_values(array_unique($pageUrls));

foreach (array_slice($pageUrls, 0, 300) as $pageUrl) {
    $html = spmFetch($pageUrl);
    if ($html === null) continue;
    if (preg_match_all('#<img\b[^>]*>#i', $html, $matches)) {
        foreach ($matches[0] as $tag) {
            if (preg_match_all('#\bsrc\s*=\s*["\']([^"\']+)#i', $tag, $srcAttrs)) {
                foreach ($srcAttrs[1] as $attribute) {
                    $normalized = spmMediaUrl(trim($attribute));
                    if ($normalized !== null) $mediaUrls[$normalized] = true;
                }
            }
            if (preg_match_all('#\bsrcset\s*=\s*["\']([^"\']+)#i', $tag, $srcsetAttrs)) {
                foreach ($srcsetAttrs[1] as $attribute) {
                    foreach (explode(',', $attribute) as $candidate) {
                        $candidateUrl = preg_replace('/\s+\d*(?:\.\d+)?[wx]\s*$/i', '', trim($candidate)) ?? '';
                        $normalized = spmMediaUrl(trim($candidateUrl));
                        if ($normalized !== null) $mediaUrls[$normalized] = true;
                    }
                }
            }
        }
    }
}

$downloaded = 0;
$updated = 0;
$unchanged = 0;
$failed = [];
$syncedPaths = [];
foreach (array_keys($mediaUrls) as $mediaUrl) {
    $normalized = spmMediaUrl($mediaUrl);
    if ($normalized === null) continue;
    $path = rawurldecode((string)(parse_url($normalized, PHP_URL_PATH) ?? ''));
    $relative = ltrim($path, '/');
    $target = $root . DIRECTORY_SEPARATOR . str_replace('/', DIRECTORY_SEPARATOR, $relative);
    $remote = spmFetch($normalized);
    if ($remote === null || $remote === '') {
        $failed[] = ['url' => $normalized, 'error' => 'empty or unreachable'];
        continue;
    }
    if (!is_dir(dirname($target))) mkdir(dirname($target), 0775, true);
    if (is_file($target)) {
        if (hash('sha256', file_get_contents($target)) === hash('sha256', $remote)) {
            $unchanged++;
        } else {
            file_put_contents($target, $remote);
            $updated++;
        }
    } else {
        file_put_contents($target, $remote);
        $downloaded++;
    }
    $syncedPaths[] = str_replace('\\', '/', $relative);
}

$report = [
    'source' => $source,
    'media_candidates' => count($mediaUrls),
    'downloaded' => $downloaded,
    'updated' => $updated,
    'unchanged' => $unchanged,
    'failed' => $failed,
    'synced_paths' => array_values(array_unique($syncedPaths)),
];
file_put_contents($reportPath, json_encode($report, JSON_PRETTY_PRINT | JSON_UNESCAPED_SLASHES | JSON_UNESCAPED_UNICODE));
echo json_encode($report, JSON_PRETTY_PRINT | JSON_UNESCAPED_SLASHES | JSON_UNESCAPED_UNICODE), PHP_EOL;
