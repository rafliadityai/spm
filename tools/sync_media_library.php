<?php
declare(strict_types=1);

require_once dirname(__DIR__) . '/config.php';

$root = dirname(__DIR__);
$inserted = 0;
$skipped = 0;

$check = $pdo->prepare('SELECT id FROM media WHERE file_path=? LIMIT 1');
$insert = $pdo->prepare(
    'INSERT INTO media (title,file_name,file_path,file_type,mime_type,file_size,image_width,image_height,uploaded_by,created_at) ' .
    'VALUES (?, ?, ?, ?, ?, ?, ?, ?, NULL, NOW())'
);

$files = [];
foreach ([ 'uploads', 'produk' ] as $mediaDirectory) {
    $directory = $root . DIRECTORY_SEPARATOR . $mediaDirectory;
    if (!is_dir($directory)) continue;
    $iterator = new RecursiveIteratorIterator(
        new RecursiveDirectoryIterator($directory, FilesystemIterator::SKIP_DOTS)
    );
    foreach ($iterator as $file) {
        if ($file->isFile()) $files[] = $file;
    }
}

foreach ($files as $file) {
    $absolute = str_replace('\\', '/', $file->getPathname());
    $relative = str_replace(str_replace('\\', '/', $root) . '/', '', $absolute);
    $check->execute([$relative]);
    if ($check->fetchColumn() !== false) {
        $skipped++;
        continue;
    }

    $extension = strtolower($file->getExtension());
    $isImage = in_array($extension, ['jpg', 'jpeg', 'png', 'gif', 'webp', 'avif'], true);
    $mime = $isImage ? (mime_content_type($file->getPathname()) ?: 'application/octet-stream') : (mime_content_type($file->getPathname()) ?: 'application/octet-stream');
    $width = null;
    $height = null;
    if ($isImage) {
        $size = @getimagesize($file->getPathname());
        if (is_array($size)) {
            $width = (int)$size[0];
            $height = (int)$size[1];
        }
    }
    $title = pathinfo($file->getFilename(), PATHINFO_FILENAME);
    $insert->execute([
        $title,
        $file->getFilename(),
        $relative,
        $isImage ? 'image' : 'file',
        $mime,
        (int)$file->getSize(),
        $width,
        $height,
    ]);
    $inserted++;
}

echo json_encode(['inserted' => $inserted, 'already_in_library' => $skipped], JSON_PRETTY_PRINT), PHP_EOL;
