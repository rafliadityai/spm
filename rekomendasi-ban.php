<?php
declare(strict_types=1);
require_once __DIR__ . '/config.php';
require_once __DIR__ . '/includes/functions.php';
require_once __DIR__ . '/includes/ecommerce.php';
require_once __DIR__ . '/includes/motorcycle_recommendation.php';

$siteName = trim((string)get_setting('site_name', 'PT Star Parts Motor')) ?: 'PT Star Parts Motor';
$catalog = spm_motor_recommendation_catalog();
$vehicles = is_array($catalog['vehicles'] ?? null) ? $catalog['vehicles'] : [];
$vehicleId = trim((string)($_GET['vehicle_id'] ?? ''));
$selectedVehicle = null;
foreach ($vehicles as $vehicle) {
    if (is_array($vehicle) && (string)($vehicle['id'] ?? '') === $vehicleId) { $selectedVehicle = $vehicle; break; }
}

$recommendationResult = null;
$recommendationItems = [];
$unlinkedCount = 0;
$recommendationError = '';
$recommendationNotice = '';
if ($vehicleId !== '' && !$selectedVehicle) {
    $recommendationError = 'Pilihan motor tidak ditemukan. Silakan pilih ulang dari daftar.';
} elseif ($selectedVehicle) {
    $central = spm_motor_recommendation_fetch($vehicleId);
    if (empty($central['success'])) {
        $recommendationError = (string)($central['message'] ?? 'Rekomendasi belum dapat dimuat. Silakan coba lagi.');
    } else {
        $recommendationResult = $central['data'];
        $attached = spm_motor_recommendation_attach_local_variants((array)($recommendationResult['products'] ?? []));
        $recommendationItems = (array)($attached['items'] ?? []);
        $unlinkedCount = (int)($attached['unlinked'] ?? 0);
        if (!empty($attached['message'])) $recommendationNotice = (string)$attached['message'];
    }
}

$brands = [];
foreach ($vehicles as $vehicle) {
    $make = trim((string)($vehicle['make'] ?? ''));
    if ($make !== '') $brands[$make] = true;
}
$brands = array_keys($brands);
sort($brands, SORT_NATURAL | SORT_FLAG_CASE);
$selectedBrand = trim((string)($_GET['brand'] ?? ($selectedVehicle['make'] ?? ($brands[0] ?? 'Honda'))));
if ($selectedVehicle) $selectedBrand = (string)$selectedVehicle['make'];

$pageTitle = 'Cari Ban Sesuai Motor Anda | ' . $siteName;
$pageDescription = 'Pilih merek dan tipe motor untuk melihat rekomendasi ban FDR yang tersedia, beserta harga dan pilihan ukuran dari katalog Starparts.';
$pageCanonicalUrl = site_url('rekomendasi-ban.php');
$pageRobots = $selectedVehicle ? 'noindex,follow' : 'index,follow';
$bikeImageUrl = '';
$bikeImageFallbackUrls = [];
$bikeImageFile = '';
if ($selectedVehicle && !empty($selectedVehicle['image_file'])) {
    // Always build the public URL using the site's URL helper. Do not require
    // PHP is_file() to succeed first: some shared-hosting deployments expose
    // the asset through a symlink/alias while PHP's filesystem view differs.
    $bikeImageFile = basename((string)$selectedVehicle['image_file']);
    $imageRelativeCandidates = [
        // Wide crop focused on the motorcycle for the compact result header.
        'assets/fdr-recommendations/thumbs/' . $bikeImageFile,
        'assets/fdr-recommendations/' . $bikeImageFile,
        'assets/' . $bikeImageFile,
        'assets/images/fdr-recommendations/' . $bikeImageFile,
        'assets/img/fdr-recommendations/' . $bikeImageFile,
        'assets/images/' . $bikeImageFile,
        'assets/img/' . $bikeImageFile,
        'uploads/fdr-recommendations/' . $bikeImageFile,
    ];
    foreach ($imageRelativeCandidates as $candidate) {
        $bikeImageFallbackUrls[] = base_url($candidate) . '?v=spm-motor-1h3';
    }
    $bikeImageUrl = $bikeImageFallbackUrls[0] ?? '';
    // If the file exists locally in one of the common asset locations, prefer
    // its exact case-sensitive name and use filemtime for cache refresh.
    foreach ($imageRelativeCandidates as $candidate) {
        $diskPath = __DIR__ . DIRECTORY_SEPARATOR . str_replace('/', DIRECTORY_SEPARATOR, $candidate);
        if (is_file($diskPath) && is_readable($diskPath)) {
            $bikeImageUrl = base_url($candidate) . '?v=' . (int)@filemtime($diskPath);
            break;
        }
    }
}
$pageImage = $bikeImageUrl;
$bodyClass = 'spm-motor-recommendation-page';
$motorRecommendationCssUrl = base_url('assets/css/motorcycle-recommendations.css') . '?v=20261127-phase1h5';
$extraHead = (string)($extraHead ?? '') . '<link rel="stylesheet" href="' . e($motorRecommendationCssUrl) . '">';
require __DIR__ . '/includes/header.php';
require __DIR__ . '/includes/navbar.php';
?>
<main id="main-content" class="spm-motor-page<?= $selectedVehicle ? ' has-results' : ''; ?>">
    <section class="spm-motor-hero">
        <div class="spm-motor-hero-glow spm-motor-hero-glow-one"></div>
        <div class="spm-motor-hero-glow spm-motor-hero-glow-two"></div>
        <div class="container spm-motor-hero-inner">
            <div class="spm-motor-hero-copy">
                <span class="spm-motor-eyebrow"><i class="fa-solid fa-wand-magic-sparkles"></i> SMART TYRE FINDER</span>
                <h1>Ban yang tepat,<br><em>sesuai motor Anda.</em></h1>
                <p>Tidak perlu hafal ukuran ban. Pilih motor Anda, lalu temukan rekomendasi ban FDR yang tersedia di katalog Starparts.</p>
                <div class="spm-motor-hero-points">
                    <span><i class="fa-solid fa-circle-check"></i> Rekomendasi sesuai model motor</span>
                    <span><i class="fa-solid fa-circle-check"></i> Harga umum terbaru</span>
                    <span><i class="fa-solid fa-circle-check"></i> Cek stok sebelum checkout</span>
                </div>
            </div>
            <div class="spm-motor-selection-card">
                <div class="spm-motor-card-heading"><span class="spm-motor-step">01</span><div><strong>Kenali motor Anda</strong><small>Pilih merek dan tipe motor</small></div></div>
                <form method="get" action="<?= e(site_url('rekomendasi-ban.php')); ?>" class="spm-motor-selection-form" id="spmMotorSelectionForm">
                    <label for="spmMotorBrand">Merek motor</label>
                    <div class="spm-motor-select-wrap"><i class="fa-solid fa-motorcycle"></i><select id="spmMotorBrand" name="brand" required>
                        <?php foreach ($brands as $brand): ?><option value="<?= e($brand); ?>" <?= $brand === $selectedBrand ? 'selected' : ''; ?>><?= e($brand); ?></option><?php endforeach; ?>
                    </select><i class="fa-solid fa-chevron-down spm-motor-select-arrow"></i></div>
                    <label for="spmMotorSearch">Cari tipe motor (opsional)</label>
                    <div class="spm-motor-search-wrap"><i class="fa-solid fa-magnifying-glass"></i><input type="search" id="spmMotorSearch" placeholder="Contoh: Beat, NMAX, Scoopy..." value="<?= e((string)($selectedVehicle['model'] ?? '')); ?>" autocomplete="off"></div>
                    <label for="spmMotorModel">Tipe / model motor</label>
                    <div class="spm-motor-select-wrap"><i class="fa-solid fa-car-side"></i><select id="spmMotorModel" name="vehicle_id" required>
                        <option value="">Pilih tipe motor Anda</option>
                        <?php foreach ($vehicles as $vehicle): $make = (string)($vehicle['make'] ?? ''); $sizes = (array)($vehicle['standard_sizes'] ?? []); ?>
                            <option value="<?= e((string)$vehicle['id']); ?>" data-brand="<?= e($make); ?>" data-model="<?= e((string)($vehicle['model'] ?? '')); ?>" data-front="<?= e((string)($sizes[0] ?? '')); ?>" data-rear="<?= e((string)($sizes[1] ?? '')); ?>" data-image="<?= e((string)($vehicle['image_file'] ?? '')); ?>" <?= (string)($vehicle['id'] ?? '') === $vehicleId ? 'selected' : ''; ?>><?= e($make . ' ' . (string)($vehicle['model'] ?? '')); ?></option>
                        <?php endforeach; ?>
                    </select><i class="fa-solid fa-chevron-down spm-motor-select-arrow"></i></div>
                    <button type="submit" class="spm-motor-process-btn"><span>Proses rekomendasi</span><i class="fa-solid fa-arrow-right"></i></button>
                    <small class="spm-motor-selection-note"><i class="fa-solid fa-shield-halved"></i> Gratis · Tidak perlu login untuk melihat rekomendasi</small>
                </form>
            </div>
        </div>
    </section>

    <section class="spm-motor-content section section-white">
        <div class="container">
            <?php if ($selectedVehicle): ?>
                <div class="spm-motor-modal-backdrop" id="spmMotorResultModal" role="dialog" aria-modal="true" aria-labelledby="spmMotorModalTitle" tabindex="-1" data-reset-url="<?= e(site_url('rekomendasi-ban.php')); ?>">
                    <section class="spm-motor-modal">
                        <header class="spm-motor-modal-header">
                            <div class="spm-motor-modal-vehicle">
                                <div class="spm-motor-modal-bike-image">
                                    <?php if ($bikeImageUrl !== ''): ?>
                                        <img src="<?= e($bikeImageUrl); ?>" data-image-fallbacks="<?= e((string)json_encode(array_slice($bikeImageFallbackUrls, 1), JSON_UNESCAPED_SLASHES)); ?>" alt="Poster <?= e((string)$selectedVehicle['make'] . ' ' . (string)$selectedVehicle['model']); ?>" loading="eager" decoding="async">
                                    <?php else: ?>
                                        <div class="spm-motor-bike-fallback"><i class="fa-solid fa-motorcycle"></i></div>
                                    <?php endif; ?>
                                </div>
                                <div class="spm-motor-modal-vehicle-copy">
                                    <span class="spm-motor-result-kicker"><span></span> REKOMENDASI UNTUK MOTOR ANDA</span>
                                    <h2 id="spmMotorModalTitle"><?= e((string)$selectedVehicle['make'] . ' ' . (string)$selectedVehicle['model']); ?></h2>
                                    <div class="spm-motor-modal-sizes">
                                        <?php foreach ((array)($selectedVehicle['standard_sizes'] ?? []) as $sizeIndex => $sizeValue): ?>
                                            <span><?= e((string)($selectedVehicle['position_labels'][$sizeIndex] ?? ('Ukuran ' . ($sizeIndex + 1)))); ?> <strong><?= e((string)$sizeValue); ?></strong></span>
                                        <?php endforeach; ?>
                                    </div>
                                </div>
                            </div>
                            <div class="spm-motor-modal-header-actions">
                                <a class="spm-motor-modal-change" href="<?= e(site_url('rekomendasi-ban.php')); ?>"><i class="fa-solid fa-rotate-left"></i> Ganti motor</a>
                                <button type="button" class="spm-motor-modal-close" data-motor-modal-close aria-label="Tutup rekomendasi"><i class="fa-solid fa-xmark"></i></button>
                            </div>
                        </header>

                        <?php if ($recommendationError !== ''): ?>
                            <div class="spm-motor-alert spm-motor-alert-error spm-motor-modal-empty"><i class="fa-solid fa-triangle-exclamation"></i><div><strong>Rekomendasi belum dapat ditampilkan</strong><span><?= e($recommendationError); ?></span><small>Silakan coba kembali atau hubungi admin Starparts jika pesan ini terus muncul.</small></div></div>
                        <?php elseif (!$recommendationItems): ?>
                            <div class="spm-motor-no-results spm-motor-modal-empty"><div class="spm-motor-no-results-icon"><i class="fa-solid fa-box-open"></i></div><h3>Belum ada ban yang siap dibeli</h3><p>SKU sesuai motor ini belum memiliki stok jual dan harga aktif, atau belum terhubung ke katalog website.</p><a href="<?= e(site_url('contact.php')); ?>" class="spm-motor-outline-btn"><i class="fa-solid fa-comments"></i> Hubungi Starparts</a></div>
                        <?php else: ?>
                            <div class="spm-motor-modal-toolbar">
                                <div class="spm-motor-modal-toolbar-copy">
                                    <span class="spm-motor-count-pill"><?= count($recommendationItems); ?> pilihan tersedia</span>
                                    <small></small>
                                </div>
                                <div class="spm-motor-filter-tabs" role="group" aria-label="Filter kategori rekomendasi">
                                    <button type="button" class="is-active" data-motor-filter="all">Semua</button>
                                    <button type="button" data-motor-filter="Harian">Harian</button>
                                    <button type="button" data-motor-filter="Gaya & touring">Touring</button>
                                    <button type="button" data-motor-filter="Sport & kompetisi">Sport</button>
                                </div>
                            </div>
                            <?php if ($recommendationNotice !== ''): ?><div class="spm-motor-alert spm-motor-alert-info spm-motor-modal-notice"><i class="fa-solid fa-circle-info"></i><div><strong>Informasi keranjang website</strong><span><?= e($recommendationNotice); ?></span></div></div><?php endif; ?>
                            <?php if ($unlinkedCount > 0): ?><div class="spm-motor-alert spm-motor-alert-info spm-motor-modal-notice"><i class="fa-solid fa-circle-info"></i><div><strong><?= $unlinkedCount; ?> pilihan menggunakan SKU pusat.</strong><span></span></div></div><?php endif; ?>
                            <div class="spm-motor-modal-products" id="spmMotorProductGrid">
                                <?php foreach ($recommendationItems as $item):
                                    $categories = (array)($item['categories'] ?? []);
                                    $categoryAttr = implode('|', array_map('strval', $categories));
                                    $discounted = !empty($item['is_discounted']) && (float)($item['base_price_ex_vat'] ?? 0) > (float)($item['price_ex_vat'] ?? 0);
                                    $productImage = trim((string)($item['image'] ?? ''));
                                    $positions = (array)($item['positions'] ?? []);
                                    $positionLabel = $positions ? implode(' & ', $positions) : 'Sesuai motor';
                                    $sizesLabel = implode(' / ', array_map('strval', (array)($item['matched_sizes'] ?? [])));
                                ?>
                                <article class="spm-motor-modal-product-card" data-motor-categories="<?= e($categoryAttr); ?>">
                                    <div class="spm-motor-modal-product-media">
                                        <?php if ($productImage !== ''): ?>
                                            <img class="spm-motor-tyre-image" src="<?= e(media_url($productImage)); ?>" alt="<?= e((string)($item['website_product_name'] ?? $item['series'])); ?>" loading="lazy" decoding="async">
                                            <div class="spm-motor-product-fallback" hidden><i class="fa-solid fa-compact-disc"></i><span>FDR TYRE</span></div>
                                        <?php else: ?><div class="spm-motor-product-fallback"><i class="fa-solid fa-compact-disc"></i><span>FDR TYRE</span></div><?php endif; ?>
                                        <span class="spm-motor-stock-badge"><i class="fa-solid fa-check"></i> Ready</span>
                                    </div>
                                    <div class="spm-motor-modal-product-body">
                                        <div class="spm-motor-product-meta"><span><?= e((string)($item['line'] ?? 'FDR')); ?></span><span><?= e((string)($item['tyre_type'] ?? '')); ?></span></div>
                                        <h3><?= e((string)($item['series'] ?? 'Ban FDR')); ?></h3>
                                        <p class="spm-motor-product-fit"><?= e((string)($item['website_product_name'] ?? $item['name'] ?? 'FDR')); ?> · <?= e($positionLabel); ?></p>
                                        <div class="spm-motor-product-size"><i class="fa-solid fa-ruler-horizontal"></i><strong><?= e($sizesLabel); ?></strong></div>
                                        <div class="spm-motor-modal-price">
                                            <?php if ($discounted): ?><del><?= e(spm_ecom_money_inclusive($item['base_price_ex_vat'])); ?></del><?php endif; ?>
                                            <strong><?= e(spm_ecom_money_inclusive($item['price_ex_vat'])); ?></strong>
                                        </div>
                                        <?php if (!empty($item['can_add_to_cart']) && (int)($item['variant_id'] ?? 0) > 0): ?>
                                        <form method="post" action="<?= e(site_url('cart.php')); ?>" class="spm-motor-add-form">
                                            <?= csrf_input(); ?>
                                            <input type="hidden" name="action" value="add"><input type="hidden" name="variant_id" value="<?= (int)$item['variant_id']; ?>"><input type="hidden" name="quantity" value="1">
                                            <button type="submit"><i class="fa-solid fa-cart-plus"></i> Tambah ke Keranjang</button>
                                        </form>
                                        <?php elseif (trim((string)($item['sap_item_code'] ?? '')) !== '' && (float)($item['price_ex_vat'] ?? 0) > 0): ?>
                                        <form method="post" action="<?= e(site_url('cart.php')); ?>" class="spm-motor-add-form">
                                            <?= csrf_input(); ?>
                                            <input type="hidden" name="action" value="add_recommendation"><input type="hidden" name="vehicle_id" value="<?= e($vehicleId); ?>"><input type="hidden" name="sap_item_code" value="<?= e((string)$item['sap_item_code']); ?>"><input type="hidden" name="quantity" value="1">
                                            <button type="submit"><i class="fa-solid fa-cart-plus"></i> Tambah ke Keranjang</button>
                                        </form>
                                        <?php else: ?><span class="spm-motor-contact-add spm-motor-contact-disabled"><i class="fa-solid fa-circle-info"></i> Belum bisa dibeli online</span><?php endif; ?>
                                    </div>
                                </article>
                                <?php endforeach; ?>
                            </div>
                        <?php endif; ?>
                        <footer class="spm-motor-modal-footer">
                            <span><i class="fa-solid fa-shield-halved"></i> Harga dan stok diverifikasi kembali saat checkout.</span>
                            <button type="button" class="spm-motor-modal-done" data-motor-modal-close>Tutup</button>
                        </footer>
                    </section>
                </div>
            <?php else: ?>
                <div class="spm-motor-howto-heading"><span class="spm-motor-result-kicker"><span></span> CARA MUDAH MEMILIH BAN</span><h2>Mulai dari motor Anda</h2><p>Kami bantu mencocokkan ukuran dan seri ban berdasarkan panduan rekomendasi FDR.</p></div>
                <div class="spm-motor-howto-grid">
                    <article><span>01</span><div><i class="fa-solid fa-motorcycle"></i><strong>Pilih motor</strong><p>Pilih merek dan tipe motor yang Anda gunakan.</p></div></article>
                    <article><span>02</span><div><i class="fa-solid fa-list-check"></i><strong>Lihat rekomendasi</strong><p>Daftar ban yang sesuai ukuran dan tersedia akan ditampilkan.</p></div></article>
                    <article><span>03</span><div><i class="fa-solid fa-cart-shopping"></i><strong>Tambah & checkout</strong><p>Pilih ban, masukkan keranjang, lalu lanjutkan pembelian.</p></div></article>
                </div>
                <div class="spm-motor-photo-note"><i class="fa-regular fa-images"></i><span>Foto motor diambil dari materi rekomendasi Starparts agar Anda lebih mudah mengenali model motor.</span></div>
            <?php endif; ?>
        </div>
    </section>
</main>
<script>
(function(){
    var resultModal=document.getElementById('spmMotorResultModal');
    if(resultModal){
        // Render the dialog as a direct child of <body> so site containers,
        // transforms and overflow rules cannot clip or bury the fixed overlay.
        if(resultModal.parentNode!==document.body){document.body.appendChild(resultModal);}
        resultModal.hidden=false;
        document.documentElement.classList.add('spm-motor-modal-open');
        document.body.classList.add('spm-motor-modal-open');
        var resetUrl=resultModal.getAttribute('data-reset-url')||'rekomendasi-ban.php';
        var closeModal=function(){
            resultModal.classList.add('is-closing');
            document.documentElement.classList.remove('spm-motor-modal-open');
            document.body.classList.remove('spm-motor-modal-open');
            window.setTimeout(function(){window.location.assign(resetUrl);},140);
        };
        resultModal.querySelectorAll('[data-motor-modal-close]').forEach(function(button){button.addEventListener('click',closeModal);});
        resultModal.addEventListener('click',function(event){if(event.target===resultModal)closeModal();});
        document.addEventListener('keydown',function(event){if(event.key==='Escape'&&!resultModal.hidden)closeModal();});
        var firstClose=resultModal.querySelector('[data-motor-modal-close]');
        if(firstClose){try{firstClose.focus({preventScroll:true});}catch(e){firstClose.focus();}}
    }
    // A non-empty database image path may still point to a missing file.
    // Reveal the designed tyre fallback instead of showing a broken-image icon.
    document.querySelectorAll('.spm-motor-modal-product-media img.spm-motor-tyre-image').forEach(function(img){
        var showFallback=function(){
            img.hidden=true;
            var fallback=img.parentElement.querySelector('.spm-motor-product-fallback');
            if(fallback) fallback.hidden=false;
        };
        img.addEventListener('error',showFallback,{once:true});
        if(img.complete&&img.naturalWidth===0) showFallback();
    });
    document.querySelectorAll('.spm-motor-modal-bike-image img[data-image-fallbacks]').forEach(function(img){
        var candidates=[];try{candidates=JSON.parse(img.dataset.imageFallbacks||'[]');}catch(e){}
        var next=0;
        var advanceImage=function(){
            if(next<candidates.length){var candidate=candidates[next++];if(candidate&&candidate!==img.src){img.src=candidate;return;}}
            img.hidden=true;var fallback=img.parentElement.querySelector('.spm-motor-bike-fallback');if(fallback)fallback.hidden=false;
        };
        img.addEventListener('error',advanceImage);
        // Handle a fast 404 that happened before this inline script attached.
        if(img.complete&&img.naturalWidth===0)advanceImage();
    });
    var brand=document.getElementById('spmMotorBrand');
    var model=document.getElementById('spmMotorModel');
    var search=document.getElementById('spmMotorSearch');
    if(brand&&model){
        var selected=model.value;
        var filterModels=function(keep){
            var query=search?(search.value||'').trim().toLocaleLowerCase('id-ID'):'';
            Array.prototype.forEach.call(model.options,function(option,index){
                if(index===0)return;
                var show=option.dataset.brand===brand.value && (!query || (option.dataset.model||'').toLocaleLowerCase('id-ID').indexOf(query)!==-1);
                option.hidden=!show;
                option.disabled=!show;
            });
            var currentOption=model.options[model.selectedIndex];
            if(currentOption&&currentOption.value&&currentOption.disabled)model.value='';
            if(keep&&selected&&Array.prototype.some.call(model.options,o=>o.value===selected&&!o.disabled))model.value=selected;
        };
        filterModels(true);
        brand.addEventListener('change',function(){selected='';model.value='';if(search)search.value='';filterModels(false);});
        if(search)search.addEventListener('input',function(){filterModels(false);});
        model.addEventListener('change',function(){selected=model.value;});
    }
    var filters=document.querySelectorAll('[data-motor-filter]');
    var cards=document.querySelectorAll('[data-motor-categories]');
    filters.forEach(function(button){button.addEventListener('click',function(){var value=button.dataset.motorFilter;filters.forEach(function(item){item.classList.toggle('is-active',item===button);});cards.forEach(function(card){var cats=(card.dataset.motorCategories||'').split('|');card.hidden=value!=='all'&&cats.indexOf(value)===-1;});});});
})();
</script>
<?php require __DIR__ . '/includes/footer.php'; ?>
