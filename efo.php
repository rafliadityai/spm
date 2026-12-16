<?php
declare(strict_types=1);

require_once __DIR__ . '/config.php';
require_once __DIR__ . '/includes/functions.php';

$efoAddress = trim((string)get_setting('efo_address', 'Jl. Soekarno Hatta No. 159, Bandung'));
$efoPageHeading = trim((string)get_setting('efo_page_heading', 'Kenalan dengan EFO'));
$efoPageIntro = trim((string)get_setting('efo_page_intro', 'Exclusive FDR Outlet untuk pelanggan retail Star Parts Motor, berlokasi di Bandung.'));
$efoStoryHeading = trim((string)get_setting('efo_story_heading', 'Toko retail untuk kebutuhan otomotifmu'));
$efoStoryContent = trim((string)get_setting('efo_story_content', "EFO adalah toko retail Star Parts Motor yang melayani pelanggan di Bandung. Di gerai ini, pelanggan dapat melihat pilihan ban FDR secara langsung.\n\nJika memesan melalui e-commerce website ini, pembayaran pesanan saat ini dilakukan tunai di EFO."));
$efoGalleryHeading = trim((string)get_setting('efo_gallery_heading', 'Galeri EFO'));
$efoGalleryDescription = trim((string)get_setting('efo_gallery_description', 'Lihat tampak luar gerai dan area display produk EFO.'));
$efoExterior = trim((string)get_setting('efo_exterior_image', 'uploads/general/gedung-star-parts-motor.webp'));
$efoInterior = trim((string)get_setting('efo_interior_image', 'uploads/general/IMG_0690.jpg.webp'));
$efoExteriorCaption = trim((string)get_setting('efo_exterior_caption', 'Tampak luar gerai EFO.'));
$efoInteriorCaption = trim((string)get_setting('efo_interior_caption', 'Area display ban di dalam EFO.'));
$efoLocations = get_locations(true);
$efoLocation = $efoLocations[0] ?? [];
$efoLatitude = trim((string)get_setting('efo_latitude', (string)($efoLocation['latitude'] ?? '')));
$efoLongitude = trim((string)get_setting('efo_longitude', (string)($efoLocation['longitude'] ?? '')));
if ($efoLatitude === '' && $efoLongitude === '') {
    $efoLatitude = trim((string)($efoLocation['latitude'] ?? ''));
    $efoLongitude = trim((string)($efoLocation['longitude'] ?? ''));
}
$efoHasCoordinates = is_numeric($efoLatitude)
    && is_numeric($efoLongitude)
    && abs((float)$efoLatitude) <= 90
    && abs((float)$efoLongitude) <= 180;
$efoMapQuery = $efoHasCoordinates
    ? $efoLatitude . ',' . $efoLongitude
    : '';
$efoMapEmbedUrl = $efoHasCoordinates
    ? 'https://www.google.com/maps?q=' . rawurlencode($efoMapQuery) . '&z=16&output=embed'
    : '';
$efoDirectionsUrl = $efoHasCoordinates
    ? 'https://www.google.com/maps/dir/?api=1&destination=' . rawurlencode($efoMapQuery)
    : trim((string)($efoLocation['maps_url'] ?? ''));

$pageTitle = trim((string)get_setting('efo_meta_title', 'EFO (Exclusive FDR Outlet) | PT Star Parts Motor'));
$pageDescription = trim((string)get_setting('efo_meta_description', 'Kenali EFO, toko retail Star Parts Motor di Bandung. Lihat suasana gerai dan temukan lokasinya di Jl. Soekarno Hatta No. 159.'));
$pageImage = $efoExterior !== '' ? $efoExterior : $efoInterior;
$pageCanonicalUrl = site_url('efo.php');
$bodyClass = 'efo-page';
$pageUsesAos = true;

require_once __DIR__ . '/includes/header.php';
require_once __DIR__ . '/includes/navbar.php';
?>

<main id="main-content">
    <section class="page-hero">
        <div class="container">
            <div class="page-hero-content" data-aos="fade-up">
                <nav class="breadcrumb" aria-label="Breadcrumb">
                    <a href="<?= e(site_url()); ?>">Beranda</a>
                    <span><i class="fa-solid fa-chevron-right" aria-hidden="true"></i></span>
                    <span class="current">EFO</span>
                </nav>
                <span class="eyebrow">KANAL RETAIL STAR PARTS MOTOR</span>
                <h1><?= e($efoPageHeading); ?></h1>
                <p><?= e($efoPageIntro); ?></p>
            </div>
        </div>
    </section>

    <section class="section section-white efo-intro-section">
        <div class="container efo-intro-grid">
            <figure class="efo-feature-image" data-aos="fade-right">
                <?php if ($efoExterior !== ''): ?>
                    <img
                        src="<?= e(media_url($efoExterior)); ?>"
                        <?= media_image_attrs($efoExterior, 'Tampak luar gerai EFO di Bandung', null, 'eager', false, '(max-width: 767px) 100vw, 50vw'); ?>
                    >
                    <figcaption><?= e($efoExteriorCaption); ?></figcaption>
                <?php endif; ?>
            </figure>

            <div class="efo-intro-copy" data-aos="fade-left">
                <div class="section-kicker">EFO · EXCLUSIVE FDR OUTLET</div>
                <h2 class="section-title"><?= e($efoStoryHeading); ?></h2>
                <div class="efo-intro-copy-text">
                    <?php foreach (preg_split('/\R\s*\R/', $efoStoryContent) ?: [] as $paragraph): ?>
                        <?php if (trim($paragraph) !== ''): ?>
                            <p><?= nl2br(e(trim($paragraph))); ?></p>
                        <?php endif; ?>
                    <?php endforeach; ?>
                </div>
                <a class="btn btn-primary" href="<?= e(site_url('products.php')); ?>">
                    Jelajahi Produk <i class="fa-solid fa-arrow-right" aria-hidden="true"></i>
                </a>
            </div>
        </div>
    </section>

    <section class="section section-light efo-gallery-section" aria-labelledby="efoGalleryTitle">
        <div class="container">
            <div class="section-header" data-aos="fade-up">
                <div class="section-kicker">SUASANA GERAI</div>
                <h2 class="section-title" id="efoGalleryTitle"><?= e($efoGalleryHeading); ?></h2>
                <p class="section-description"><?= e($efoGalleryDescription); ?></p>
            </div>
            <div class="efo-gallery-grid">
                <?php if ($efoInterior !== ''): ?>
                    <figure class="efo-gallery-card efo-gallery-card-featured" data-aos="fade-up">
                        <img
                            src="<?= e(media_url($efoInterior)); ?>"
                            <?= media_image_attrs($efoInterior, 'Area display ban di dalam EFO', null, 'lazy', false, '(max-width: 767px) 100vw, 60vw'); ?>
                        >
                        <figcaption><?= e($efoInteriorCaption); ?></figcaption>
                    </figure>
                <?php endif; ?>
                <?php if ($efoExterior !== ''): ?>
                    <figure class="efo-gallery-card" data-aos="fade-up" data-aos-delay="80">
                        <img
                            src="<?= e(media_url($efoExterior)); ?>"
                            <?= media_image_attrs($efoExterior, 'Tampak luar gerai EFO', null, 'lazy', false, '(max-width: 767px) 100vw, 40vw'); ?>
                        >
                        <figcaption><?= e($efoExteriorCaption); ?></figcaption>
                    </figure>
                <?php endif; ?>
            </div>
        </div>
    </section>

    <section class="section section-white efo-location-section" aria-labelledby="efoLocationTitle">
        <div class="container">
            <div class="efo-location-grid">
                <div class="efo-location-copy" data-aos="fade-right">
                    <div class="section-kicker">KUNJUNGI GERAI</div>
                    <h2 class="section-title" id="efoLocationTitle">Lokasi <span>EFO</span></h2>
                    <p class="efo-location-address">
                        <i class="fa-solid fa-location-dot" aria-hidden="true"></i>
                        <span><?= e($efoAddress); ?></span>
                    </p>
                    <?php if ($efoDirectionsUrl !== ''): ?>
                        <a
                            class="btn btn-primary"
                            href="<?= e($efoDirectionsUrl); ?>"
                            target="_blank"
                            rel="noopener noreferrer"
                        >
                            Buka petunjuk arah <i class="fa-solid fa-arrow-up-right-from-square" aria-hidden="true"></i>
                        </a>
                    <?php endif; ?>
                </div>
                <div class="efo-map-frame" data-aos="fade-left">
                    <?php if ($efoMapEmbedUrl !== ''): ?>
                        <iframe
                            src="<?= e($efoMapEmbedUrl); ?>"
                            title="Peta lokasi EFO, <?= e($efoAddress); ?>"
                            loading="lazy"
                            referrerpolicy="no-referrer-when-downgrade"
                            allowfullscreen
                        ></iframe>
                    <?php else: ?>
                        <div class="efo-map-unavailable">
                            Lokasi peta belum dikonfigurasi. Hubungi kami untuk petunjuk arah.
                        </div>
                    <?php endif; ?>
                </div>
            </div>
        </div>
    </section>
</main>

<?php require_once __DIR__ . '/includes/footer.php'; ?>
