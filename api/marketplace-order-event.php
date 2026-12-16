<?php
declare(strict_types=1);
require_once dirname(__DIR__).'/config.php';
require_once dirname(__DIR__).'/includes/functions.php';
require_once dirname(__DIR__).'/includes/ecommerce.php';
header('Content-Type: application/json; charset=utf-8');
if (($_SERVER['REQUEST_METHOD']??'GET')!=='POST') json_response(['success'=>false,'message'=>'Method tidak diizinkan.'],405);
$raw=file_get_contents('php://input')?:'';
if ($raw==='' || strlen($raw)>100000) json_response(['success'=>false,'message'=>'Payload tidak valid.'],413);
$data=json_decode($raw,true);
if (!is_array($data) || !is_array($data['order']??null)) json_response(['success'=>false,'message'=>'Payload order tidak valid.'],400);
try {
    $secret=(string)(spm_ecom_config()['central_integration_secret']??'');
    $ts=trim((string)($_SERVER['HTTP_X_SPM_TIMESTAMP']??'')); $nonce=trim((string)($_SERVER['HTTP_X_SPM_NONCE']??'')); $sig=strtolower(trim((string)($_SERVER['HTTP_X_SPM_SIGNATURE']??'')));
    if(strlen($secret)<40 || !ctype_digit($ts) || abs(time()-(int)$ts)>300 || !preg_match('/^[a-f0-9]{32,64}$/i',$nonce)) throw new RuntimeException('Autentikasi checkout pusat tidak valid.');
    $expected=hash_hmac('sha256',$ts."\n".$nonce."\n".hash('sha256',$raw),$secret);
    if($sig==='' || !hash_equals($expected,$sig)) throw new RuntimeException('Tanda tangan callback tidak cocok.');
    global $pdo;
    $pdo->prepare('DELETE FROM spm_marketplace_webhook_nonces WHERE created_at<DATE_SUB(NOW(),INTERVAL 1 DAY)')->execute();
    $ni=$pdo->prepare('INSERT IGNORE INTO spm_marketplace_webhook_nonces (nonce,created_at) VALUES (?,NOW())'); $ni->execute([$nonce]);
    if($ni->rowCount()!==1) throw new RuntimeException('Callback sudah pernah diterima.');
    $o=$data['order']; $orderNo=trim((string)($o['order_number']??''));
    if(!preg_match('/^SPM-[0-9]{8}-[A-F0-9]{6,12}$/i',$orderNo)) throw new RuntimeException('Nomor order tidak valid.');
    $affiliateId=(int)($o['affiliate_id']??0); $orderStatus=strtolower(trim((string)($o['order_status']??'awaiting_payment')));
    $paymentStatus=strtolower(trim((string)($o['payment_status']??'pending')));
    $pdo->beginTransaction();
    $st=$pdo->prepare("INSERT INTO spm_marketplace_orders (central_order_number,affiliate_id,affiliate_code,affiliate_click_id,customer_name,customer_email,customer_phone,order_status,payment_status,shipping_status,items_json,total_amount,commission_base,delivered_at,completion_due_at,completed_at,completion_source,return_closed_at,last_synced_at,created_at,updated_at) VALUES (?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,NOW(),NOW(),NOW()) ON DUPLICATE KEY UPDATE affiliate_id=VALUES(affiliate_id),affiliate_code=VALUES(affiliate_code),affiliate_click_id=VALUES(affiliate_click_id),customer_name=VALUES(customer_name),customer_email=VALUES(customer_email),customer_phone=VALUES(customer_phone),order_status=VALUES(order_status),payment_status=VALUES(payment_status),shipping_status=VALUES(shipping_status),items_json=VALUES(items_json),total_amount=VALUES(total_amount),commission_base=VALUES(commission_base),delivered_at=VALUES(delivered_at),completion_due_at=VALUES(completion_due_at),completed_at=VALUES(completed_at),completion_source=VALUES(completion_source),return_closed_at=VALUES(return_closed_at),last_synced_at=NOW(),updated_at=NOW()");
    $st->execute([$orderNo,$affiliateId?:null,trim((string)($o['affiliate_code']??''))?:null,(int)($o['affiliate_click_id']??0)?:null,mb_substr((string)($o['customer_name']??''),0,180),strtolower(mb_substr((string)($o['customer_email']??''),0,190)),mb_substr((string)($o['customer_phone']??''),0,40),$orderStatus,$paymentStatus,mb_substr((string)($o['shipping_status']??''),0,100),(string)($o['items_json']??'[]'),max(0,(float)($o['total_amount']??0)),max(0,(float)($o['commission_base']??0)),$o['delivered_at']??null,$o['completion_due_at']??null,$o['completed_at']??null,$o['completion_source']??null,$o['return_closed_at']??null]);
    if (is_array($o['return'] ?? null) && !empty($o['return']['reason'])) {
        $ret=$o['return'];
        $retStatus=strtolower((string)($ret['status']??'submitted'));
        if (in_array($retStatus,['submitted','reviewing','approved','rejected','closed'],true)) {
            $ri=$pdo->prepare("INSERT INTO spm_marketplace_returns (central_order_number,customer_email,customer_phone,reason,description,status,requested_at,resolved_at,admin_note) VALUES (?,?,?,?,?,?,COALESCE(?,NOW()),?,?) ON DUPLICATE KEY UPDATE reason=VALUES(reason),description=VALUES(description),status=VALUES(status),requested_at=VALUES(requested_at),resolved_at=VALUES(resolved_at),admin_note=VALUES(admin_note)");
            $ri->execute([$orderNo,strtolower((string)($o['customer_email']??'')),(string)($o['customer_phone']??''),mb_substr((string)$ret['reason'],0,120),(string)($ret['description']??''),$retStatus,$ret['requested_at']??null,$ret['resolved_at']??null,mb_substr((string)($ret['admin_note']??''),0,500)]);
        }
    }
    $commissionCreated=false;
    $returnStatus=strtolower(trim((string)($o['return']['status']??'')));
    $returnAllowsCommission=($returnStatus==='' || $returnStatus==='rejected');
    if($orderStatus==='completed' && $paymentStatus==='paid' && $affiliateId>0 && $returnAllowsCommission) {
        $aff=$pdo->prepare("SELECT id,affiliate_code,commission_rate FROM spm_affiliates WHERE id=? AND affiliate_code=? AND status='approved' FOR UPDATE");
        $aff->execute([$affiliateId,strtoupper(trim((string)($o['affiliate_code']??'')))]); $a=$aff->fetch(PDO::FETCH_ASSOC);
        if($a) {
            $base=max(0,(float)($o['commission_base']??0));
            $rate=max(0,min(50,(float)($o['affiliate_rate']??$a['commission_rate'])));
            if($base>0 && $rate>0) {
                $verified=$pdo->prepare("SELECT 1 FROM spm_affiliate_verifications WHERE affiliate_id=? AND document_status='verified' AND whatsapp_status='verified' LIMIT 1");
                $verified->execute([$affiliateId]); $fullyVerified=(bool)$verified->fetchColumn();
                $commission=round($base*$rate/100,2);
                // The unique order_ref index is installed when legacy data is clean. Keep
                // an explicit locked existence check too, so older duplicated datasets
                // cannot create a second commission while administrators clean them.
                $exists=$pdo->prepare('SELECT id FROM spm_affiliate_orders WHERE order_ref=? LIMIT 1 FOR UPDATE'); $exists->execute([$orderNo]);
                if(!$exists->fetchColumn()) {
                    $ins=$pdo->prepare("INSERT INTO spm_affiliate_orders (affiliate_id,order_ref,order_total,commission_rate,commission_amount,status,verification_note,created_at,updated_at) VALUES (?,?,?,?,?,?,?,NOW(),NOW())");
                    $ins->execute([$affiliateId,$orderNo,$base,$rate,$commission,$fullyVerified?'approved':'pending_review',$fullyVerified?'Komisi otomatis dicatat setelah pesanan selesai.':'Menunggu verifikasi KTP, NPWP, dan WhatsApp affiliate.']);
                    $commissionCreated=$ins->rowCount()===1;
                }
            }
        }
    }
    $pdo->commit();
    json_response(['success'=>true,'order_number'=>$orderNo,'order_status'=>$orderStatus,'commission_created'=>$commissionCreated]);
} catch(Throwable $e) {
    if(isset($pdo) && $pdo instanceof PDO && $pdo->inTransaction()) $pdo->rollBack();
    error_log('Starparts marketplace order callback rejected: '.$e->getMessage());
    json_response(['success'=>false,'message'=>'Callback order tidak dapat diproses.'],422);
}
