<?php
declare(strict_types=1);
require_once __DIR__ . '/config.php';
require_once __DIR__ . '/includes/functions.php';
require_once __DIR__ . '/includes/ecommerce.php';
require_once __DIR__ . '/includes/marketplace.php';

$sale = spm_marketplace_active_flash_sale();
$items = $sale ? spm_marketplace_flash_sale_products((int)$sale['id'], 24) : [];
$items = array_values(array_filter($items, static fn(array $item): bool => is_numeric($item['retail_price'] ?? null) && (float)$item['retail_price'] > 0));
$flashReviewSummaries = $items ? spm_marketplace_review_summary(array_map(static fn(array $item): int => (int)($item['product_id'] ?? 0), $items)) : [];
$pageTitle = $sale ? 'Flash Sale ' . (string)$sale['title'] . ' | Starparts Motor' : 'Flash Sale | Starparts Motor';
$pageDescription = 'Promo Flash Sale produk pilihan Starparts Motor selama periode aktif.';
$pageRobots = 'index,follow';
$bodyClass = 'spm-flash-sale-page';
$flashEnd = $sale ? (new DateTimeImmutable((string)$sale['ends_at'], new DateTimeZone('Asia/Jakarta')))->format(DATE_ATOM) : '';
require __DIR__ . '/includes/header.php';
require __DIR__ . '/includes/navbar.php';
spm_ecom_render_styles();
?>
<main id="main-content" class="spm-flash-sale-main"><section class="spm-flash-sale-page-section"><div class="container">
  <div class="spm-flash-page-breadcrumb"><a href="<?=e(site_url())?>">Beranda</a><span>/</span><span>Flash Sale</span></div>
  <?php if($sale && $items): ?>
    <div class="spm-flash-showcase-head"><div class="spm-flash-showcase-copy"><span class="spm-flash-kicker">PROMO TERBATAS</span><h1><em>FLASH SALE</em> <?=e(strtoupper((string)$sale['title']))?></h1><p><?=e((string)($sale['subtitle']??'Promo spesial untuk ban pilihan. Dapatkan harga terbaik sebelum waktu habis.'))?></p></div><div class="spm-flash-countdown" data-spm-flash-countdown data-end="<?=e($flashEnd)?>"><strong><i class="fa-regular fa-clock"></i> BERAKHIR DALAM</strong><div class="spm-flash-time"><span data-hours>--</span><b>:</b><span data-minutes>--</span><b>:</b><span data-seconds>--</span></div><small><span>Jam</span><span>Menit</span><span>Detik</span></small></div></div>
    <div class="spm-flash-ribbon"><strong><i class="fa-solid fa-bolt"></i> PROMO SPESIAL HARI INI</strong><span>Stok terbatas · Pilihan promo selama periode berlangsung</span><b>FLASH SALE</b></div>
    <div class="spm-flash-card-grid">
    <?php foreach($items as $item):
      $current=(float)($item['retail_price']??0); $normal=(float)($item['retail_base_price']??0); if($normal<=$current)$normal=$current;
      $final=$sale['discount_type']==='percent'?$current*(1-(float)$sale['discount_value']/100):max(0,$current-(float)$sale['discount_value']);
      $badge=$normal>0?(int)round((($normal-$final)/$normal)*100):0;
      $limit=$item['quantity_limit']!==null?max(0,(int)$item['quantity_limit']):null; $sold=max(0,(int)($item['sold_quantity']??0)); $remaining=$limit!==null?max(0,$limit-$sold):null; $progress=($limit!==null&&$limit>0)?min(100,($sold/$limit)*100):0;
    ?>
      <article class="spm-flash-card"><a class="spm-flash-card-media" href="<?=e(product_url((string)$item['slug']))?>"><?php if($badge>0): ?><span class="spm-flash-discount-badge">-<?=e((string)$badge)?>%</span><?php endif; ?><?php if(!empty($item['image'])): ?><img src="<?=e(media_url((string)$item['image']))?>" alt="<?=e((string)$item['name'])?>" loading="lazy"><?php else: ?><span class="spm-flash-placeholder"><i class="fa-solid fa-compact-disc"></i></span><?php endif; ?></a>
        <div class="spm-flash-card-body"><small class="spm-flash-product-meta"><?=e((string)($item['category_name']??'BAN FDR'))?> · <?=e((string)$item['variant_label'])?></small><a class="spm-flash-product-title" href="<?=e(product_url((string)$item['slug']))?>"><?=e((string)$item['name'])?> <?=e((string)$item['variant_label'])?></a><div class="spm-flash-card-rating"><?=spm_marketplace_render_rating($flashReviewSummaries[(int)($item['product_id']??0)]??null)?></div><div class="spm-flash-card-prices"><?php if($normal>$final): ?><del><?=e(spm_ecom_money_inclusive($normal))?></del><?php endif; ?><strong><?=e(spm_ecom_money_inclusive($final))?></strong></div>
        <?php if($limit!==null): ?><div class="spm-flash-stock-track"><span style="width:<?=e(number_format($progress,1,'.',''))?>%"></span></div><small class="spm-flash-stock-copy"><i class="fa-solid fa-box-open"></i> Stok promo tersisa <?=number_format((int)$remaining,0,',','.')?></small><?php else: ?><small class="spm-flash-stock-copy"><i class="fa-solid fa-bolt"></i> Promo aktif selama periode berlangsung</small><?php endif; ?>
        <form method="post" action="<?=e(site_url('cart.php'))?>"><?=csrf_input()?><input type="hidden" name="action" value="add_flash_sale"><input type="hidden" name="sale_id" value="<?=(int)$sale['id']?>"><input type="hidden" name="variant_id" value="<?=(int)$item['variant_id']?>"><input type="hidden" name="quantity" value="1"><button class="spm-flash-add" type="submit" <?=($remaining!==null&&$remaining<=0)?'disabled':''?>><i class="fa-solid fa-cart-shopping"></i> AMBIL PROMO</button></form></div>
      </article>
    <?php endforeach; ?>
    </div>
    <div class="spm-flash-trust"><span><i class="fa-solid fa-shield-halved"></i> Produk original</span><span><i class="fa-solid fa-tags"></i> Promo transparan</span><span><i class="fa-solid fa-lock"></i> Belanja aman</span></div>
  <?php else: ?>
    <div class="spm-flash-empty"><span class="spm-flash-kicker">STARPARTS MOTOR</span><h1>Belum ada Flash Sale aktif</h1><p>Pantau kembali halaman ini untuk penawaran khusus berikutnya.</p><a href="<?=e(site_url('products.php'))?>">Lihat produk <i class="fa-solid fa-arrow-right"></i></a></div>
  <?php endif; ?>
</div></section></main>
<style>
/* Flash Sale page: responsive desktop sizing and stable countdown digits. */
.spm-flash-sale-main{width:100%;overflow-x:clip;background:#fff}
.spm-flash-sale-page-section{padding:14px 0 34px;background:#fff}
.spm-flash-sale-page-section>.container{width:min(calc(100% - 48px),1280px);max-width:1280px;margin-inline:auto}
.spm-flash-page-breadcrumb{display:flex;gap:8px;margin:2px 0 12px;font-size:11px;color:#8590a0}
.spm-flash-page-breadcrumb a{color:#c82027;text-decoration:none}
.spm-flash-empty{text-align:center;padding:64px 20px;border:1px solid #edf0f3;border-radius:17px}
.spm-flash-empty h1{font-size:clamp(24px,2.4vw,30px);margin:12px 0 6px}
.spm-flash-empty p{color:#6d7888}
.spm-flash-empty>a{display:inline-flex;padding:11px 17px;border-radius:9px;background:#c82027;color:#fff;text-decoration:none;font-weight:850}
.spm-flash-trust{display:flex;justify-content:space-around;gap:12px;margin-top:18px;padding:14px;border-radius:12px;background:#f4f5f7;color:#222;font-weight:750;font-size:12px}
.spm-flash-trust span{display:flex;align-items:center;gap:9px}
.spm-flash-trust i{color:#c82027;font-size:19px}
.spm-flash-showcase{padding:16px 0 22px!important;background:#fff!important}
.spm-flash-showcase-head{display:grid;grid-template-columns:minmax(0,1fr) minmax(250px,286px);gap:clamp(14px,2vw,24px);align-items:center;margin:0 0 12px;padding:4px 2px}
.spm-flash-showcase-copy{min-width:0}
.spm-flash-kicker{display:inline-flex;align-items:center;padding:6px 13px;border-radius:999px;background:#c82027;color:#fff;font-size:11px;font-weight:900;letter-spacing:.03em}
.spm-flash-showcase-copy h1,.spm-flash-showcase-copy h2{margin:7px 0 4px;color:#111827;font-size:clamp(23px,2.65vw,38px);line-height:1.08;font-weight:950;font-style:italic;letter-spacing:-.035em;overflow-wrap:anywhere}
.spm-flash-showcase-copy h1 em,.spm-flash-showcase-copy h2 em{color:#c82027;font-style:italic}
.spm-flash-showcase-copy p{margin:0;color:#606978;font-size:clamp(11px,.95vw,13px);line-height:1.45}
.spm-flash-countdown{display:grid;grid-template-columns:minmax(0,1fr);align-content:center;width:100%;max-width:286px;min-width:0;justify-self:end;padding:11px 13px;border:1px solid #f6d8dc;border-radius:13px;background:#fff0f1;text-align:center;color:#b51f2b;box-sizing:border-box}
.spm-flash-countdown *{box-sizing:border-box}
.spm-flash-countdown>strong{display:flex;align-items:center;justify-content:center;gap:7px;min-width:0;font-size:12px;line-height:1.25;font-weight:950;white-space:nowrap}
.spm-flash-time{display:grid;grid-template-columns:minmax(0,1fr) 12px minmax(0,1fr) 12px minmax(0,1fr);align-items:center;justify-items:stretch;gap:3px;width:100%;margin:8px 0 3px}
.spm-flash-time span{display:flex;align-items:center;justify-content:center;width:100%;min-width:0;height:50px;padding:0 3px;border-radius:7px;background:#c82027;color:#fff;font-size:clamp(20px,2.05vw,27px);line-height:1;font-weight:950;font-variant-numeric:tabular-nums lining-nums;letter-spacing:0;white-space:nowrap;overflow:hidden}
.spm-flash-time b{display:flex;align-items:center;justify-content:center;width:12px;min-width:12px;margin:0;padding:0;color:#c82027;font-size:20px;line-height:1;font-weight:950}
.spm-flash-countdown>small{display:grid;grid-template-columns:repeat(3,minmax(0,1fr));gap:3px;width:100%;margin:0;color:#354052;font-size:10px;line-height:1.2;text-align:center}
.spm-flash-countdown>small span{display:block;min-width:0;white-space:nowrap}
.spm-flash-ribbon{display:flex;align-items:center;gap:clamp(10px,1.4vw,18px);min-height:56px;margin:0 0 13px;padding:9px 15px;border-radius:11px;background:linear-gradient(105deg,#b80f1d,#ec1b2d 57%,#c90f22);color:#fff;overflow:hidden}
.spm-flash-ribbon strong{display:flex;align-items:center;gap:9px;flex:0 1 auto;min-width:0;font-size:clamp(14px,1.65vw,22px);font-weight:950;font-style:italic;white-space:nowrap}
.spm-flash-ribbon strong i{flex:0 0 auto;color:#ffdf26;font-size:clamp(21px,2.1vw,28px)}
.spm-flash-ribbon span{flex:1 1 auto;min-width:0;padding-left:clamp(9px,1.3vw,18px);border-left:2px solid #ffffffa6;font-size:clamp(10px,.95vw,12px);line-height:1.35;font-weight:700}
.spm-flash-ribbon b{flex:0 0 auto;margin-left:auto;padding:6px 14px;transform:skew(-10deg);background:#ffdf26;color:#a5101b;font-size:clamp(13px,1.25vw,16px);font-style:italic;font-weight:950;white-space:nowrap}
.spm-flash-card-grid{display:grid;grid-template-columns:repeat(4,minmax(0,1fr));gap:11px}
.spm-flash-card{display:flex;flex-direction:column;min-width:0;padding:8px;border:1px solid #e7e9ed;border-radius:13px;background:#fff;box-shadow:0 3px 10px #1822300b}
.spm-flash-card-media{position:relative;display:block;min-width:0;overflow:hidden;border-radius:8px;background:#f5f5f6;aspect-ratio:1.25/1}
.spm-flash-card-media img,.spm-flash-placeholder{display:block;width:100%;height:100%;object-fit:contain}
.spm-flash-placeholder{display:grid;place-items:center;color:#adb5c0;font-size:36px}
.spm-flash-discount-badge{position:absolute;z-index:1;top:8px;left:7px;padding:5px 9px;border-radius:999px;background:#c82027;color:#fff;font-size:14px;line-height:1;font-weight:950;white-space:nowrap}
.spm-flash-card-body{display:flex;flex:1 1 auto;flex-direction:column;min-width:0;padding:7px 3px 2px}
.spm-flash-product-meta{display:block;color:#7a818b;font-size:9px;font-weight:750;text-transform:uppercase}
.spm-flash-product-title{display:block;min-height:35px;margin-top:4px;color:#151a22;text-decoration:none;font-size:13px;line-height:1.3;font-weight:850;overflow-wrap:anywhere}
.spm-flash-card-rating{display:flex;align-items:center;gap:4px;flex-wrap:wrap;min-height:16px;margin-top:2px}
.spm-flash-card-rating .spm-review-stars>span{color:#f2b705!important;font-size:12px!important}
.spm-flash-card-rating .spm-review-rating,.spm-flash-card-rating .spm-review-count,.spm-flash-card-rating .spm-review-empty{font-size:9px!important}
.spm-flash-card-prices{display:flex;align-items:baseline;gap:7px;flex-wrap:wrap;margin:7px 0 6px}
.spm-flash-card-prices del{color:#646a73;font-size:11px}
.spm-flash-card-prices strong{color:#c82027;font-size:clamp(16px,1.6vw,20px);line-height:1.1;font-weight:950;overflow-wrap:anywhere}
.spm-flash-stock-track{height:7px;margin:6px 0 4px;border-radius:99px;overflow:hidden;background:#e7e7e9}
.spm-flash-stock-track span{display:block;height:100%;border-radius:99px;background:#c82027}
.spm-flash-stock-copy{display:block;color:#303947;font-size:10px;line-height:1.3;font-weight:750}
.spm-flash-stock-copy i{color:#c82027}
.spm-flash-card-body form{margin-top:auto}
.spm-flash-add{width:100%;min-height:39px;margin-top:9px;padding:8px 10px;border:0;border-radius:8px;background:#cf1426;color:#fff;font-size:12px;font-weight:950;cursor:pointer}
.spm-flash-add:hover{background:#a90f1d}
.spm-flash-add:disabled{opacity:.5;cursor:not-allowed}
.spm-flash-showcase-more{text-align:right;margin-top:12px}
.spm-flash-showcase-more a{color:#c82027;font-weight:850;font-size:12px;text-decoration:none}
@media(max-width:1100px){
 .spm-flash-sale-page-section>.container{width:min(calc(100% - 36px),100%)}
 .spm-flash-showcase-head{grid-template-columns:minmax(0,1fr) minmax(230px,260px)}
 .spm-flash-card-grid{grid-template-columns:repeat(3,minmax(0,1fr))}
 .spm-flash-ribbon b{display:none}
}
@media(max-width:760px){
 .spm-flash-showcase-head{grid-template-columns:minmax(0,1fr);gap:10px;padding:0 1px}
 .spm-flash-countdown{max-width:360px;justify-self:start}
 .spm-flash-showcase-copy h1,.spm-flash-showcase-copy h2{font-size:clamp(23px,5.5vw,29px)}
 .spm-flash-ribbon{min-height:50px;padding:8px 10px;gap:8px}
 .spm-flash-ribbon strong{font-size:13px;gap:6px}
 .spm-flash-ribbon strong i{font-size:20px}
 .spm-flash-ribbon span{padding-left:8px;font-size:9px}
 .spm-flash-card-grid{grid-template-columns:repeat(2,minmax(0,1fr));gap:8px}
 .spm-flash-card{padding:6px;border-radius:11px}
 .spm-flash-discount-badge{top:6px;left:6px;padding:5px 7px;font-size:12px}
 .spm-flash-product-title{font-size:12px;min-height:32px}
 .spm-flash-card-prices{gap:5px}
 .spm-flash-card-prices del{font-size:10px}
 .spm-flash-card-prices strong{font-size:16px}
 .spm-flash-stock-copy{font-size:9px}
 .spm-flash-add{min-height:37px;font-size:11px}
}
@media(max-width:380px){
 .spm-flash-sale-page-section>.container{width:calc(100% - 22px)}
 .spm-flash-countdown{max-width:100%;padding:9px 10px}
 .spm-flash-time span{height:44px;font-size:21px}
 .spm-flash-ribbon span{font-size:8px}
}
</style>
<script>(function(){document.querySelectorAll('[data-spm-flash-countdown]').forEach(function(el){var end=new Date(el.dataset.end).getTime(),h=el.querySelector('[data-hours]'),m=el.querySelector('[data-minutes]'),s=el.querySelector('[data-seconds]');function tick(){var left=Math.max(0,end-Date.now());if(h)h.textContent=String(Math.floor(left/3600000)).padStart(2,'0');if(m)m.textContent=String(Math.floor((left%3600000)/60000)).padStart(2,'0');if(s)s.textContent=String(Math.floor((left%60000)/1000)).padStart(2,'0');if(left<=0){var strong=el.querySelector('strong');if(strong)strong.textContent='PROMO BERAKHIR';}}tick();window.setInterval(tick,1000);});})();</script>
<?php require __DIR__ . '/includes/footer.php'; ?>
