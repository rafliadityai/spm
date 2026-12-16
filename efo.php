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
$efoGalleryItems = get_efo_gallery_items();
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
$pageImage = $efoGalleryItems[0]['path'] ?? ($efoExterior !== '' ? $efoExterior : $efoInterior);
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
        <div class="container efo-intro-grid<?= $efoGalleryItems ? '' : ' efo-intro-grid-no-image'; ?>">
            <?php if ($efoGalleryItems): ?>
                <div class="efo-slideshow" data-efo-slideshow role="region" aria-label="Slideshow foto gerai EFO" data-aos="fade-right">
                    <?php foreach ($efoGalleryItems as $index => $galleryItem): ?>
                        <?php
                        $galleryPath = (string) $galleryItem['path'];
                        $galleryCaption = trim((string) ($galleryItem['caption'] ?? ''));
                        $galleryAlt = $galleryCaption !== '' ? $galleryCaption : 'Suasana gerai EFO';
                        $galleryUrl = media_url($galleryPath);
                        ?>
                        <figure class="efo-feature-image efo-slideshow-slide" data-efo-slide <?= $index > 0 ? 'hidden' : ''; ?>>
                            <button
                                class="efo-image-trigger"
                                type="button"
                                data-efo-open-image
                                data-efo-image-index="<?= (int) $index; ?>"
                                data-efo-full-src="<?= e($galleryUrl); ?>"
                                aria-label="Perbesar foto: <?= e($galleryAlt); ?>"
                            >
                                <img
                                    src="<?= e($galleryUrl); ?>"
                                    <?= media_image_attrs($galleryPath, $galleryAlt, null, $index === 0 ? 'eager' : 'lazy', false, '(max-width: 767px) 100vw, 50vw'); ?>
                                >
                                <span class="efo-image-zoom-hint"><i class="fa-solid fa-magnifying-glass-plus" aria-hidden="true"></i> Lihat detail</span>
                            </button>
                            <figcaption><?= e($galleryCaption !== '' ? $galleryCaption : 'Suasana gerai EFO'); ?></figcaption>
                        </figure>
                    <?php endforeach; ?>

                    <?php if (count($efoGalleryItems) > 1): ?>
                        <div class="efo-slideshow-controls" aria-label="Kontrol slideshow">
                            <button type="button" class="efo-slideshow-button" data-efo-slide-prev aria-label="Foto sebelumnya">
                                <i class="fa-solid fa-chevron-left" aria-hidden="true"></i>
                            </button>
                            <div class="efo-slideshow-dots" aria-label="Pilih foto">
                                <?php foreach ($efoGalleryItems as $index => $galleryItem): ?>
                                    <button
                                        type="button"
                                        class="efo-slideshow-dot<?= $index === 0 ? ' is-active' : ''; ?>"
                                        data-efo-slide-to="<?= (int) $index; ?>"
                                        aria-label="Tampilkan foto <?= (int) $index + 1; ?>"
                                        <?= $index === 0 ? 'aria-current="true"' : ''; ?>
                                    ></button>
                                <?php endforeach; ?>
                            </div>
                            <button type="button" class="efo-slideshow-button efo-slideshow-toggle" data-efo-slide-toggle aria-label="Jeda slideshow" aria-pressed="false">
                                <i class="fa-solid fa-pause" aria-hidden="true"></i>
                            </button>
                            <button type="button" class="efo-slideshow-button" data-efo-slide-next aria-label="Foto berikutnya">
                                <i class="fa-solid fa-chevron-right" aria-hidden="true"></i>
                            </button>
                        </div>
                    <?php endif; ?>
                </div>
            <?php endif; ?>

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

    <?php if ($efoGalleryItems): ?>
    <section class="section section-light efo-gallery-section" aria-labelledby="efoGalleryTitle">
        <div class="container">
            <div class="section-header" data-aos="fade-up">
                <div class="section-kicker">SUASANA GERAI</div>
                <h2 class="section-title" id="efoGalleryTitle"><?= e($efoGalleryHeading); ?></h2>
                <p class="section-description"><?= e($efoGalleryDescription); ?></p>
            </div>
            <div class="efo-gallery-grid">
                <?php foreach ($efoGalleryItems as $index => $galleryItem): ?>
                    <?php
                    $galleryPath = (string) $galleryItem['path'];
                    $galleryCaption = trim((string) ($galleryItem['caption'] ?? ''));
                    $galleryAlt = $galleryCaption !== '' ? $galleryCaption : 'Suasana gerai EFO';
                    $galleryUrl = media_url($galleryPath);
                    ?>
                    <figure class="efo-gallery-card" data-aos="fade-up" data-aos-delay="<?= min((int) $index * 60, 300); ?>">
                        <button
                            class="efo-image-trigger"
                            type="button"
                            data-efo-open-image
                            data-efo-image-index="<?= (int) $index; ?>"
                            data-efo-full-src="<?= e($galleryUrl); ?>"
                            aria-label="Lihat detail foto: <?= e($galleryAlt); ?>"
                        >
                            <img
                                src="<?= e($galleryUrl); ?>"
                                <?= media_image_attrs($galleryPath, $galleryAlt, null, 'lazy', false, '(max-width: 600px) 100vw, (max-width: 900px) 50vw, 33vw'); ?>
                            >
                            <span class="efo-image-zoom-hint"><i class="fa-solid fa-magnifying-glass-plus" aria-hidden="true"></i> Perbesar foto</span>
                        </button>
                        <figcaption><?= e($galleryCaption !== '' ? $galleryCaption : 'Suasana gerai EFO'); ?></figcaption>
                    </figure>
                <?php endforeach; ?>
            </div>
        </div>
    </section>
    <?php endif; ?>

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

<?php if ($efoGalleryItems): ?>
    <dialog class="efo-lightbox" data-efo-lightbox aria-labelledby="efo-lightbox-caption">
        <div class="efo-lightbox-panel">
            <button type="button" class="efo-lightbox-close" data-efo-lightbox-close aria-label="Tutup foto">
                <i class="fa-solid fa-xmark" aria-hidden="true"></i>
            </button>
            <?php if (count($efoGalleryItems) > 1): ?>
                <button type="button" class="efo-lightbox-nav efo-lightbox-prev" data-efo-lightbox-prev aria-label="Foto sebelumnya">
                    <i class="fa-solid fa-chevron-left" aria-hidden="true"></i>
                </button>
            <?php endif; ?>
            <figure class="efo-lightbox-figure">
                <img data-efo-lightbox-image alt="">
                <figcaption id="efo-lightbox-caption" data-efo-lightbox-caption></figcaption>
            </figure>
            <?php if (count($efoGalleryItems) > 1): ?>
                <button type="button" class="efo-lightbox-nav efo-lightbox-next" data-efo-lightbox-next aria-label="Foto berikutnya">
                    <i class="fa-solid fa-chevron-right" aria-hidden="true"></i>
                </button>
            <?php endif; ?>
            <div class="efo-lightbox-counter" data-efo-lightbox-counter></div>
        </div>
    </dialog>
<?php endif; ?>

<script>
(function () {
    var carousel = document.querySelector('[data-efo-slideshow]');
    if (carousel) {
        var slides = Array.from(carousel.querySelectorAll('[data-efo-slide]'));
        var dots = Array.from(carousel.querySelectorAll('[data-efo-slide-to]'));
        var previousButton = carousel.querySelector('[data-efo-slide-prev]');
        var nextButton = carousel.querySelector('[data-efo-slide-next]');
        var pauseButton = carousel.querySelector('[data-efo-slide-toggle]');
        var currentSlide = 0;
        var timer = null;
        var manuallyPaused = window.matchMedia('(prefers-reduced-motion: reduce)').matches;
        var pointerInside = false;
        var focusInside = false;

        function showSlide(index) {
            currentSlide = (index + slides.length) % slides.length;
            slides.forEach(function (slide, slideIndex) {
                slide.hidden = slideIndex !== currentSlide;
            });
            dots.forEach(function (dot, dotIndex) {
                if (dotIndex === currentSlide) {
                    dot.classList.add('is-active');
                    dot.setAttribute('aria-current', 'true');
                } else {
                    dot.classList.remove('is-active');
                    dot.removeAttribute('aria-current');
                }
            });
        }

        function stopSlideshow() {
            if (timer !== null) {
                window.clearInterval(timer);
                timer = null;
            }
        }

        function startSlideshow() {
            stopSlideshow();
            if (slides.length < 2 || manuallyPaused || pointerInside || focusInside || document.hidden) {
                return;
            }
            timer = window.setInterval(function () {
                showSlide(currentSlide + 1);
            }, 5500);
        }

        function syncPauseButton() {
            if (!pauseButton) return;
            pauseButton.setAttribute('aria-pressed', manuallyPaused ? 'true' : 'false');
            pauseButton.setAttribute('aria-label', manuallyPaused ? 'Putar slideshow' : 'Jeda slideshow');
            pauseButton.innerHTML = manuallyPaused
                ? '<i class="fa-solid fa-play" aria-hidden="true"></i>'
                : '<i class="fa-solid fa-pause" aria-hidden="true"></i>';
        }

        if (slides.length > 1) {
            if (previousButton) {
                previousButton.addEventListener('click', function () {
                    showSlide(currentSlide - 1);
                    startSlideshow();
                });
            }
            if (nextButton) {
                nextButton.addEventListener('click', function () {
                    showSlide(currentSlide + 1);
                    startSlideshow();
                });
            }
            dots.forEach(function (dot) {
                dot.addEventListener('click', function () {
                    showSlide(Number(dot.getAttribute('data-efo-slide-to')) || 0);
                    startSlideshow();
                });
            });
            if (pauseButton) {
                pauseButton.addEventListener('click', function () {
                    manuallyPaused = !manuallyPaused;
                    syncPauseButton();
                    startSlideshow();
                });
            }
            carousel.addEventListener('mouseenter', function () {
                pointerInside = true;
                stopSlideshow();
            });
            carousel.addEventListener('mouseleave', function () {
                pointerInside = false;
                startSlideshow();
            });
            carousel.addEventListener('focusin', function () {
                focusInside = true;
                stopSlideshow();
            });
            carousel.addEventListener('focusout', function () {
                window.setTimeout(function () {
                    focusInside = carousel.contains(document.activeElement);
                    startSlideshow();
                }, 0);
            });
            document.addEventListener('visibilitychange', startSlideshow);
            syncPauseButton();
            startSlideshow();
        }
    }

    var lightbox = document.querySelector('[data-efo-lightbox]');
    if (!lightbox) return;

    var galleryTriggers = Array.from(document.querySelectorAll('.efo-gallery-card [data-efo-image-index]'));
    var lightboxImage = lightbox.querySelector('[data-efo-lightbox-image]');
    var lightboxCaption = lightbox.querySelector('[data-efo-lightbox-caption]');
    var lightboxCounter = lightbox.querySelector('[data-efo-lightbox-counter]');
    var currentImage = 0;

    function showLightboxImage(index) {
        if (!galleryTriggers.length) return;
        currentImage = (index + galleryTriggers.length) % galleryTriggers.length;
        var trigger = galleryTriggers[currentImage];
        var image = trigger.querySelector('img');
        var caption = trigger.closest('figure').querySelector('figcaption');
        lightboxImage.src = trigger.getAttribute('data-efo-full-src') || image.currentSrc || image.src;
        lightboxImage.alt = image.alt;
        lightboxCaption.textContent = caption ? caption.textContent.trim() : image.alt;
        lightboxCounter.textContent = (currentImage + 1) + ' / ' + galleryTriggers.length;
    }

    document.addEventListener('click', function (event) {
        var target = event.target;
        var trigger = target instanceof Element ? target.closest('[data-efo-open-image]') : null;
        if (!trigger) return;

        var index = Number(trigger.getAttribute('data-efo-image-index'));
        showLightboxImage(Number.isInteger(index) ? index : 0);
        if (typeof lightbox.showModal === 'function') {
            lightbox.showModal();
        }
    });

    var closeButton = lightbox.querySelector('[data-efo-lightbox-close]');
    var previousImageButton = lightbox.querySelector('[data-efo-lightbox-prev]');
    var nextImageButton = lightbox.querySelector('[data-efo-lightbox-next]');

    if (closeButton) {
        closeButton.addEventListener('click', function () {
            lightbox.close();
        });
    }
    if (previousImageButton) {
        previousImageButton.addEventListener('click', function () {
            showLightboxImage(currentImage - 1);
        });
    }
    if (nextImageButton) {
        nextImageButton.addEventListener('click', function () {
            showLightboxImage(currentImage + 1);
        });
    }
    lightbox.addEventListener('click', function (event) {
        if (event.target === lightbox) {
            lightbox.close();
        }
    });
    document.addEventListener('keydown', function (event) {
        if (!lightbox.open) return;
        if (event.key === 'Escape') {
            event.preventDefault();
            lightbox.close();
        } else if (event.key === 'ArrowLeft') {
            showLightboxImage(currentImage - 1);
        } else if (event.key === 'ArrowRight') {
            showLightboxImage(currentImage + 1);
        }
    });
})();
</script>

<?php require_once __DIR__ . '/includes/footer.php'; ?>
