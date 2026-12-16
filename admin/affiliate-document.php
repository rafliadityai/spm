<?php
declare(strict_types=1);
require_once dirname(__DIR__).'/config.php';
require_once dirname(__DIR__).'/includes/functions.php';
require_once dirname(__DIR__).'/includes/marketplace.php';
require_admin_role(['superadmin','admin','seller']);
$affiliateId=(int)($_GET['affiliate_id']??0); $type=strtolower((string)($_GET['type']??''));
if($affiliateId<=0 || !in_array($type,['ktp','npwp'],true) || !spm_marketplace_table_ready('spm_affiliate_verifications')) { http_response_code(404); exit('Dokumen tidak ditemukan.'); }
global $pdo;
$st=$pdo->prepare("SELECT `{$type}_file_path` file_path FROM spm_affiliate_verifications WHERE affiliate_id=? LIMIT 1"); $st->execute([$affiliateId]); $relative=(string)($st->fetchColumn()?:'');
$base=realpath(dirname(__DIR__).'/storage/affiliate-verification'); $target=$relative!==''?realpath(dirname(__DIR__).'/'.$relative):false;
if(!$base || !$target || !str_starts_with($target,$base.DIRECTORY_SEPARATOR) || !is_file($target)) { http_response_code(404); exit('Dokumen tidak ditemukan.'); }
$mime=(new finfo(FILEINFO_MIME_TYPE))->file($target); if(!in_array($mime,['image/jpeg','image/png','application/pdf'],true)){http_response_code(415);exit('Format dokumen tidak didukung.');}
header('Content-Type: '.$mime); header('Content-Length: '.(string)filesize($target)); header('Content-Disposition: inline; filename="affiliate-'.$affiliateId.'-'.$type.'"'); header('X-Content-Type-Options: nosniff'); header('Cache-Control: private, no-store'); readfile($target); exit;
