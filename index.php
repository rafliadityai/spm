<?php
// =========================================================
// index.php
// LOKASI : starparts/index.php
// Landing Page Utama PT Star Parts Motor
// =========================================================

declare(strict_types=1);

require_once __DIR__ . '/config.php';
require_once __DIR__ . '/includes/functions.php';
require_once __DIR__ . '/includes/ecommerce.php';
require_once __DIR__ . '/includes/marketplace.php';
require_once __DIR__ . '/includes/fdr_fitment.php';

$homeMotorVehicles = spm_fdr_recommendation_vehicles();
$homeMotorBrandsMap = [];
foreach ($homeMotorVehicles as $homeVehicle) {
    $homeBrand = trim((string)($homeVehicle['make'] ?? ''));
    if ($homeBrand !== '') $homeMotorBrandsMap[$homeBrand] = true;
}
$homeMotorBrands = array_keys($homeMotorBrandsMap);
sort($homeMotorBrands, SORT_NATURAL | SORT_FLAG_CASE);


/*
|--------------------------------------------------------------------------
| PAGE META
|--------------------------------------------------------------------------
*/

$pageTitle = get_setting('home_page_title', get_setting('meta_title', 'PT Star Parts Motor | Distributor Produk Otomotif'));
$pageDescription = get_setting('home_page_description', get_setting('meta_description', 'Distributor dan partner distribusi produk otomotif berkualitas.'));
$pageImage = trim((string)get_setting('home_og_image', get_setting('site_logo', '')));
if ($pageImage === '') { $pageImage = 'uploads/general/gedung-star-parts-motor.webp'; }
$pageCanonicalUrl = site_url();
$bodyClass = 'home-page';
$retailPartnerWhatsappMessage = 'Halo Starparts Motor, saya ingin bermitra sebagai Retail/Toko. Mohon informasi mengenai harga khusus dan persyaratan kemitraan.';
$retailPartnerWhatsappLink = function_exists('get_whatsapp_link')
    ? get_whatsapp_link($retailPartnerWhatsappMessage)
    : '#';
$retailPartnerWhatsappAvailable = $retailPartnerWhatsappLink !== '#';
if (!$retailPartnerWhatsappAvailable) {
    $retailPartnerWhatsappLink = site_url('contact.php');
}


/*
|--------------------------------------------------------------------------
| BASIC SITE DATA
|--------------------------------------------------------------------------
*/

$siteName = trim(
    (string) get_setting(
        'site_name',
        'PT Star Parts Motor'
    )
);
if ($siteName === '') { $siteName = 'PT Star Parts Motor'; }

$siteDescription = trim(
    (string) get_setting(
        'site_description',
        'PT Star Parts Motor menghadirkan informasi produk otomotif dan layanan distribusi untuk kebutuhan retail, dealer, serta mitra bisnis.'
    )
);
if ($siteDescription === '') { $siteDescription = 'PT Star Parts Motor menghadirkan informasi produk otomotif dan layanan distribusi untuk kebutuhan retail, dealer, serta mitra bisnis.'; }

$phone = trim(
    (string) get_setting(
        'phone_primary',
        ''
    )
);

$whatsapp = trim(
    (string) get_setting(
        'whatsapp',
        ''
    )
);

$globalCtaPrefix = trim((string) get_setting('cta_title_prefix', 'Siap Menjadi'));
$globalCtaHighlight = trim((string) get_setting('cta_title_highlight', 'Mitra Star Parts Motor?'));
$globalCtaText = trim((string) get_setting('cta_text', 'Mari bangun kerja sama jangka panjang dan tumbuh bersama dalam industri otomotif.'));
$globalCtaWhatsappText = trim((string) get_setting('cta_whatsapp_text', 'Hubungi via WhatsApp'));
$globalCtaButtonText = trim((string) get_setting('cta_button_text', 'Hubungi Kami'));
$globalCtaButtonUrl = trim((string) get_setting('cta_button_url', 'contact.php'));

$email = trim(
    (string) get_setting(
        'email',
        ''
    )
);

$address = trim(
    (string) get_setting(
        'address',
        ''
    )
);

$aboutTitle = trim(
    (string) get_setting(
        'about_title',
        'Mitra Distribusi Otomotif untuk Kebutuhan Bisnis Anda'
    )
);
if ($aboutTitle === '') { $aboutTitle = 'Mitra Distribusi Otomotif untuk Kebutuhan Bisnis Anda'; }

$aboutContent = trim(
    (string) get_setting(
        'about_content',
        ''
    )
);

$aboutImage = trim(
    (string) get_setting(
        'about_image',
        ''
    )
);
if ($aboutImage === '') { $aboutImage = 'uploads/general/gedung-star-parts-motor.webp'; }

$heroTitle = trim(
    (string) get_setting(
        'hero_title',
        'Solusi Distribusi Produk Otomotif yang Andal'
    )
);
if ($heroTitle === '') { $heroTitle = 'Solusi Distribusi Produk Otomotif yang Andal'; }

$heroSubtitle = trim(
    (string) get_setting(
        'hero_subtitle',
        'Jelajahi pilihan produk ban dan kebutuhan otomotif dari brand pilihan. Tim kami siap membantu informasi produk dan peluang kerja sama.'
    )
);
if ($heroSubtitle === '') { $heroSubtitle = 'Jelajahi pilihan produk ban dan kebutuhan otomotif dari brand pilihan. Tim kami siap membantu informasi produk dan peluang kerja sama.'; }

$heroButtonText = trim(
    (string) get_setting(
        'hero_button_text',
        'Jelajahi Produk'
    )
);
if ($heroButtonText === '') { $heroButtonText = 'Jelajahi Produk'; }

$heroButtonUrl = trim(
    (string) get_setting(
        'hero_button_url',
        'products.php'
    )
);

$vision = trim(
    (string) get_setting(
        'vision',
        ''
    )
);

$mission = trim(
    (string) get_setting(
        'mission',
        ''
    )
);


/*
|--------------------------------------------------------------------------
| WHATSAPP LINK
|--------------------------------------------------------------------------
*/

$whatsappNumber = '';

if ($whatsapp !== '') {

    $whatsappNumber = preg_replace(
        '/[^0-9]/',
        '',
        $whatsapp
    );

    if (
        str_starts_with(
            $whatsappNumber,
            '0'
        )
    ) {

        $whatsappNumber =
            '62' .
            substr(
                $whatsappNumber,
                1
            );
    }
}

$whatsappLink = '#';

if ($whatsappNumber !== '') {

    $whatsappLink =
        'https://wa.me/' .
        $whatsappNumber .
        '?text=' .
        rawurlencode(
            get_whatsapp_message()
        );
}


/*
|--------------------------------------------------------------------------
| HERO BANNERS
|--------------------------------------------------------------------------
*/

$banners = [];

/*
|--------------------------------------------------------------------------
| FDR PROMO SLIDES (asset lokal dari folder gambar slide)
|--------------------------------------------------------------------------
| Gambar banner sudah memuat teks dan tombol Read More. Seluruh banner
| dibuat sebagai tautan ke detail produk yang sesuai agar area tombol
| pada gambar tetap dapat diklik tanpa menambahkan elemen yang mengubah
| desain asli banner.
*/
$fdrPromoSlides = [
    ['image' => 'gambar slide/1.png', 'name' => 'Sport XR Evo', 'slug' => 'sport-xr-evo'],
    ['image' => 'gambar slide/2.png', 'name' => 'Blaze MP Tourer', 'slug' => 'blaze-mp-tourer'],
    ['image' => 'gambar slide/3.png', 'name' => 'Blaze MP Road', 'slug' => 'blaze-mp-road'],
    ['image' => 'gambar slide/4.png', 'name' => 'Velogrip', 'slug' => 'velogrip'],
    ['image' => 'gambar slide/5.png', 'name' => 'Blaze MP Road', 'slug' => 'blaze-mp-road'],
    ['image' => 'gambar slide/6.png', 'name' => 'Blaze MP Road', 'slug' => 'blaze-mp-road'],
];
$fdrPromoSlides = array_values(array_filter(
    $fdrPromoSlides,
    static fn(array $slide): bool => is_file(__DIR__ . '/' . $slide['image'])
));
/* Reverse the DOM list so reverse-direction autoplay still follows 1.png -> 6.png. */
$fdrPromoSlidesForRender = array_reverse($fdrPromoSlides);

try {

    $bannerStmt = $pdo->query(
        "SELECT
            id,
            title,
            subtitle,
            button_text,
            button_url,
            image,
            image_alt,
            video,
            banner_mode,
            bundle_id,
            sort_order
         FROM banners
         WHERE is_active = 1
           AND placement = 'home'
         ORDER BY sort_order ASC, id DESC"
    );

    $banners =
        $bannerStmt->fetchAll();
    if ($pageImage === '') {
        foreach ($banners as $bannerCandidate) {
            $candidateImage = trim((string)($bannerCandidate['image'] ?? ''));
            if ($candidateImage !== '') { $pageImage = $candidateImage; break; }
        }
    }

} catch (Throwable $e) {

    $banners = [];
}

$catalogTopBanners = [];
try {
    $catalogBannerStmt = $pdo->prepare(
        "SELECT id, title, subtitle, button_text, button_url, image, image_alt, image_link, video
         FROM banners
         WHERE is_active = 1
           AND placement IN ('catalog_top', 'catalog_bottom')
         ORDER BY sort_order ASC, id DESC"
    );
    $catalogBannerStmt->execute();
    $catalogTopBanners = $catalogBannerStmt->fetchAll(PDO::FETCH_ASSOC);
} catch (Throwable $e) {
    $catalogTopBanners = [];
}


/*
|--------------------------------------------------------------------------
| PRODUCT DATA
|--------------------------------------------------------------------------
*/

$featuredProducts = [];
$featuredPricedVariantsByProduct = [];

try {
    /*
     * Homepage hanya menampilkan produk yang benar-benar memiliki
     * minimal satu varian aktif dengan harga retail di atas nol.
     * Produk unggulan tanpa harga sengaja dilewati, lalu produk aktif
     * lain yang memiliki harga dapat mengisi slot etalase.
     */
    if (function_exists('spm_ecom_tables_ready') && spm_ecom_tables_ready()
        && function_exists('spm_ecom_table_columns')
        && function_exists('spm_ecom_price_select_sql')) {
        $homeVariantColumns = spm_ecom_table_columns('spm_ecom_variants');
        $homePriceSql = spm_ecom_price_select_sql($homeVariantColumns, 'v', 'retail_price_ex_vat', 'retail_price');
        if ($homePriceSql !== 'NULL') {
            $homeProductStmt = $pdo->query(
                "SELECT p.*, c.name AS category_name, c.slug AS category_slug
                 FROM products p
                 LEFT JOIN product_categories c ON c.id=p.category_id
                 WHERE p.is_active=1
                   AND EXISTS (
                     SELECT 1 FROM spm_ecom_variants v
                     WHERE v.product_id=p.id AND v.is_active=1
                       AND v.sap_item_code IS NOT NULL AND TRIM(v.sap_item_code)<>''
                       AND ({$homePriceSql})>0
                   )
                 ORDER BY p.is_featured DESC, p.sort_order ASC, p.id DESC
                 LIMIT 4"
            );
            $featuredProducts = $homeProductStmt->fetchAll(PDO::FETCH_ASSOC) ?: [];
            foreach ($featuredProducts as $homePricedProduct) {
                $homeProductId = (int)($homePricedProduct['id'] ?? 0);
                if ($homeProductId <= 0 || !function_exists('spm_ecom_product_variants')) continue;
                $homeVariants = array_values(array_filter(
                    spm_ecom_product_variants($homeProductId),
                    static fn(array $variant): bool => is_numeric($variant['retail_price'] ?? null) && (float)$variant['retail_price'] > 0
                ));
                usort($homeVariants, static fn(array $a, array $b): int => ((float)$a['retail_price']) <=> ((float)$b['retail_price']));
                if ($homeVariants) $featuredPricedVariantsByProduct[$homeProductId] = $homeVariants;
            }
            $featuredProducts = array_values(array_filter(
                $featuredProducts,
                static fn(array $product): bool => !empty($featuredPricedVariantsByProduct[(int)($product['id'] ?? 0)])
            ));
        }
    }
} catch (Throwable $e) {
    $featuredProducts = [];
    $featuredPricedVariantsByProduct = [];
}

$featuredReviewSummaries = [];
try {
    $featuredReviewSummaries = spm_marketplace_review_summary(array_map(
        static fn(array $row): int => (int)($row['id'] ?? 0),
        is_array($featuredProducts) ? $featuredProducts : []
    ));
} catch (Throwable $e) {
    $featuredReviewSummaries = [];
}


/*
|--------------------------------------------------------------------------
| CATEGORY DATA
|--------------------------------------------------------------------------
*/

$categories = [];

try {

    $categories =
        get_categories(true);

} catch (Throwable $e) {

    $categories = [];
}

$displayCategories = $categories;
if (empty($displayCategories)) {
    $displayCategories = [
        [
            'name' => 'Ban Motor FDR',
            'slug' => 'ban-motor-fdr',
            'description' => 'Jelajahi materi katalog ban FDR dan tanyakan tipe serta ukuran yang sesuai kebutuhan.',
            'image' => 'uploads/general/display-ban-fdr.webp',
            'href' => 'products.php#catalog'
        ],
        [
            'name' => 'Penerangan Otomotif',
            'slug' => 'penerangan-otomotif',
            'description' => 'Informasi produk penerangan otomotif dari materi brand OSRAM yang disediakan.',
            'image' => 'uploads/general/osram-category-tile.webp',
            'href' => 'contact.php'
        ],
        [
            'name' => 'Katalog FDR 2026',
            'slug' => 'katalog-fdr-2026',
            'description' => 'Buka katalog visual untuk melihat lini produk dan ukuran yang tercantum di materi FDR 2026.',
            'image' => 'uploads/general/katalog-fdr-2026-card.webp',
            'href' => 'products.php#catalog'
        ]
    ];
}

// Hide duplicate shortcuts requested by the store owner while retaining the
// canonical FDR Tire and OSRAM category tiles.
$displayCategories = array_values(array_filter($displayCategories, static function (array $category): bool {
    $slug = strtolower(trim((string)($category['slug'] ?? '')));
    $name = strtolower(trim((string)($category['name'] ?? '')));
    $hiddenSlugs = ['ban-motor-fdr', 'lampu-osram', 'lampu_osram'];
    $hiddenNames = ['ban motor fdr', 'lampu osram'];
    return !in_array($slug, $hiddenSlugs, true) && !in_array($name, $hiddenNames, true);
}));

// Marketplace storefront modules: home category shortcuts, clickable secondary banners,
// active flash sale, bundles and curated collections. Legacy homepage content remains intact.
$homeSecondaryBanners = [];
try {
    $st = $pdo->query("SELECT id,title,subtitle,button_text,button_url,image,image_alt,image_link FROM banners WHERE is_active=1 AND placement='home_secondary' ORDER BY sort_order ASC,id DESC LIMIT 4");
    $homeSecondaryBanners = $st->fetchAll(PDO::FETCH_ASSOC) ?: [];
} catch (Throwable $e) { $homeSecondaryBanners = []; }
$homeBundles = [];
try {
    if (spm_marketplace_table_ready('spm_marketplace_bundles')) {
        $marketplaceNow = spm_marketplace_now();
        $bundleStmt = $pdo->prepare("SELECT id,title,subtitle,image,button_text,discount_type,discount_value FROM spm_marketplace_bundles WHERE is_active=1 AND (starts_at IS NULL OR starts_at<=?) AND (ends_at IS NULL OR ends_at>=?) ORDER BY sort_order ASC,id DESC LIMIT 4");
        $bundleStmt->execute([$marketplaceNow,$marketplaceNow]);
        $homeBundles = $bundleStmt->fetchAll(PDO::FETCH_ASSOC) ?: [];
    }
} catch (Throwable $e) { $homeBundles = []; }
$homeFlashSale = spm_marketplace_active_flash_sale();
$homeFlashItems = $homeFlashSale ? spm_marketplace_flash_sale_products((int)$homeFlashSale['id'], 8) : [];
$homeFlashItems = array_values(array_filter(
    $homeFlashItems,
    static fn(array $item): bool => is_numeric($item['retail_price'] ?? null) && (float)$item['retail_price'] > 0
));
$homeFlashReviewSummaries = $homeFlashItems
    ? spm_marketplace_review_summary(array_map(static fn(array $item): int => (int)($item['product_id'] ?? 0), $homeFlashItems))
    : [];
if (!$homeFlashItems) $homeFlashSale = null;
$homeCollections = spm_marketplace_active_collections(8);

/*
|--------------------------------------------------------------------------
| BRAND DATA
|--------------------------------------------------------------------------
*/

$brands = [];

try {

    $brands =
        get_brands(true);

} catch (Throwable $e) {

    $brands = [];
}

$displayBrands = $brands;
if (empty($displayBrands)) {
    $displayBrands = [
        [
            'name' => 'FDR Tire',
            'logo' => 'uploads/general/fdr-tire-logo.webp',
            'description' => 'Materi katalog ban motor FDR 2026 yang disediakan.',
            'website_url' => site_url('products.php#catalog')
        ],
        [
            'name' => 'OSRAM',
            'logo' => 'uploads/general/logo-osram.png',
            'description' => 'Materi logo OSRAM yang disertakan untuk informasi produk penerangan otomotif.',
            'website_url' => site_url('contact.php')
        ]
    ];
}


/*
|--------------------------------------------------------------------------
| POST DATA
|--------------------------------------------------------------------------
*/

$latestPosts = [];

try {

    $latestPosts =
        get_posts(3);

} catch (Throwable $e) {

    $latestPosts = [];
}


/*
|--------------------------------------------------------------------------
| COMPANY STATS
|--------------------------------------------------------------------------
*/

$companyStats = [];

try {

    $companyStats =
        get_company_stats();

    // Content Center can update the displayed numbers while the existing
    // company_stats table remains the source for labels/order/icons.
    $statSettingKeys = [
        'stat_years',
        'stat_partners',
        'stat_products',
        'stat_regions',
    ];
    foreach ($statSettingKeys as $statIndex => $statKey) {
        $statOverride = trim((string) get_setting($statKey, ''));
        if ($statOverride !== '' && isset($companyStats[$statIndex])) {
            $companyStats[$statIndex]['number_value'] = $statOverride;
        }
    }

} catch (Throwable $e) {

    $companyStats = [];
}


/*
|--------------------------------------------------------------------------
| LOCATIONS
|--------------------------------------------------------------------------
*/

$locations = [];

try {

    $locations =
        get_locations(true);

} catch (Throwable $e) {

    $locations = [];
}


/*
|--------------------------------------------------------------------------
| COMPANY LOGO
|--------------------------------------------------------------------------
*/

$siteLogo =
    trim(
        (string) get_setting(
            'site_logo',
            ''
        )
    );
if ($siteLogo === '') { $siteLogo = 'uploads/general/star-parts-motor-logo.png'; }

$siteLogoUrl =
    $siteLogo !== ''
        ? media_url($siteLogo)
        : '';


/*
|--------------------------------------------------------------------------
| ABOUT IMAGE
|--------------------------------------------------------------------------
*/

$aboutImageIsCompanyLogo = preg_match('/(?:star[-_ ]?parts[-_ ]?motor[-_ ]?logo|site[-_ ]?logo)/i', basename($aboutImage)) === 1;
$aboutImageUrl = (!$aboutImageIsCompanyLogo && $aboutImage !== '')
    ? media_url($aboutImage)
    : '';


/*
|--------------------------------------------------------------------------
| SOCIAL MEDIA
|--------------------------------------------------------------------------
*/

$instagramUrl = trim(
    (string) get_setting(
        'instagram_url',
        ''
    )
);

$facebookUrl = trim(
    (string) get_setting(
        'facebook_url',
        ''
    )
);

$youtubeUrl = trim(
    (string) get_setting(
        'youtube_url',
        ''
    )
);

$tiktokUrl = trim(
    (string) get_setting(
        'tiktok_url',
        ''
    )
);


/*
|--------------------------------------------------------------------------
| EXTRA HEAD
|--------------------------------------------------------------------------
*/

$extraHead = '
<meta name="description" content="' .
    e($pageDescription) .
    '">
';


/*
|--------------------------------------------------------------------------
| HEADER
|--------------------------------------------------------------------------
*/

require_once __DIR__ . '/includes/header.php';


/*
|--------------------------------------------------------------------------
| NAVBAR
|--------------------------------------------------------------------------
*/

require_once __DIR__ . '/includes/navbar.php';

?>


<!-- =======================================================
     MAIN CONTENT
======================================================== -->

<main id="main-content">


<!-- =======================================================
     HERO
======================================================== -->

<section
    id="home"
    class="hero<?= empty($banners) && !empty($fdrPromoSlides) ? ' fdr-promo-hero' : ''; ?>"
>

    <?php if (!empty($banners)): ?>

        <div
            class="swiper hero-slider hero-swiper"
            data-autoplay-delay="4500"
            data-autoplay-direction="forward"
            aria-label="Banner Utama PT Star Parts Motor"
        >

            <div class="swiper-wrapper">

                <?php foreach (
                    $banners
                    as $index => $banner
                ): ?>

                    <?php

                    $bannerTitle =
                        trim(
                            (string)
                            (
                                $banner['title']
                                ?? ''
                            )
                        );

                    $bannerSubtitle =
                        trim(
                            (string)
                            (
                                $banner['subtitle']
                                ?? ''
                            )
                        );

                    $bannerButtonText =
                        trim(
                            (string)
                            (
                                $banner['button_text']
                                ?? ''
                            )
                        );

                    $bannerButtonUrl =
                        trim(
                            (string)
                            (
                                $banner['button_url']
                                ?? ''
                            )
                        );

                    $bannerCtaBundleId = 0;
                    if (($banner['banner_mode'] ?? 'interactive') === 'interactive' && (int)($banner['bundle_id'] ?? 0) > 0) {
                        $bannerCtaBundleId = (int)$banner['bundle_id'];
                        $bannerButtonUrl = '';
                    }

                    $bannerImage =
                        trim(
                            (string)
                            (
                                $banner['image']
                                ?? ''
                            )
                        );

                    $bannerVideo =
                        trim(
                            (string)
                            (
                                $banner['video']
                                ?? ''
                            )
                        );
                    if ($bannerImage === '' && $bannerVideo === '') {
                        $bannerImage = 'uploads/general/gedung-star-parts-motor.webp';
                    }

                    $bannerImageUrl =
                        $bannerImage !== ''
                            ? media_url(
                                $bannerImage
                            )
                            : '';

                    $bannerImageDimensions =
                        $bannerImage !== ''
                            ? get_image_dimensions($bannerImage)
                            : ['width'=>null,'height'=>null,'ratio'=>null];

                    $bannerFitClass = '';
                    if (!empty($bannerImageDimensions['ratio']) && ($bannerImageDimensions['ratio'] < 1.15 || $bannerImageDimensions['ratio'] > 2.60)) {
                        $bannerFitClass = ' hero-image-contain';
                    }
                    if (str_contains($bannerImage, 'starparts-hero-')) {
                        $bannerFitClass = '';
                    }

                    // Slide hero model membuka daftar rekomendasi sesuai motor pada banner.
                    $bannerVehicleId = '';
                    if (str_contains($bannerImage, 'starparts-hero-scoopy')) {
                        $bannerVehicleId = 'honda_scoopy';
                    } elseif (str_contains($bannerImage, 'starparts-hero-nmax')) {
                        $bannerVehicleId = 'yamaha_nmax_155';
                    } elseif (str_contains($bannerImage, 'starparts-hero-beat')) {
                        $bannerVehicleId = 'honda_beat_110';
                    }
                    if ($bannerVehicleId !== '') {
                        $bannerCtaBundleId = 0;
                        if ($bannerButtonText === '') $bannerButtonText = 'Belanja Sekarang';
                    }

                    $bannerVideoUrl =
                        $bannerVideo !== ''
                            ? media_url(
                                $bannerVideo
                            )
                            : '';

                    ?>

                    <div
                        class="swiper-slide<?= str_contains($bannerImage, 'starparts-hero-') ? ' spm-hero-model-slide' : ''; ?>"
                    >

                        <div class="hero-media<?= e($bannerFitClass); ?>">

                            <?php if (
                                $bannerVideoUrl !== ''
                            ): ?>

                                <video
                                    autoplay
                                    muted
                                    loop
                                    playsinline
                                    preload="<?= $index === 0 ? 'auto' : 'metadata'; ?>"
                                >

                                    <source
                                        src="<?= e(
                                            $bannerVideoUrl
                                        ); ?>"
                                        type="video/mp4"
                                    >

                                </video>

                            <?php elseif (
                                $bannerImageUrl !== ''
                            ): ?>

                                <img src="<?= e($bannerImageUrl); ?>" <?= media_image_attrs($bannerImage, trim((string)($banner['image_alt'] ?? '')) !== '' ? trim((string)$banner['image_alt']) : ($bannerTitle ?: $siteName), null, $index > 0 ? 'lazy' : 'eager', $index === 0, '100vw'); ?>>

                            <?php endif; ?>

                            <div
                                class="hero-overlay"
                            ></div>

                        </div>


                        <?php if ($bannerTitle !== '' || $bannerSubtitle !== '' || $bannerButtonText !== ''): ?>
                            <div
                                class="hero-container container"
                            >

                                <div
                                    class="hero-content"
                                >

<?php $heroHeadingTag = ($index === 0) ? 'h1' : 'h2'; ?>
                                    <?php if (str_contains($bannerImage, 'starparts-hero-')): ?>
                                        <img class="spm-hero-fdr-logo" src="<?= e(media_url('uploads/general/fdr-tire-logo-white.webp')); ?>" alt="FDR" loading="eager" decoding="async">
                                    <?php endif; ?>
                                    <?php if ($bannerTitle !== ''): ?>
                                        <<?= $heroHeadingTag; ?>
                                            class="hero-title"
                                            data-aos="fade-up"
                                            data-aos-delay="100"
                                        >
                                            <?= nl2br(e($bannerTitle)); ?>
                                        </<?= $heroHeadingTag; ?>>
                                    <?php endif; ?>


                                    <?php if (
                                        $bannerSubtitle !== ''
                                    ): ?>

                                        <p
                                            class="hero-description"
                                            data-aos="fade-up"
                                            data-aos-delay="200"
                                        >

                                            <?= nl2br(
                                                e(
                                                    $bannerSubtitle
                                                )
                                            ); ?>

                                        </p>

                                    <?php endif; ?>


                                    <div
                                        class="hero-actions"
                                        data-aos="fade-up"
                                        data-aos-delay="300"
                                    >

                                        <?php
                                        $bannerFinalUrl = '';
                                        $bannerIsExternal = false;
                                        if ($bannerButtonUrl !== '') {
                                            $bannerIsExternal = (bool) preg_match('~^https?://~i', $bannerButtonUrl);
                                            $bannerFinalUrl = $bannerIsExternal ? $bannerButtonUrl : base_url(ltrim($bannerButtonUrl, '/'));
                                        } elseif ($bannerButtonText !== '') {
                                            $bannerFinalUrl = base_url('products.php');
                                        }
                                        if ($bannerVehicleId !== '') {
                                            $bannerFinalUrl = site_url('rekomendasi-ban.php?vehicle_id=' . rawurlencode($bannerVehicleId));
                                            $bannerIsExternal = false;
                                        }
                                        ?>

                                        <?php if ($bannerButtonText !== ''): ?>
                                            <?php if ($bannerCtaBundleId > 0): ?>
                                                <form method="post" action="<?= e(site_url('cart.php')); ?>" class="spm-hero-bundle-cta-form">
                                                    <?= csrf_input(); ?>
                                                    <input type="hidden" name="action" value="add_bundle">
                                                    <input type="hidden" name="bundle_id" value="<?= $bannerCtaBundleId; ?>">
                                                    <button type="submit" class="btn btn-primary hero-btn-custom">
                                                        <?= e($bannerButtonText); ?> <i class="fa-solid fa-arrow-right" aria-hidden="true"></i>
                                                    </button>
                                                </form>
                                            <?php else: ?>
                                                <a href="<?= e($bannerFinalUrl !== '' ? $bannerFinalUrl : base_url('products.php')); ?>" class="btn btn-primary hero-btn-custom" <?= $bannerIsExternal ? 'target="_blank" rel="noopener noreferrer"' : ''; ?>>
                                                    <?= e($bannerButtonText); ?> <i class="fa-solid fa-arrow-right" aria-hidden="true"></i>
                                                </a>
                                            <?php endif; ?>
                                        <?php endif; ?>

                                    </div>

                                </div>

                            </div>
                        <?php endif; ?>


                        <div
                            class="hero-accent"
                            aria-hidden="true"
                        ></div>

                    </div>

                <?php endforeach; ?>

            </div>


            <div
                class="swiper-button-prev"
                aria-label="Slide sebelumnya"
            ></div>

            <div
                class="swiper-button-next"
                aria-label="Slide berikutnya"
            ></div>

            <div
                class="swiper-pagination"
            ></div>

        </div>

    <?php elseif (!empty($fdrPromoSlides)): ?>

        <div
            class="swiper hero-slider hero-swiper fdr-promo-slider"
            data-autoplay-delay="4000"
            data-autoplay-direction="forward"
            data-initial-slide="<?= max(0, count($fdrPromoSlidesForRender) - 1); ?>"
            aria-label="Promosi produk ban FDR"
        >
            <div class="swiper-wrapper">
                <?php foreach ($fdrPromoSlidesForRender as $index => $slide): ?>
                    <?php
                    // Promo slide menggunakan data miliknya sendiri. Jangan
                    // memakai variabel $banner* yang hanya tersedia ketika
                    // CMS home banner sedang memiliki data aktif.
                    $promoImagePath = trim((string) ($slide['image'] ?? ''));
                    $promoProductName = trim((string) ($slide['name'] ?? 'Promosi FDR'));
                    $promoProductSlug = trim((string) ($slide['slug'] ?? ''));
                    $promoImageUrl = $promoImagePath !== '' ? media_url($promoImagePath) : '';
                    $promoProductUrl = $promoProductSlug !== ''
                        ? product_url($promoProductSlug)
                        : base_url('products.php');
                    ?>
                    <?php if ($promoImageUrl !== ''): ?>
                        <div class="swiper-slide">
                            <a
                                class="fdr-promo-slide-link"
                                href="<?= e($promoProductUrl); ?>"
                                aria-label="Lihat produk <?= e($promoProductName); ?>"
                                title="Lihat produk <?= e($promoProductName); ?>"
                            >
                                <img
                                    src="<?= e($promoImageUrl); ?>"
                                    <?= media_image_attrs(
                                        $promoImagePath,
                                        $promoProductName,
                                        null,
                                        $index > 0 ? 'lazy' : 'eager',
                                        $index === 0,
                                        '100vw'
                                    ); ?>
                                >
                            </a>
                        </div>
                    <?php endif; ?>
                <?php endforeach; ?>
            </div>

            <div class="swiper-button-prev" aria-label="Slide sebelumnya"></div>
            <div class="swiper-button-next" aria-label="Slide berikutnya"></div>
            <div class="swiper-pagination"></div>
        </div>

    <?php else: ?>


        <!-- =================================================
             DEFAULT HERO
        ================================================== -->

        <div
            class="hero-media"
        >

            <img
                src="<?= e(media_url('uploads/general/gedung-star-parts-motor.webp')); ?>"
                alt="Gedung dan area operasional PT Star Parts Motor"
                fetchpriority="high"
                decoding="async"
            >

            <div
                class="hero-overlay"
            ></div>

        </div>


        <div
            class="hero-container container"
        >

            <div
                class="hero-content"
            >

<h1
                    class="hero-title"
                    data-aos="fade-up"
                    data-aos-delay="100"
                >

                    <?= nl2br(
                        e(
                            $heroTitle
                        )
                    ); ?>

                </h1>


                <p
                    class="hero-description"
                    data-aos="fade-up"
                    data-aos-delay="200"
                >

                    <?= nl2br(
                        e(
                            $heroSubtitle
                        )
                    ); ?>

                </p>


                <div
                    class="hero-actions"
                    data-aos="fade-up"
                    data-aos-delay="300"
                >

                    <a
                        href="<?= e(
                            base_url(
                                ltrim(
                                    $heroButtonUrl,
                                    '/'
                                )
                            )
                        ); ?>"
                        class="btn btn-primary"
                    >

                        <?= e(
                            $heroButtonText
                        ); ?>

                        <i
                            class="fa-solid fa-arrow-right"
                            aria-hidden="true"
                        ></i>

                    </a>


                    <?php if (
                        $whatsappNumber !== ''
                    ): ?>

                        <a
                            href="<?= e(
                                $whatsappLink
                            ); ?>"
                            target="_blank"
                            rel="noopener noreferrer"
                            class="btn btn-white"
                        >

                            <i
                                class="fa-brands fa-whatsapp"
                                aria-hidden="true"
                            ></i>

                            Konsultasi

                        </a>

                    <?php endif; ?>

                </div>

            </div>

        </div>


        <div
            class="hero-accent"
            aria-hidden="true"
        ></div>

    <?php endif; ?>


    <div
        class="hero-scroll"
        aria-hidden="true"
    >

        <span>
            Scroll
        </span>

        <i
            class="fa-solid fa-chevron-down"
        ></i>

    </div>

</section>

<!-- Marketplace category shortcuts directly below the hero banner. -->
<section class="spm-market-category-strip" aria-label="Kategori produk Starparts">
  <div class="container spm-market-category-inner">
    <?php
    $categoryIconMap=['fdr-tire'=>'fa-circle-dot','ban-motor-fdr'=>'fa-circle-dot','lampu-osram'=>'fa-lightbulb','osram'=>'fa-lightbulb','tayori'=>'fa-gears','rakuda'=>'fa-car-battery','fdr-ultimate'=>'fa-award','fdr-champion'=>'fa-trophy','penerangan-otomotif'=>'fa-lightbulb'];
    $categoryArtMap=[
      'fdr-tire'=>'uploads/general/fdr-tire-logo-red.webp',
      'ban-motor-fdr'=>'uploads/general/fdr-tire-logo-red.webp',
      'lampu-osram'=>'uploads/general/logo-osram.webp',
      'osram'=>'uploads/general/logo-osram.webp',
      'tayori'=>'uploads/categories/tayori-cabt-nobg_20261022153733_3ad1144b--480.webp',
      'rakuda'=>'uploads/general/logo-rakuda.png',
      'fdr-ultimate'=>'uploads/categories/fdr-tire-ultimate-logo-png-seeklogo-425601_20261031132315_3f64acfd.png',
      'fdr-champion'=>'uploads/categories/logo-champion-nobg_20261031132157_e7d08db3--480.webp',
    ];
    ?>
    <?php foreach (array_slice($displayCategories,0,8) as $marketCategory): $catSlug=(string)($marketCategory['slug']??''); $catHref=(string)($marketCategory['href']??''); if($catHref==='') $catHref='products.php?category='.rawurlencode($catSlug); $catIcon=$categoryIconMap[$catSlug]??'fa-boxes-stacked'; $catImage=trim((string)($marketCategory['image']??'')); if(in_array($catSlug,['fdr-tire','ban-motor-fdr'],true)) $catImage='uploads/general/fdr-tire-logo-red.webp'; elseif($catImage==='' || (in_array($catSlug,['osram','lampu-osram'],true) && str_contains($catImage,'beta-career.starpartsmotor.com'))) $catImage=$categoryArtMap[$catSlug]??''; $catRating=spm_marketplace_category_rating_summary((int)($marketCategory['id']??0)); ?>
      <a class="spm-market-category-tile" href="<?=e(site_url(ltrim($catHref,'/')))?>">
        <span class="spm-market-category-art"><?php if($catImage!==''): ?><img src="<?=e(media_url($catImage))?>" alt="" loading="lazy" decoding="async"><?php else: ?><i class="fa-solid <?=e($catIcon)?>" aria-hidden="true"></i><?php endif; ?></span>
        <b><?=e((string)($marketCategory['name']??'Produk'))?></b>
        <?php if($catRating): ?><small>★ <?=e(number_format((float)$catRating['rating'],1,',','.'))?> · <?=number_format((int)$catRating['count'])?></small><?php endif; ?>
      </a>
    <?php endforeach; ?>
    <a class="spm-market-category-tile spm-market-category-all" href="<?=e(site_url('products.php'))?>"><span class="spm-market-category-art spm-market-category-all-art"><i class="fa-solid fa-grip" aria-hidden="true"></i></span><b>Semua Produk</b></a>
  </div>
</section>
<style>
.spm-market-category-strip{background:#fff;border-bottom:1px solid #edf0f4;padding:14px 0 16px}
.spm-market-category-inner{display:grid;grid-template-columns:repeat(8,minmax(0,1fr));gap:9px}
.spm-market-category-tile{min-width:0;display:flex;align-items:center;flex-direction:column;gap:7px;padding:8px 5px;border-radius:12px;color:#273449;text-decoration:none;text-align:center;transition:transform .16s,background .16s}
.spm-market-category-tile:hover{background:#fff6f5;transform:translateY(-2px)}
.spm-market-category-tile>span{width:48px;height:48px;display:grid;place-items:center;border-radius:15px;background:#fff2f1;border:1px solid #f8d8d5;color:#c82027;font-size:20px}
.spm-market-category-tile b{font-size:11px;line-height:1.35;font-weight:800;overflow-wrap:anywhere}.spm-market-category-tile small{font-size:9px;color:#d49a14;font-weight:800;white-space:nowrap}
@media(max-width:760px){.spm-market-category-inner{display:flex;overflow-x:auto;gap:9px;padding-bottom:4px;scroll-snap-type:x mandatory}.spm-market-category-tile{flex:0 0 92px;scroll-snap-align:start}.spm-market-category-tile>span{width:43px;height:43px}}
</style>

<!-- Smart tyre finder: a clear first action for visitors who only know their motorcycle model. -->
<section class="spm-home-finder-section" aria-labelledby="spmHomeFinderTitle">
    <div class="container spm-home-finder-inner">
        <div class="spm-home-finder-copy">
            <span class="spm-home-finder-kicker"><i class="fa-solid fa-wand-magic-sparkles"></i> SMART TYRE FINDER</span>
            <h2 id="spmHomeFinderTitle">Cari ban yang cocok untuk motor Anda</h2>
            <p>Tidak perlu hafal ukuran ban. Pilih merek dan tipe motor, lalu lihat rekomendasi FDR yang sesuai.</p>
            <a href="<?= e(site_url('rekomendasi-ban.php')); ?>" class="spm-home-finder-text-link">Lihat semua pilihan motor <i class="fa-solid fa-arrow-right"></i></a>
        </div>
        <form class="spm-home-finder-form" method="get" action="<?= e(site_url('rekomendasi-ban.php')); ?>" id="spmHomeFinderForm">
            <label for="spmHomeBikeBrand">Merek motor</label>
            <select name="brand" id="spmHomeBikeBrand" required>
                <option value="">Pilih merek motor</option>
                <?php foreach ($homeMotorBrands as $homeBrand): ?><option value="<?= e($homeBrand); ?>"><?= e($homeBrand); ?></option><?php endforeach; ?>
            </select>
            <label for="spmHomeBikeSearch">Cari tipe motor</label>
            <input type="search" id="spmHomeBikeSearch" placeholder="Contoh: Beat, Vario, NMAX..." autocomplete="off">
            <label for="spmHomeBikeModel">Tipe / model motor</label>
            <select name="vehicle_id" id="spmHomeBikeModel" required>
                <option value="">Pilih tipe motor Anda</option>
                <?php foreach ($homeMotorVehicles as $homeVehicle): ?>
                    <option value="<?= e((string)($homeVehicle['id'] ?? '')); ?>" data-brand="<?= e((string)($homeVehicle['make'] ?? '')); ?>" data-model="<?= e((string)($homeVehicle['model'] ?? '')); ?>"><?= e(trim((string)($homeVehicle['make'] ?? '') . ' ' . (string)($homeVehicle['model'] ?? ''))); ?></option>
                <?php endforeach; ?>
            </select>
            <button type="submit"><span>Cari rekomendasi ban</span><i class="fa-solid fa-arrow-right"></i></button>
            <small><i class="fa-solid fa-circle-check"></i> Gratis · Tidak perlu login</small>
        </form>
    </div>
</section>
<style>
.spm-home-finder-section{position:relative;z-index:2;padding:34px 0;background:#f5f7fa;border-bottom:1px solid #e9edf2}
.spm-home-finder-inner{display:grid;grid-template-columns:minmax(0,1fr) minmax(340px,.82fr);gap:36px;align-items:center}
.spm-home-finder-kicker{display:inline-flex;align-items:center;gap:8px;color:#c82027;font-size:10px;font-weight:900;letter-spacing:.13em}
.spm-home-finder-copy h2{max-width:560px;margin:12px 0 9px;color:#172033;font-size:clamp(25px,3vw,36px);font-weight:900;line-height:1.12;letter-spacing:-.04em}
.spm-home-finder-copy p{max-width:570px;margin:0;color:#687386;font-size:14px;line-height:1.75}
.spm-home-finder-text-link{display:inline-flex;gap:8px;align-items:center;margin-top:14px;color:#c82027;text-decoration:none;font-size:12px;font-weight:850}
.spm-home-finder-form{display:grid;grid-template-columns:1fr 1fr;gap:8px 10px;padding:20px;background:#fff;border:1px solid #e3e9f0;border-radius:16px;box-shadow:0 12px 34px rgba(19,34,55,.07)}
.spm-home-finder-form label{grid-column:1/-1;margin-top:2px;color:#344054;font-size:11px;font-weight:800}
.spm-home-finder-form select,.spm-home-finder-form input{grid-column:1/-1;width:100%;height:42px;border:1px solid #d9e0e9;border-radius:9px;background:#fff;padding:0 11px;color:#1c2738;font:inherit;font-size:13px;font-weight:500;outline-color:#c82027}
.spm-home-finder-form button{grid-column:1/-1;display:flex;align-items:center;justify-content:space-between;min-height:45px;margin-top:5px;padding:0 15px;border:0;border-radius:9px;background:#c82027;color:#fff;font-size:12px;font-weight:900;cursor:pointer}
.spm-home-finder-form button:hover{background:#a91b22}
.spm-home-finder-form small{grid-column:1/-1;color:#7a8595;font-size:10px}.spm-home-finder-form small i{color:#20945b;margin-right:5px}
@media(max-width:760px){.spm-home-finder-section{padding:26px 0}.spm-home-finder-inner{grid-template-columns:1fr;gap:18px}.spm-home-finder-form{padding:16px}.spm-home-finder-copy h2{font-size:27px}}
</style>
<script>
(function(){
 const brand=document.getElementById('spmHomeBikeBrand');
 const model=document.getElementById('spmHomeBikeModel');
 const search=document.getElementById('spmHomeBikeSearch');
 if(!brand||!model||!search)return;
 const options=Array.from(model.options).slice(1);
 function filter(){
   const q=search.value.trim().toLocaleLowerCase('id-ID');
   let first='';
   options.forEach(function(option){
     const visible=option.dataset.brand===brand.value&&(!q||(option.textContent||'').toLocaleLowerCase('id-ID').includes(q));
     option.hidden=!visible; option.disabled=!visible;
     if(visible&&!first)first=option.value;
   });
   const selected=model.options[model.selectedIndex];
   if(!selected||selected.disabled)model.value='';
   if(!model.value&&first)model.value=first;
 }
 brand.addEventListener('change',function(){model.value='';search.value='';filter();});
 search.addEventListener('input',function(){model.value='';filter();});
 filter();
})();
</script>

<!-- =======================================================
     FEATURED PRODUCTS
======================================================== -->

<section
    id="products"
    class="section section-light"
>

    <div class="container">

        <div class="section-header spm-home-products-heading" data-aos="fade-up">
            <h2 class="section-title">Produk Pilihan</h2>
            <a href="<?= e(site_url('products.php')); ?>" class="spm-home-view-all">Lihat Semua <i class="fa-solid fa-chevron-right" aria-hidden="true"></i></a>
        </div>


        <?php if (
            !empty($featuredProducts)
        ): ?>

            <div
                class="products-grid"
            >

                <?php foreach (
                    $featuredProducts
                    as $product
                ): ?>

                    <?php

                    $productId = (int)($product['id'] ?? 0);
                    $productReviewSummary = $featuredReviewSummaries[$productId] ?? null;
                    $cardPricedVariants = $featuredPricedVariantsByProduct[$productId] ?? [];

                    $productName =
                        trim(
                            (string)
                            (
                                $product['name']
                                ?? ''
                            )
                        );

                    $productSlug =
                        trim(
                            (string)
                            (
                                $product['slug']
                                ?? ''
                            )
                        );

                    $productDescription =
                        trim(
                            (string)
                            (
                                $product['short_description']
                                ?? ''
                            )
                        );

                    $productImage =
                        trim(
                            (string)
                            (
                                $product['image']
                                ?? ''
                            )
                        );

                    $categoryName =
                        trim(
                            (string)
                            (
                                $product['category_name']
                                ?? ''
                            )
                        );

                    ?>

                    <article
                        class="product-card"
                        data-aos="fade-up"
                    >

                        <a
                            href="<?= e(
                                product_url($productSlug)
                            ); ?>"
                            class="product-image"
                            aria-label="<?= e(
                                $productName
                            ); ?>"
                        >

                            <?php if (
                                $productImage !== ''
                            ): ?>

                                <img
                                    src="<?= e(
                                        media_url(
                                            $productImage
                                        )
                                    ); ?>"
                                    alt="<?= e(
                                        $productName
                                    ); ?>"
                                    loading="lazy"
                                >

                            <?php else: ?>

                                <div
                                    style="
                                        width:100%;
                                        height:100%;
                                        display:flex;
                                        align-items:center;
                                        justify-content:center;
                                        color:#999;
                                        font-size:35px;
                                    "
                                >

                                    <i
                                        class="fa-solid fa-box-open"
                                    ></i>

                                </div>

                            <?php endif; ?>


                            <?php if (
                                $categoryName !== ''
                            ): ?>

                                <span
                                    class="product-category"
                                >
                                    <?= e(
                                        $categoryName
                                    ); ?>
                                </span>

                            <?php endif; ?>

                        </a>


                        <div
                            class="product-content"
                        >

                            <h3
                                class="product-title"
                            >

                                <a
                                    href="<?= e(
                                        product_url($productSlug)
                                    ); ?>"
                                >

                                    <?= e(
                                        $productName
                                    ); ?>

                                </a>

                            </h3>

                            <?php
                            $productRatingCount = (int)($productReviewSummary['count'] ?? 0);
                            $productRatingAverage = $productRatingCount > 0 ? max(0.0, min(5.0, (float)($productReviewSummary['rating'] ?? 0))) : 0.0;
                            ?>
                            <div class="spm-home-product-rating" aria-label="<?= $productRatingCount > 0 ? e('Rating ' . number_format($productRatingAverage, 1, ',', '.') . ' dari 5') : 'Belum ada ulasan'; ?>">
                                <span class="spm-review-stars" aria-hidden="true">
                                    <?php for ($starIndex = 1; $starIndex <= 5; $starIndex++): ?>
                                        <span class="is-filled">★</span>
                                    <?php endfor; ?>
                                </span>
                                <span class="spm-review-count"><?php if ($productRatingCount > 0): ?><?= e(number_format($productRatingAverage, 1, ',', '.')); ?> · <?= number_format($productRatingCount); ?> ulasan<?php else: ?>Belum ada ulasan<?php endif; ?></span>
                            </div>
                            <div class="spm-home-product-price" data-home-product-price>
                                <span>Harga</span>
                                <strong data-home-price-value><?= !empty($cardPricedVariants) ? e(spm_ecom_money_inclusive($cardPricedVariants[0]['retail_price'])) : 'Harga belum tersedia'; ?></strong>

                            </div>

                            <?php if (
                                $productDescription !== ''
                            ): ?>

                                <p
                                    class="product-description"
                                >
                                    <?= e(
                                        excerpt(
                                            $productDescription,
                                            125
                                        )
                                    ); ?>
                                </p>

                            <?php endif; ?>


                            <div
                                class="product-meta"
                            >

                                <span>

                                    <i
                                        class="fa-solid fa-circle-check"
                                    ></i>

                                    Product Information

                                </span>

                            </div>


                            <div class="product-button spm-home-card-actions">
                                <?php if (!empty($cardPricedVariants)): ?>
                                    <form class="spm-home-card-cart" method="post" action="<?= e(site_url('cart.php')); ?>" data-home-cart-form>
                                        <?= csrf_input(); ?>
                                        <input type="hidden" name="action" value="add">
                                        <?php if (count($cardPricedVariants) > 1): ?>
                                            <label class="spm-home-variant-label" for="spmHomeVariant<?= $productId; ?>">Pilih ukuran</label>
                                            <select id="spmHomeVariant<?= $productId; ?>" name="variant_id" class="spm-home-variant-select" aria-label="Pilih ukuran <?= e($productName); ?>">
                                                <?php foreach ($cardPricedVariants as $cardVariant): ?>
                                                    <option value="<?= (int)$cardVariant['id']; ?>" data-price="<?= e(number_format((float)$cardVariant['retail_price'], 2, '.', '')); ?>" <?= (int)$cardVariant['id'] === (int)$cardPricedVariants[0]['id'] ? 'selected' : ''; ?>><?= e(trim((string)($cardVariant['variant_label'] ?? $productName))); ?></option>
                                                <?php endforeach; ?>
                                            </select>
                                        <?php else: ?>
                                            <input type="hidden" name="variant_id" value="<?= (int)$cardPricedVariants[0]['id']; ?>">
                                        <?php endif; ?>
                                        <input type="hidden" name="quantity" value="1">
                                        <button type="submit" class="btn btn-primary btn-sm"><i class="fa-solid fa-cart-plus" aria-hidden="true"></i> Masukkan Keranjang</button>
                                    </form>
                                <?php else: ?>
                                    <a href="<?= e(product_url($productSlug)); ?>" class="btn btn-outline btn-sm spm-home-card-detail">Lihat Detail Produk <i class="fa-solid fa-arrow-right" aria-hidden="true"></i></a>
                                <?php endif; ?>
                            </div>

                        </div>

                    </article>

                <?php endforeach; ?>

            </div>


            <div
                class="text-center"
                style="margin-top:35px;"
            >

                <a
                    href="<?= e(
                        base_url(
                            'products.php'
                        )
                    ); ?>"
                    class="btn btn-dark"
                >

                    Lihat Semua Produk

                    <i
                        class="fa-solid fa-arrow-right"
                    ></i>

                </a>

            </div>

        <?php else: ?>

            <div class="products-grid">
                <article class="product-card" data-aos="fade-up">
                    <a href="<?= e(base_url('products.php#catalog')); ?>" class="product-image" aria-label="Lihat katalog ban FDR">
                        <img src="<?= e(media_url('uploads/general/display-ban-fdr.webp')); ?>" alt="Display ban FDR di toko Star Parts Motor" loading="lazy">
                        <span class="product-category">BAN MOTOR</span>
                    </a>
                    <div class="product-content">
                        <h3 class="product-title">Ban Motor FDR</h3>
                        <p class="product-description">Jelajahi materi katalog FDR dan konsultasikan tipe serta ukuran yang sesuai kebutuhan Anda.</p>
                        <div class="product-button"><a href="<?= e(base_url('products.php#catalog')); ?>" class="btn btn-outline btn-sm">Lihat Katalog <i class="fa-solid fa-arrow-right"></i></a></div>
                    </div>
                </article>
                <article class="product-card" data-aos="fade-up" data-aos-delay="75">
                    <a href="<?= e(base_url('contact.php')); ?>" class="product-image" aria-label="Tanyakan produk penerangan otomotif OSRAM">
                        <img src="<?= e(media_url('uploads/general/logo-osram.png')); ?>" alt="Logo OSRAM" loading="lazy" style="object-fit:contain;padding:32px;background:#fff;">
                        <span class="product-category">PENERANGAN</span>
                    </a>
                    <div class="product-content">
                        <h3 class="product-title">Penerangan Otomotif OSRAM</h3>
                        <p class="product-description">Hubungi tim kami untuk menanyakan informasi produk penerangan otomotif dan ketersediaannya.</p>
                        <div class="product-button"><a href="<?= e(base_url('contact.php')); ?>" class="btn btn-outline btn-sm">Tanya Produk <i class="fa-solid fa-arrow-right"></i></a></div>
                    </div>
                </article>
                <article class="product-card" data-aos="fade-up" data-aos-delay="150">
                    <a href="<?= e(base_url('products.php#catalog')); ?>" class="product-image" aria-label="Buka katalog FDR 2026">
                        <img src="<?= e(media_url('uploads/general/katalog-fdr-2026-preview.webp')); ?>" alt="Pratinjau katalog FDR 2026" loading="lazy">
                        <span class="product-category">KATALOG 2026</span>
                    </a>
                    <div class="product-content">
                        <h3 class="product-title">Katalog FDR 2026</h3>
                        <p class="product-description">Buka materi katalog beresolusi penuh untuk melihat tipe dan ukuran yang tercantum.</p>
                        <div class="product-button"><a href="<?= e(base_url('uploads/general/katalog-fdr-2026.pdf')); ?>" download="Katalog-FDR-2026.pdf" class="btn btn-outline btn-sm">Unduh Katalog PDF <i class="fa-solid fa-arrow-up-right-from-square"></i></a></div>
                    </div>
                </article>
            </div>

        <?php endif; ?>

    </div>

</section>



<!-- Clickable secondary promotional banners, managed in Seller Center / Banner. -->
<?php if (!empty($homeSecondaryBanners)): ?>
<section class="spm-home-secondary-banners">
  <div class="container spm-secondary-banner-grid <?= count($homeSecondaryBanners) === 1 ? 'is-single' : ''; ?>">
<?php foreach ($homeSecondaryBanners as $secondaryBanner):
  $target=(string)($secondaryBanner['image_link']?:($secondaryBanner['button_url']??''));
  if($target==='') $target='products.php';
  $external=(bool)preg_match('~^https?://~i',$target);
  $secondaryTitle=trim((string)($secondaryBanner['title']??''));
  $secondarySubtitle=trim((string)($secondaryBanner['subtitle']??''));
  $secondaryButton=trim((string)($secondaryBanner['button_text']??''));
  $secondaryImage=trim((string)($secondaryBanner['image']??''));
?>
<a class="spm-secondary-banner" href="<?=e($external?$target:site_url(ltrim($target,'/')))?>" <?=$external?'target="_blank" rel="noopener noreferrer"':''?> aria-label="<?=e($secondaryTitle!==''?$secondaryTitle:'Promo Starparts Motor')?>">
  <?php if($secondaryImage!==''): ?><img src="<?=e(media_url($secondaryImage))?>" alt="<?=e((string)($secondaryBanner['image_alt']?:$secondaryTitle))?>" loading="lazy" decoding="async"><?php endif; ?>
  <div class="spm-secondary-banner-copy">
    <span class="spm-secondary-banner-kicker">PROMO &amp; PAKET HEMAT</span>
    <?php if(str_contains($secondaryImage,'starparts-promo-hemat-bundling.webp')): ?><img class="spm-secondary-fdr-logo" src="<?=e(media_url('uploads/general/fdr-tire-logo-white.webp'))?>" alt="FDR" loading="lazy"><?php endif; ?>
    <strong><?=e($secondaryTitle!==''?$secondaryTitle:'Promo Spesial Starparts Motor')?></strong>
    <?php if($secondarySubtitle!==''): ?><small><?=e($secondarySubtitle)?></small><?php endif; ?>
    <?php if($secondaryButton!==''): ?><em><?=e($secondaryButton)?> <i class="fa-solid fa-arrow-right" aria-hidden="true"></i></em><?php endif; ?>
  </div>
</a><?php endforeach; ?></div></section>
<?php endif; ?>
<?php if ($homeFlashSale && $homeFlashItems): ?>
<?php $homeFlashEnd = (new DateTimeImmutable((string)$homeFlashSale['ends_at'], new DateTimeZone('Asia/Jakarta')))->format(DATE_ATOM); ?>
<section class="spm-home-flash-section spm-flash-showcase">
  <div class="container">
    <div class="spm-flash-showcase-head">
      <div class="spm-flash-showcase-copy"><span class="spm-flash-kicker">PROMO TERBATAS</span><h2><em>FLASH SALE</em> <?=e(strtoupper((string)$homeFlashSale['title']))?></h2><p><?=e((string)($homeFlashSale['subtitle']??'Promo spesial untuk ban pilihan. Dapatkan harga terbaik sebelum waktu habis.'))?></p></div>
      <div class="spm-flash-countdown" data-spm-flash-countdown data-end="<?=e($homeFlashEnd)?>"><strong><i class="fa-regular fa-clock"></i> BERAKHIR DALAM</strong><div class="spm-flash-time"><span data-hours>--</span><b>:</b><span data-minutes>--</span><b>:</b><span data-seconds>--</span></div><small><span>Jam</span><span>Menit</span><span>Detik</span></small></div>
    </div>
    <div class="spm-flash-ribbon"><strong><i class="fa-solid fa-bolt"></i> PROMO SPESIAL HARI INI</strong><span>Stok terbatas · Pilihan promo selama periode berlangsung</span><b>FLASH SALE</b></div>
    <div class="spm-flash-card-grid">
      <?php foreach($homeFlashItems as $flashItem):
        $flashCurrent=(float)($flashItem['retail_price']??0);
        $flashNormal=(float)($flashItem['retail_base_price']??0);
        if($flashNormal<=$flashCurrent)$flashNormal=$flashCurrent;
        $flashFinal=$flashCurrent>0?($homeFlashSale['discount_type']==='percent'?$flashCurrent*(1-(float)$homeFlashSale['discount_value']/100):max(0,$flashCurrent-(float)$homeFlashSale['discount_value'])):0;
        $flashBadgePercent=$flashNormal>0?(int)round((($flashNormal-$flashFinal)/$flashNormal)*100):0;
        $flashLimit=$flashItem['quantity_limit']!==null?max(0,(int)$flashItem['quantity_limit']):null;
        $flashSold=max(0,(int)($flashItem['sold_quantity']??0));
        $flashRemaining=$flashLimit!==null?max(0,$flashLimit-$flashSold):null;
        $flashProgress=($flashLimit!==null&&$flashLimit>0)?min(100,($flashSold/$flashLimit)*100):0;
      ?>
      <article class="spm-flash-card">
        <a class="spm-flash-card-media" href="<?=e(product_url((string)$flashItem['slug']))?>">
          <?php if($flashBadgePercent>0): ?><span class="spm-flash-discount-badge">-<?=e((string)$flashBadgePercent)?>%</span><?php endif; ?>
          <?php if(!empty($flashItem['image'])): ?><img src="<?=e(media_url((string)$flashItem['image']))?>" alt="<?=e((string)$flashItem['name'])?>" loading="lazy"><?php else: ?><span class="spm-flash-placeholder"><i class="fa-solid fa-compact-disc"></i></span><?php endif; ?>
        </a>
        <div class="spm-flash-card-body"><small class="spm-flash-product-meta"><?=e((string)($flashItem['category_name']??'BAN FDR'))?> · <?=e((string)$flashItem['variant_label'])?></small><a class="spm-flash-product-title" href="<?=e(product_url((string)$flashItem['slug']))?>"><?=e((string)$flashItem['name'])?> <?=e((string)$flashItem['variant_label'])?></a>
          <div class="spm-flash-card-rating"><?=spm_marketplace_render_rating($homeFlashReviewSummaries[(int)($flashItem['product_id']??0)]??null)?></div>
          <div class="spm-flash-card-prices"><?php if($flashNormal>$flashFinal): ?><del><?=e(spm_ecom_money_inclusive($flashNormal))?></del><?php endif; ?><strong><?=e(spm_ecom_money_inclusive($flashFinal))?></strong></div>
          <?php if($flashLimit!==null): ?><div class="spm-flash-stock-track"><span style="width:<?=e(number_format($flashProgress,1,'.',''))?>%"></span></div><small class="spm-flash-stock-copy"><i class="fa-solid fa-box-open"></i> Stok promo tersisa <?=number_format((int)$flashRemaining,0,',','.')?></small><?php else: ?><small class="spm-flash-stock-copy"><i class="fa-solid fa-bolt"></i> Promo aktif selama periode berlangsung</small><?php endif; ?>
          <form method="post" action="<?=e(site_url('cart.php'))?>"><?=csrf_input()?><input type="hidden" name="action" value="add_flash_sale"><input type="hidden" name="sale_id" value="<?=(int)$homeFlashSale['id']?>"><input type="hidden" name="variant_id" value="<?=(int)$flashItem['variant_id']?>"><input type="hidden" name="quantity" value="1"><button class="spm-flash-add" type="submit" <?=($flashRemaining!==null&&$flashRemaining<=0)?'disabled':''?>><i class="fa-solid fa-cart-shopping"></i> AMBIL PROMO</button></form>
        </div>
      </article>
      <?php endforeach; ?>
    </div>
    <div class="spm-flash-showcase-more"><a href="<?=e(site_url('flash-sale.php'))?>">Lihat Semua Flash Sale <i class="fa-solid fa-arrow-right"></i></a></div>
  </div>
</section>
<?php endif; ?>
<?php if ($homeBundles): ?>
<section class="spm-home-bundle-section"><div class="container"><div class="spm-market-section-heading"><div><span>PAKET HEMAT</span><h2>Paket Bundling Starparts</h2><p>Produk pilihan dalam satu paket dengan diskon bundling.</p></div></div><div class="spm-market-bundle-grid">
<?php foreach($homeBundles as $bundleCard): ?><article class="spm-market-bundle-card"><?php if(!empty($bundleCard['image'])): ?><a class="spm-market-bundle-image-link" href="<?=e(site_url('bundle.php?id='.(int)$bundleCard['id']))?>" aria-label="Detail <?=e((string)$bundleCard['title'])?>"><img src="<?=e(media_url((string)$bundleCard['image']))?>" alt="<?=e((string)$bundleCard['title'])?>" loading="lazy"></a><?php endif; ?><div><span>PAKET SPESIAL</span><h3><?=e((string)$bundleCard['title'])?></h3><p><?=e((string)($bundleCard['subtitle']??''))?></p><a class="spm-bundle-detail-link" href="<?=e(site_url('bundle.php?id='.(int)$bundleCard['id']))?>">Lihat detail paket</a><form method="post" action="<?=e(site_url('cart.php'))?>"><?=csrf_input()?><input type="hidden" name="action" value="add_bundle"><input type="hidden" name="bundle_id" value="<?=(int)$bundleCard['id']?>"><button type="submit"><?=e((string)($bundleCard['button_text']?:'Masukkan Paket'))?> <i class="fa-solid fa-arrow-right"></i></button></form></div></article><?php endforeach; ?></div></div></section>
<?php endif; ?>
<?php if ($homeCollections): ?>
<section class="spm-home-collections"><div class="container"><div class="spm-market-section-heading"><div><span>ETALASE PILIHAN</span><h2>Belanja berdasarkan kategori</h2><p>Temukan produk berdasarkan seri, pattern, dan ukuran ring.</p></div><a href="<?=e(site_url('products.php'))?>">Lihat katalog <i class="fa-solid fa-arrow-right"></i></a></div><div class="spm-market-collection-grid">
<?php foreach($homeCollections as $collectionCard): ?><a href="<?=e(site_url('collection.php?slug='.rawurlencode((string)$collectionCard['slug'])))?>"><?php if(!empty($collectionCard['image'])): ?><img src="<?=e(media_url((string)$collectionCard['image']))?>" alt="<?=e((string)$collectionCard['title'])?>" loading="lazy"><?php else: ?><span><i class="fa-solid fa-layer-group"></i></span><?php endif; ?><b><?=e((string)$collectionCard['title'])?></b><small><?=e((string)($collectionCard['subtitle']??''))?></small></a><?php endforeach; ?></div></div></section>
<?php endif; ?>
<style>
.spm-home-secondary-banners{padding:20px 0 4px;background:#f7f8fa}.spm-secondary-banner-grid{display:grid;grid-template-columns:repeat(2,minmax(0,1fr));gap:12px}.spm-secondary-banner{position:relative;display:block;overflow:hidden;border-radius:14px;background:#e8edf3;min-height:90px}.spm-secondary-banner img{display:block;width:100%;height:auto;min-height:90px;max-height:190px;object-fit:cover}.spm-secondary-banner span{position:absolute;left:16px;bottom:14px;padding:6px 10px;border-radius:7px;background:#ffffffdf;color:#172033;font-weight:800;font-size:12px}
.spm-home-flash-section,.spm-home-bundle-section,.spm-home-collections{padding:34px 0;background:#fff}.spm-home-flash-section{background:#fff8f6}.spm-market-section-heading{display:flex;justify-content:space-between;align-items:end;gap:18px;margin-bottom:18px}.spm-market-section-heading span,.spm-market-bundle-card span{color:#c82027;font-size:10px;font-weight:900;letter-spacing:.12em}.spm-market-section-heading h2{margin:5px 0;font-size:clamp(21px,2.6vw,29px);font-weight:900;color:#192538}.spm-market-section-heading p{margin:0;color:#6d7888;font-size:12px}.spm-market-section-heading>a{font-size:12px;color:#c82027;font-weight:800;text-decoration:none;white-space:nowrap}.spm-flash-timer{padding:8px 12px;border-radius:9px;background:#c82027;color:#fff;font-size:11px;font-weight:700}.spm-market-product-row{display:grid;grid-template-columns:repeat(4,minmax(0,1fr));gap:13px}.spm-market-product-card{min-width:0;padding:12px;border:1px solid #edf0f4;border-radius:12px;background:#fff}.spm-market-product-card>a{display:grid;gap:6px;color:#202b3c;text-decoration:none}.spm-market-product-card img,.spm-market-placeholder{width:100%;aspect-ratio:1/1;object-fit:contain;border-radius:8px;background:#f6f7f9}.spm-market-placeholder{display:grid;place-items:center;color:#aab2bd;font-size:30px}.spm-market-product-card b{font-size:12px}.spm-market-product-card small{font-size:10px;color:#778194}.spm-market-product-card>strong{display:block;margin-top:8px;color:#c82027;font-size:15px}.spm-flash-add{width:100%;margin-top:9px;border:0;border-radius:8px;padding:9px 10px;background:#c82027;color:#fff;font-size:11px;font-weight:850;cursor:pointer}.spm-flash-add:hover{background:#a81c24}.spm-market-flash-tag{display:block;margin-top:6px;color:#9a4c20;font-size:9px}.spm-market-bundle-grid{display:grid;grid-template-columns:repeat(2,minmax(0,1fr));gap:14px}.spm-market-bundle-card{display:flex;gap:14px;align-items:center;padding:14px;border:1px solid #e9edf2;border-radius:14px;background:#fff;color:inherit;text-decoration:none;box-shadow:0 8px 22px rgba(15,23,42,.04)}.spm-market-bundle-card img{width:126px;height:126px;object-fit:cover;border-radius:10px;background:#f4f5f7}.spm-market-bundle-card h3{margin:5px 0;font-size:16px}.spm-market-bundle-card p{color:#657184;font-size:11px}.spm-market-bundle-card b{color:#c82027;font-size:11px}.spm-market-collection-grid{display:grid;grid-template-columns:repeat(4,minmax(0,1fr));gap:12px}.spm-market-collection-grid a{padding:12px;border:1px solid #e9edf2;border-radius:12px;color:#243044;text-decoration:none;display:grid;gap:6px}.spm-market-collection-grid img,.spm-market-collection-grid a>span{width:100%;aspect-ratio:16/10;object-fit:cover;border-radius:8px;background:#f5f6f8;display:grid;place-items:center;color:#bf2630;font-size:26px}.spm-market-collection-grid b{font-size:12px}.spm-market-collection-grid small{color:#6f7b8c;font-size:10px}.spm-review-empty,.spm-review-count{font-size:10px;color:#788393}.spm-review-rating{color:#e0a21b;font-weight:900;font-size:11px}
@media(max-width:760px){.spm-secondary-banner-grid{grid-template-columns:1fr}.spm-market-product-row{grid-template-columns:repeat(2,minmax(0,1fr));gap:9px}.spm-market-section-heading{align-items:flex-start;flex-direction:column}.spm-market-bundle-grid{grid-template-columns:1fr}.spm-market-collection-grid{grid-template-columns:repeat(2,minmax(0,1fr))}.spm-market-bundle-card img{width:100px;height:100px}}

.spm-flash-showcase{padding:22px 0 28px!important;background:#fff!important}.spm-flash-showcase-head{display:grid;grid-template-columns:minmax(0,1fr) 300px;gap:20px;align-items:center;margin-bottom:14px;padding:8px 4px}.spm-flash-kicker{display:inline-flex;padding:7px 15px;border-radius:999px;background:#c82027;color:#fff;font-size:12px;font-weight:900;letter-spacing:.03em}.spm-flash-showcase-copy h2{margin:8px 0 3px;color:#111827;font-size:clamp(26px,3.8vw,44px);line-height:1.05;font-weight:950;font-style:italic;letter-spacing:-.035em}.spm-flash-showcase-copy h2 em{color:#c82027;font-style:italic}.spm-flash-showcase-copy p{margin:0;color:#606978;font-size:13px}.spm-flash-countdown{padding:12px 16px;border-radius:14px;background:#fff0f1;text-align:center;color:#b51f2b}.spm-flash-countdown>strong{display:flex;align-items:center;justify-content:center;gap:7px;font-size:13px;font-weight:950}.spm-flash-time{display:flex;justify-content:center;align-items:center;gap:6px;margin:8px 0 2px}.spm-flash-time span{min-width:52px;padding:7px 8px;border-radius:8px;background:#c82027;color:#fff;font-size:29px;line-height:1;font-weight:950;font-variant-numeric:tabular-nums}.spm-flash-time b{font-size:24px;color:#c82027}.spm-flash-countdown>small{display:grid;grid-template-columns:repeat(3,1fr);font-size:10px;color:#354052}.spm-flash-ribbon{display:flex;align-items:center;gap:20px;min-height:62px;margin:0 0 15px;padding:10px 18px;border-radius:12px;background:linear-gradient(105deg,#b80f1d,#ec1b2d 57%,#c90f22);color:#fff;overflow:hidden}.spm-flash-ribbon strong{display:flex;align-items:center;gap:12px;flex:0 0 auto;font-size:clamp(16px,2vw,26px);font-weight:950;font-style:italic}.spm-flash-ribbon strong i{color:#ffdf26;font-size:30px}.spm-flash-ribbon span{padding-left:20px;border-left:2px solid #ffffffa6;font-size:13px;font-weight:700}.spm-flash-ribbon b{margin-left:auto;padding:7px 18px;transform:skew(-10deg);background:#ffdf26;color:#a5101b;font-size:17px;font-style:italic;font-weight:950;white-space:nowrap}.spm-flash-card-grid{display:grid;grid-template-columns:repeat(4,minmax(0,1fr));gap:12px}.spm-flash-card{min-width:0;padding:9px;border:1px solid #e7e9ed;border-radius:15px;background:#fff;box-shadow:0 4px 12px #1822300d}.spm-flash-card-media{position:relative;display:block;overflow:hidden;border-radius:9px;background:#f5f5f6;aspect-ratio:1.05/1}.spm-flash-card-media img,.spm-flash-placeholder{display:block;width:100%;height:100%;object-fit:contain}.spm-flash-placeholder{display:grid;place-items:center;color:#adb5c0;font-size:40px}.spm-flash-discount-badge{position:absolute;z-index:1;top:9px;left:8px;padding:6px 10px;border-radius:999px;background:#c82027;color:#fff;font-size:16px;line-height:1;font-weight:950}.spm-flash-card-body{padding:8px 4px 2px}.spm-flash-product-meta{display:block;color:#7a818b;font-size:10px;font-weight:750;text-transform:uppercase}.spm-flash-product-title{display:block;min-height:38px;margin-top:4px;color:#151a22;text-decoration:none;font-size:14px;line-height:1.35;font-weight:850}.spm-flash-card-rating{display:flex;align-items:center;gap:5px;flex-wrap:wrap;min-height:17px;margin-top:3px}.spm-flash-card-rating .spm-review-stars>span{color:#f2b705!important;font-size:13px!important}.spm-flash-card-rating .spm-review-rating,.spm-flash-card-rating .spm-review-count,.spm-flash-card-rating .spm-review-empty{font-size:9px!important}.spm-flash-card-prices{display:flex;align-items:center;gap:9px;flex-wrap:wrap;margin:8px 0 7px}.spm-flash-card-prices del{color:#646a73;font-size:12px}.spm-flash-card-prices strong{color:#c82027;font-size:22px;line-height:1.1;font-weight:950}.spm-flash-stock-track{height:8px;margin:7px 0 5px;border-radius:99px;overflow:hidden;background:#e7e7e9}.spm-flash-stock-track span{display:block;height:100%;border-radius:99px;background:#c82027}.spm-flash-stock-copy{display:block;color:#303947;font-size:11px;font-weight:750}.spm-flash-stock-copy i{color:#c82027}.spm-flash-add{width:100%;min-height:43px;margin-top:10px;border:0;border-radius:9px;background:#cf1426;color:#fff;font-size:14px;font-weight:950;cursor:pointer}.spm-flash-add:hover{background:#a90f1d}.spm-flash-add:disabled{opacity:.5;cursor:not-allowed}.spm-flash-showcase-more{text-align:right;margin-top:12px}.spm-flash-showcase-more a{color:#c82027;font-weight:850;font-size:12px;text-decoration:none}
@media(max-width:850px){.spm-flash-showcase-head{grid-template-columns:1fr 250px}.spm-flash-ribbon{gap:12px}.spm-flash-ribbon span{font-size:11px}.spm-flash-ribbon b{font-size:14px}.spm-flash-card-grid{grid-template-columns:repeat(2,minmax(0,1fr))}}
@media(max-width:600px){.spm-flash-showcase{padding:16px 0 22px!important}.spm-flash-showcase-head{grid-template-columns:1fr;gap:10px;padding:0 1px}.spm-flash-showcase-copy h2{font-size:27px}.spm-flash-showcase-copy p{font-size:11px}.spm-flash-countdown{padding:9px 12px}.spm-flash-time span{min-width:45px;font-size:24px}.spm-flash-ribbon{min-height:52px;padding:9px 11px;gap:8px}.spm-flash-ribbon strong{font-size:13px;gap:6px}.spm-flash-ribbon strong i{font-size:21px}.spm-flash-ribbon span{padding-left:9px;font-size:9px}.spm-flash-ribbon b{display:none}.spm-flash-card-grid{gap:8px}.spm-flash-card{padding:6px;border-radius:11px}.spm-flash-discount-badge{top:6px;left:6px;padding:5px 7px;font-size:12px}.spm-flash-product-title{font-size:12px;min-height:33px}.spm-flash-card-prices{gap:5px}.spm-flash-card-prices del{font-size:10px}.spm-flash-card-prices strong{font-size:16px}.spm-flash-stock-copy{font-size:9px}.spm-flash-add{min-height:37px;font-size:11px}}
</style>
<script>
(()=>{const el=document.querySelector('[data-end]');if(!el)return;const end=new Date(el.dataset.end).getTime();const out=el.querySelector('b');function tick(){const left=Math.max(0,end-Date.now());const d=Math.floor(left/86400000),h=Math.floor(left%86400000/3600000),m=Math.floor(left%3600000/60000),s=Math.floor(left%60000/1000);out.textContent=d+'h '+h+'j '+m+'m '+s+'d';if(left<=0)out.textContent='Berakhir';}tick();setInterval(tick,1000);})();
</script>

<script>
(function(){document.querySelectorAll('[data-spm-flash-countdown]').forEach(function(el){var end=new Date(el.dataset.end).getTime();var h=el.querySelector('[data-hours]'),m=el.querySelector('[data-minutes]'),s=el.querySelector('[data-seconds]');function tick(){var left=Math.max(0,end-Date.now());var hours=Math.floor(left/3600000),minutes=Math.floor((left%3600000)/60000),seconds=Math.floor((left%60000)/1000);if(h)h.textContent=String(hours).padStart(2,'0');if(m)m.textContent=String(minutes).padStart(2,'0');if(s)s.textContent=String(seconds).padStart(2,'0');if(left<=0){var strong=el.querySelector('strong');if(strong)strong.textContent='PROMO BERAKHIR';}}tick();window.setInterval(tick,1000);});})();
</script>

<script>
(function () {
    document.querySelectorAll('[data-home-cart-form]').forEach(function (form) {
        var select = form.querySelector('.spm-home-variant-select');
        if (!select) return;
        var card = form.closest('.product-card');
        var price = card ? card.querySelector('[data-home-price-value]') : null;
        var formatMoney = function (value) {
            var amount = Number(value || 0);
            return amount > 0 ? new Intl.NumberFormat('id-ID', {style:'currency', currency:'IDR', maximumFractionDigits:0}).format(amount) : 'Harga belum tersedia';
        };
        var syncPrice = function () {
            var option = select.options[select.selectedIndex];
            if (price && option) price.textContent = formatMoney(Number(option.dataset.price || 0) * 1.11);
        };
        select.addEventListener('change', syncPrice);
        syncPrice();
    });
})();
</script>

<!-- Phase 16: obsolete brand ticker removed; statistics remain below hero. -->

<!-- =======================================================
     COMPANY STATS
======================================================== -->

<?php if (!empty($companyStats)): ?>

<section
    class="stats-section"
>

    <div class="container">

        <div
            class="stats-wrapper"
        >

            <?php foreach (
                $companyStats
                as $stat
            ): ?>

                <?php

                $number =
                    trim(
                        (string)
                        (
                            $stat['number_value']
                            ?? ''
                        )
                    );

                $label =
                    trim(
                        (string)
                        (
                            $stat['label']
                            ?? ''
                        )
                    );

                if (
                    $number === ''
                ) {
                    $number = '0';
                }

                ?>

                <div
                    class="stat-item"
                    data-aos="fade-up"
                >

                    <span
                        class="stat-number"
                        data-counter="<?= e(
                            $number
                        ); ?>"
                    >
                        <?= e(
                            $number
                        ); ?>
                    </span>

                    <span
                        class="stat-label"
                    >
                        <?= e(
                            $label
                        ); ?>
                    </span>

                </div>

            <?php endforeach; ?>

        </div>

    </div>

</section>

<?php endif; ?>


<!-- =======================================================
     ABOUT SECTION
======================================================== -->

<section
    id="about"
    class="section"
>

    <div class="container">

        <div
            class="about-grid<?= $aboutImageIsCompanyLogo ? ' about-grid-no-visual' : ''; ?>"
        >

            <div
                class="about-content"
                data-aos="fade-right"
            >

                <div
                    class="section-kicker"
                >
                    TENTANG KAMI
                </div>


                <h2
                    class="about-title"
                >

                    <?= e(
                        $aboutTitle
                    ); ?>

                </h2>


                <?php if (
                    $aboutContent !== ''
                ): ?>

                    <div
                        class="about-text"
                    >

                        <?= $aboutContent; ?>

                    </div>

                <?php else: ?>

                    <div
                        class="about-text"
                    >

                        <p>
                            <?= e(
                                $siteDescription
                            ); ?>
                        </p>

                        <p>
                            Star Parts Motor hadir untuk mendukung
                            kebutuhan distribusi produk otomotif
                            melalui jaringan, pelayanan dan
                            operasional yang profesional.
                        </p>

                    </div>

                <?php endif; ?>


                <?php if (
                    $vision !== ''
                    ||
                    $mission !== ''
                ): ?>

                    <div
                        style="
                            display:grid;
                            grid-template-columns:
                                repeat(
                                    2,
                                    minmax(0,1fr)
                                );
                            gap:16px;
                            margin-top:28px;
                        "
                    >

                        <?php if (
                            $vision !== ''
                        ): ?>

                            <div
                                style="
                                    padding:20px;
                                    background:#fafafa;
                                    border:1px solid rgba(0,0,0,.07);
                                    border-radius:14px;
                                "
                            >

                                <div
                                    style="
                                        color:var(--spm-red);
                                        font-family:var(--spm-font);
                                        font-size:12px;
                                        font-weight:800;
                                        margin-bottom:7px;
                                    "
                                >
                                    VISI
                                </div>

                                <div
                                    style="
                                        color:var(--spm-text-soft);
                                        font-size:12px;
                                        line-height:1.7;
                                    "
                                >
                                    <?= nl2br(
                                        e(
                                            $vision
                                        )
                                    ); ?>
                                </div>

                            </div>

                        <?php endif; ?>


                        <?php if (
                            $mission !== ''
                        ): ?>

                            <div
                                style="
                                    padding:20px;
                                    background:#fafafa;
                                    border:1px solid rgba(0,0,0,.07);
                                    border-radius:14px;
                                "
                            >

                                <div
                                    style="
                                        color:var(--spm-red);
                                        font-family:var(--spm-font);
                                        font-size:12px;
                                        font-weight:800;
                                        margin-bottom:7px;
                                    "
                                >
                                    MISI
                                </div>

                                <div
                                    style="
                                        color:var(--spm-text-soft);
                                        font-size:12px;
                                        line-height:1.7;
                                    "
                                >
                                    <?= nl2br(
                                        e(
                                            $mission
                                        )
                                    ); ?>
                                </div>

                            </div>

                        <?php endif; ?>

                    </div>

                <?php endif; ?>


                <div
                    style="
                        margin-top:28px;
                    "
                >

                    <a
                        href="<?= e(
                            base_url(
                                'about.php'
                            )
                        ); ?>"
                        class="btn btn-dark"
                    >

                        Selengkapnya Tentang Kami

                        <i
                            class="fa-solid fa-arrow-right"
                            aria-hidden="true"
                        ></i>

                    </a>

                </div>

            </div>


            <?php if (!$aboutImageIsCompanyLogo): ?>
            <div
                class="about-image-wrap"
                data-aos="fade-left"
            >

                <?php if (
                    $aboutImageUrl !== ''
                ): ?>

                    <div
                        class="about-image"
                    >

                        <img
                            src="<?= e(
                                $aboutImageUrl
                            ); ?>"
                            alt="<?= e(
                                $aboutTitle
                            ); ?>"
                            loading="lazy"
                        >

                    </div>

                <?php else: ?>

                    <div
                        class="about-image"
                    >

                        <div
                            style="
                                width:100%;
                                height:100%;
                                min-height:500px;
                                display:flex;
                                align-items:center;
                                justify-content:center;
                                background:
                                    linear-gradient(
                                        135deg,
                                        #161616,
                                        #2a0000
                                    );
                                color:white;
                                padding:40px;
                            "
                        >

                            <div
                                style="
                                    text-align:center;
                                "
                            >

                                <div
                                    style="
                                        width:75px;
                                        height:75px;
                                        display:flex;
                                        align-items:center;
                                        justify-content:center;
                                        margin:0 auto 20px;
                                        background:var(--spm-red);
                                        border-radius:20px;
                                        font-size:29px;
                                    "
                                >

                                    <i
                                        class="fa-solid fa-building"
                                    ></i>

                                </div>

                                <strong
                                    style="
                                        display:block;
                                        font-family:var(--spm-font);
                                        font-size:23px;
                                        font-weight:800;
                                    "
                                >
                                    <?= e(
                                        $siteName
                                    ); ?>
                                </strong>


                            </div>

                        </div>

                    </div>

                <?php endif; ?>


                <div
                    class="about-badge"
                >

                    <strong>
                        <?= e(
                            get_setting(
                                'stat_years',
                                '20+'
                            )
                        ); ?>
                    </strong>

                    <span>
                        Tahun Pengalaman
                    </span>

                </div>

            </div>
            <?php endif; ?>

        </div>

    </div>

</section>


<!-- =======================================================
     WHY US
======================================================== -->

<section
    class="section section-light"
>

    <div class="container">

        <div
            class="section-header"
            data-aos="fade-up"
        >

            <div
                class="section-kicker"
            >
                MENGAPA KAMI
            </div>

            <h2
                class="section-title"
            >
                Partner Distribusi yang
                <span>
                    Siap Mendukung Bisnis Anda
                </span>
            </h2>

            <p
                class="section-description"
            >
                Kami mengutamakan kualitas produk,
                kecepatan pelayanan dan hubungan bisnis
                jangka panjang dengan setiap partner.
            </p>

        </div>


        <div
            class="features-grid"
        >

            <article
                class="feature-card"
                data-aos="fade-up"
                data-aos-delay="50"
            >

                <div
                    class="feature-icon"
                >
                    <i
                        class="fa-solid fa-network-wired"
                    ></i>
                </div>

                <h3
                    class="feature-title"
                >
                    Jaringan Distribusi
                </h3>

                <p
                    class="feature-description"
                >
                    Sistem distribusi yang dirancang
                    untuk mendukung kebutuhan partner
                    secara konsisten.
                </p>

            </article>


            <article
                class="feature-card"
                data-aos="fade-up"
                data-aos-delay="100"
            >

                <div
                    class="feature-icon"
                >
                    <i
                        class="fa-solid fa-certificate"
                    ></i>
                </div>

                <h3
                    class="feature-title"
                >
                    Produk Berkualitas
                </h3>

                <p
                    class="feature-description"
                >
                    Mendukung kebutuhan otomotif dengan
                    produk yang terkurasi dan terpercaya.
                </p>

            </article>


            <article
                class="feature-card"
                data-aos="fade-up"
                data-aos-delay="150"
            >

                <div
                    class="feature-icon"
                >
                    <i
                        class="fa-solid fa-truck-fast"
                    ></i>
                </div>

                <h3
                    class="feature-title"
                >
                    Operasional Profesional
                </h3>

                <p
                    class="feature-description"
                >
                    Proses operasional dan distribusi
                    yang mengutamakan ketepatan dan efisiensi.
                </p>

            </article>


            <article
                class="feature-card"
                data-aos="fade-up"
                data-aos-delay="200"
            >

                <div
                    class="feature-icon"
                >
                    <i
                        class="fa-solid fa-handshake"
                    ></i>
                </div>

                <h3
                    class="feature-title"
                >
                    Kemitraan Jangka Panjang
                </h3>

                <p
                    class="feature-description"
                >
                    Membangun kerja sama yang saling
                    menguntungkan dan berkelanjutan.
                </p>

            </article>

        </div>

    </div>

</section>


<!-- =======================================================
     PRODUCT CATEGORIES
======================================================== -->

<?php
/* The homepage category showcase is hidden per request.
 * The products remain available through the main navigation/catalog.
 */
if (false && !empty($displayCategories)): ?>

<section
    id="categories"
    class="section"
>

    <div class="container">

        <div
            class="section-header"
            data-aos="fade-up"
        >

            <div
                class="section-kicker"
            >
                KATEGORI PRODUK
            </div>

            <h2
                class="section-title"
            >
                Solusi Produk untuk
                <span>
                    Kebutuhan Otomotif
                </span>
            </h2>

            <p
                class="section-description"
            >
                Jelajahi berbagai kategori produk yang
                tersedia melalui jaringan Star Parts Motor.
            </p>

        </div>


        <div
            class="categories-grid"
        >

            <?php foreach (
                array_slice(
                    $displayCategories,
                    0,
                    4
                )
                as $category
            ): ?>

                <?php

                $categoryName =
                    trim(
                        (string)
                        (
                            $category['name']
                            ?? ''
                        )
                    );

                $categorySlug =
                    trim(
                        (string)
                        (
                            $category['slug']
                            ?? ''
                        )
                    );

                $categoryDescription =
                    trim(
                        (string)
                        (
                            $category['description']
                            ?? ''
                        )
                    );

                $categoryImage =
                    trim(
                        (string)
                        (
                            $category['image']
                            ?? ''
                        )
                    );
                $categoryHref = trim((string)($category['href'] ?? ''));
                $categoryUrl = $categoryHref !== ''
                    ? base_url($categoryHref)
                    : base_url('products.php?category=' . rawurlencode($categorySlug));

                ?>

                <a
                    href="<?= e($categoryUrl); ?>"
                    class="category-card"
                    data-aos="fade-up"
                >

                    <?php if (
                        $categoryImage !== ''
                    ): ?>

                        <img
                            src="<?= e(
                                media_url(
                                    $categoryImage
                                )
                            ); ?>"
                            alt="<?= e(
                                $categoryName
                            ); ?>"
                            loading="lazy"
                        >

                    <?php endif; ?>


                    <div
                        class="category-content"
                    >

                        <h3
                            class="category-title"
                        >
                            <?= e(
                                $categoryName
                            ); ?>
                        </h3>

                        <p
                            class="category-text"
                        >

                            <?= e(
                                excerpt(
                                    $categoryDescription,
                                    90
                                )
                            ); ?>

                        </p>

                    </div>

                </a>

            <?php endforeach; ?>

        </div>


        <div
            class="text-center"
            style="margin-top:32px;"
        >

            <a
                href="<?= e(
                    base_url(
                        'products.php'
                    )
                ); ?>"
                class="btn btn-outline"
            >

                Lihat Semua Kategori

                <i
                    class="fa-solid fa-arrow-right"
                ></i>

            </a>

        </div>

    </div>

</section>

<?php endif; ?>


<!-- =======================================================
     FDR PRODUCT CATALOG
======================================================== -->
<?php if (!empty($catalogTopBanners)): ?>
<section id="catalog-preview" class="section section-dark spm-catalog-section">
    <div class="container">
            <?php
            $firstCatalogBanner = $catalogTopBanners[0];
            $firstTitle = trim((string)($firstCatalogBanner['title'] ?? ''));
            $firstSubtitle = trim((string)($firstCatalogBanner['subtitle'] ?? ''));
            $firstButtonText = trim((string)($firstCatalogBanner['button_text'] ?? ''));
            $firstButtonUrl = trim((string)($firstCatalogBanner['button_url'] ?? ''));
            $firstButtonFinalUrl = $firstButtonUrl !== '' ? (preg_match('~^https?://~i', $firstButtonUrl) ? $firstButtonUrl : base_url(ltrim($firstButtonUrl, '/'))) : '';
            ?>
            <div class="spm-catalog-grid spm-catalog-dynamic-banner" data-catalog-copy>
                <div class="spm-catalog-copy" data-aos="fade-right">
                    <div class="section-kicker">KATALOG PRODUK</div>
                    <h2 class="section-title" style="color:#fff;" data-catalog-title><?= nl2br(e($firstTitle !== '' ? $firstTitle : 'Jelajahi Katalog FDR 2026')); ?></h2>
                    <p class="section-description" data-catalog-subtitle style="margin-left:0;color:rgba(255,255,255,.72);"><?= nl2br(e($firstSubtitle)); ?></p>
                    <div class="spm-catalog-actions" data-catalog-action <?= $firstButtonText === '' || $firstButtonFinalUrl === '' ? 'hidden' : ''; ?>>
                        <a class="btn btn-primary" data-catalog-button href="<?= e($firstButtonFinalUrl); ?>"><?= e($firstButtonText); ?> <i class="fa-solid fa-arrow-right"></i></a>
                    </div>
                </div>
                <div class="swiper spm-catalog-right-swiper" data-autoplay-delay="4500" data-autoplay-direction="forward">
                    <div class="swiper-wrapper">
                        <?php foreach ($catalogTopBanners as $bannerIndex => $catalogBanner): ?>
                            <?php
                            $catalogTitle = trim((string)($catalogBanner['title'] ?? ''));
                            $catalogSubtitle = trim((string)($catalogBanner['subtitle'] ?? ''));
                            $catalogButtonText = trim((string)($catalogBanner['button_text'] ?? ''));
                            $catalogButtonUrl = trim((string)($catalogBanner['button_url'] ?? ''));
                            $catalogImage = trim((string)($catalogBanner['image'] ?? ''));
                            $catalogVideo = trim((string)($catalogBanner['video'] ?? ''));
                            $catalogImageLink = trim((string)($catalogBanner['image_link'] ?? ''));
                            $catalogButtonFinalUrl = $catalogButtonUrl !== '' ? (preg_match('~^https?://~i', $catalogButtonUrl) ? $catalogButtonUrl : base_url(ltrim($catalogButtonUrl, '/'))) : '';
                            $catalogImageFinalUrl = $catalogImageLink !== '' ? (preg_match('~^https?://~i', $catalogImageLink) ? $catalogImageLink : base_url(ltrim($catalogImageLink, '/'))) : '';
                            ?>
                            <div class="swiper-slide"
                                data-catalog-title="<?= e($catalogTitle); ?>"
                                data-catalog-subtitle="<?= e($catalogSubtitle); ?>"
                                data-catalog-button="<?= e($catalogButtonText); ?>"
                                data-catalog-url="<?= e($catalogButtonFinalUrl); ?>">
                                <?php if ($catalogImage !== '' || $catalogVideo !== ''): ?>
                                    <?php if ($catalogImageFinalUrl !== ''): ?><a class="spm-catalog-cover-link" href="<?= e($catalogImageFinalUrl); ?>" aria-label="<?= e($catalogTitle !== '' ? $catalogTitle : 'Buka banner katalog'); ?>"><?php else: ?><div class="spm-catalog-cover-link"><?php endif; ?>
                                        <?php if ($catalogVideo !== ''): ?>
                                            <video class="spm-catalog-cover" autoplay muted loop playsinline preload="<?= $bannerIndex === 0 ? 'auto' : 'metadata'; ?>"><source src="<?= e(media_url($catalogVideo)); ?>" type="video/mp4"></video>
                                        <?php elseif ($catalogImage !== ''): ?>
                                            <img class="spm-catalog-cover" src="<?= e(media_url($catalogImage)); ?>" alt="<?= e(trim((string)($catalogBanner['image_alt'] ?? '')) !== '' ? trim((string)$catalogBanner['image_alt']) : ($catalogTitle ?: 'Banner katalog')); ?>" loading="<?= $bannerIndex === 0 ? 'eager' : 'lazy'; ?>">
                                        <?php endif; ?>
                                    <?php if ($catalogImageFinalUrl !== ''): ?></a><?php else: ?></div><?php endif; ?>
                                <?php endif; ?>
                            </div>
                        <?php endforeach; ?>
                    </div>
                    <div class="swiper-button-prev" aria-label="Banner sebelumnya"></div>
                    <div class="swiper-button-next" aria-label="Banner berikutnya"></div>
                    <div class="swiper-pagination"></div>
                </div>
            </div>
    </div>
</section>
<?php endif; ?>


<!-- =======================================================
     BRAND PARTNERS
======================================================== -->

<?php if (
    !empty($displayBrands)
): ?>

<section
    id="brands"
    class="section"
>

    <div class="container">

        <div
            class="section-header"
            data-aos="fade-up"
        >

            <div
                class="section-kicker"
            >
                BRAND PARTNER
            </div>

            <h2
                class="section-title"
            >
                Brand yang
                <span>
                    Kami Dukung
                </span>
            </h2>

            <p
                class="section-description"
            >
                Portofolio brand akan terus dikembangkan
                untuk mendukung kebutuhan bisnis otomotif.
            </p>

        </div>


        <div
            class="brands-grid"
        >

            <?php foreach (
                $displayBrands
                as $brand
            ): ?>

                <?php

                $brandName =
                    trim(
                        (string)
                        (
                            $brand['name']
                            ?? ''
                        )
                    );

                $brandDescription =
                    trim(
                        (string)
                        (
                            $brand['description']
                            ?? ''
                        )
                    );

                $brandNameKey = strtoupper(preg_replace('/[^A-Z0-9]/i', '', $brandName) ?? '');
                $brandLogo = '';
                $brandWordmarkClass = 'brand-wordmark-generic';

                // Use approved logo assets for known brands; do not display product photography as a brand logo.
                if (str_contains($brandNameKey, 'OSRAM')) {
                    $brandLogo = 'uploads/general/logo-osram.webp';
                } elseif (str_contains($brandNameKey, 'FDR')) {
                    $brandLogo = 'uploads/general/fdr-tire-logo-red.webp';
                } elseif (str_contains($brandNameKey, 'HQFEDERAL')) {
                     $brandLogo = 'uploads/general/logo-hqfederal.png';
                } elseif (str_contains($brandNameKey, 'ROTARY')) {
                     $brandLogo = 'uploads/general/logo-rotary.png';
                } elseif (str_contains($brandNameKey, 'TAYORI')) {
                    $brandWordmarkClass = 'brand-wordmark-tayori';
                } elseif (str_contains($brandNameKey, 'RAKUDA')) {
                      $brandLogo = 'uploads/general/logo-rakuda.png';               
                }

                ?>

                <article
                    class="brand-card brand-card-logo-only"
                    data-aos="fade-up"
                >

                    <?php if ($brandLogo !== ''): ?>
                        <img
                            class="brand-card-logo"
                            src="<?= e(media_url($brandLogo)); ?>"
                            alt="Logo <?= e($brandName); ?>"
                            loading="lazy"
                            decoding="async"
                        >
                    <?php else: ?>
                        <div class="brand-card-wordmark <?= e($brandWordmarkClass); ?>" role="img" aria-label="Logo <?= e($brandName); ?>">
                            <?= e($brandName); ?>
                        </div>
                    <?php endif; ?>


                    <?php if (
                        $brandDescription !== ''
                    ): ?>

                        <div
                            style="
                                margin-top:7px;
                                color:var(--spm-gray-4);
                                font-size:10px;
                                text-align:center;
                                line-height:1.5;
                            "
                        >

                            <?= e(
                                excerpt(
                                    $brandDescription,
                                    75
                                )
                            ); ?>

                        </div>

                    <?php endif; ?>

                </article>

            <?php endforeach; ?>

        </div>

    </div>

</section>

<?php endif; ?>


<!-- =======================================================
     DISTRIBUTION / LOCATION
======================================================== -->

<section
    class="section section-dark distribution-section"
>

    <div class="container">

        <div
            class="distribution-grid"
        >

            <div
                class="distribution-content"
                data-aos="fade-right"
            >

                <div
                    class="section-kicker distribution-kicker"
                >
                    JARINGAN & DISTRIBUSI
                </div>


                <h2
                    class="section-title distribution-title"
                >

                    Melayani Kebutuhan
                    <span>
                        Partner Bisnis
                    </span>

                </h2>


                <p
                    class="section-description distribution-description"
                >

                    Star Parts Motor membangun jaringan
                    distribusi yang mendukung kebutuhan
                    partner dan pelanggan secara berkelanjutan.

                </p>


                <div
                    class="distribution-features-list"
                >

                    <div
                        class="distribution-feature-row"
                    >

                        <div
                            class="distribution-feature-icon"
                        >

                            <i
                                class="fa-solid fa-location-dot"
                            ></i>

                        </div>

                        <div class="distribution-feature-text">

                            <strong>
                                Lokasi
                            </strong>

                            <span>

                                <?= e(
                                    $address !== ''
                                        ? $address
                                        : 'Informasi lokasi akan diperbarui.'
                                ); ?>

                            </span>

                        </div>

                    </div>


                    <div
                        class="distribution-feature-row"
                    >

                        <div
                            class="distribution-feature-icon"
                        >

                            <i
                                class="fa-solid fa-truck"
                            ></i>

                        </div>

                        <div class="distribution-feature-text">

                            <strong>
                                Distribusi
                            </strong>

                            <span>
                                Mendukung kebutuhan partner bisnis otomotif.
                            </span>

                        </div>

                    </div>

                </div>


                <div
                    class="distribution-cta"
                >

                    <a
                        href="<?= e(
                            base_url(
                                'contact.php'
                            )
                        ); ?>"
                        class="btn btn-primary"
                    >

                        Hubungi Kami

                        <i
                            class="fa-solid fa-arrow-right"
                        ></i>

                    </a>

                </div>

            </div>


            <div
                class="distribution-visual"
                data-aos="fade-left"
            >

                <?php if (
                    !empty($locations)
                    &&
                    isset(
                        $locations[0]
                    )
                ): ?>

                    <?php

                    $location =
                        $locations[0];

                    $latitude =
                        trim(
                            (string)
                            (
                                $location['latitude']
                                ?? ''
                            )
                        );

                    $longitude =
                        trim(
                            (string)
                            (
                                $location['longitude']
                                ?? ''
                            )
                        );

                    $mapsUrl =
                        trim(
                            (string)
                            (
                                $location['maps_url']
                                ?? ''
                            )
                        );

                    $locationAddress =
                        trim(
                            (string)
                            (
                                $location['address']
                                ?? ''
                            )
                        );

                    ?>


                    <div
                        class="distribution-card"
                    >

                        <div
                            class="distribution-card-icon"
                        >

                            <i
                                class="fa-solid fa-location-dot"
                            ></i>

                        </div>


                        <h3
                            class="distribution-card-title"
                        >

                            <?= e(
                                $location['name']
                                ?? 'Star Parts Motor'
                            ); ?>

                        </h3>


                        <p
                            class="distribution-card-address"
                        >

                            <?= e(
                                $locationAddress
                            ); ?>

                        </p>


                        <?php if (
                            $mapsUrl !== ''
                        ): ?>

                            <a
                                href="<?= e(
                                    $mapsUrl
                                ); ?>"
                                target="_blank"
                                rel="noopener noreferrer"
                                class="btn btn-primary distribution-card-btn"
                            >

                                Buka Google Maps

                                <i
                                    class="fa-solid fa-arrow-up-right-from-square"
                                ></i>

                            </a>

                        <?php endif; ?>

                    </div>

                <?php else: ?>

                    <div
                        class="distribution-card distribution-card-fallback"
                    >

                        <div
                            class="distribution-card-icon"
                        >

                            <i
                                class="fa-solid fa-map-location-dot"
                            ></i>

                        </div>


                        <h3
                            class="distribution-card-title"
                        >
                            Area Distribusi
                        </h3>


                        <p
                            class="distribution-card-address"
                        >
                            Informasi jaringan dan lokasi distribusi
                            dapat dikelola melalui panel admin.
                        </p>

                    </div>

                <?php endif; ?>

            </div>

        </div>

    </div>

</section>


<!-- =======================================================
     LATEST NEWS
======================================================== -->

<section
    id="news"
    class="section"
>

    <div class="container">

        <div
            class="section-header"
            data-aos="fade-up"
        >

            <div
                class="section-kicker"
            >
                BERITA & AKTIVITAS
            </div>


            <h2
                class="section-title"
            >

                Update Terbaru
                <span>
                    Star Parts Motor
                </span>

            </h2>


            <p
                class="section-description"
            >

                Simak aktivitas, informasi produk dan
                perkembangan terbaru dari Star Parts Motor.

            </p>

        </div>


        <?php if (
            !empty($latestPosts)
        ): ?>

            <div
                class="posts-grid"
            >

                <?php foreach (
                    $latestPosts
                    as $post
                ): ?>

                    <?php

                    $postTitle =
                        trim(
                            (string)
                            (
                                $post['title']
                                ?? ''
                            )
                        );

                    $postSlug =
                        trim(
                            (string)
                            (
                                $post['slug']
                                ?? ''
                            )
                        );

                    $postId = (int) (
                        $post['id']
                        ?? $post['post_id']
                        ?? 0
                    );

                    $postExcerpt =
                        trim(
                            (string)
                            (
                                $post['excerpt']
                                ?? ''
                            )
                        );

                    $postImage =
                        trim(
                            (string)
                            (
                                $post['featured_image']
                                ?? ''
                            )
                        );

                    $publishedAt =
                        $post['published_at']
                        ??
                        $post['created_at']
                        ??
                        '';

                    ?>

                    <article
                        class="post-card"
                        data-aos="fade-up"
                    >

                        <a
                            href="<?= e(
                                post_url($postSlug, $postId)
                            ); ?>"
                            class="post-image"
                        >

                            <?php if (
                                $postImage !== ''
                            ): ?>

                                <img
                                    src="<?= e(
                                        media_url(
                                            $postImage
                                        )
                                    ); ?>"
                                    alt="<?= e(
                                        $postTitle
                                    ); ?>"
                                    loading="lazy"
                                >

                            <?php else: ?>

                                <div
                                    style="
                                        width:100%;
                                        height:100%;
                                        display:flex;
                                        align-items:center;
                                        justify-content:center;
                                        color:#aaa;
                                        background:#eeeeee;
                                        font-size:33px;
                                    "
                                >

                                    <i
                                        class="fa-solid fa-newspaper"
                                    ></i>

                                </div>

                            <?php endif; ?>


                            <span
                                class="post-category"
                            >
                                NEWS
                            </span>

                        </a>


                        <div
                            class="post-content"
                        >

                            <div
                                class="post-date"
                            >

                                <i
                                    class="fa-regular fa-calendar"
                                ></i>

                                <?= e(
                                    format_date_id(
                                        $publishedAt
                                    )
                                ); ?>

                            </div>


                            <h3
                                class="post-title"
                            >

                                <a
                                    href="<?= e(
                                        post_url($postSlug, $postId)
                                    ); ?>"
                                >

                                    <?= e(
                                        $postTitle
                                    ); ?>

                                </a>

                            </h3>


                            <?php if (
                                $postExcerpt !== ''
                            ): ?>

                                <p
                                    class="post-excerpt"
                                >

                                    <?= e(
                                        excerpt(
                                            $postExcerpt,
                                            120
                                        )
                                    ); ?>

                                </p>

                            <?php endif; ?>


                            <a
                                href="<?= e(
                                    post_url($postSlug, $postId)
                                ); ?>"
                                class="post-read-more"
                            >

                                Baca Selengkapnya

                                <i
                                    class="fa-solid fa-arrow-right"
                                ></i>

                            </a>

                        </div>

                    </article>

                <?php endforeach; ?>

            </div>


            <div
                class="text-center"
                style="margin-top:35px;"
            >

                <a
                    href="<?= e(
                        base_url(
                            'news.php'
                        )
                    ); ?>"
                    class="btn btn-outline"
                >

                    Lihat Semua Berita

                    <i
                        class="fa-solid fa-arrow-right"
                    ></i>

                </a>

            </div>

        <?php else: ?>


            <div
                class="empty-state"
                data-aos="fade-up"
            >

                <div
                    class="empty-state-icon"
                >

                    <i
                        class="fa-solid fa-newspaper"
                    ></i>

                </div>


                <h3>
                    Belum ada berita
                </h3>


                <p>
                    Berita dan aktivitas perusahaan
                    dapat ditambahkan dari panel admin.
                </p>

            </div>

        <?php endif; ?>

    </div>

</section>


<!-- =======================================================
     PARTNER CTA
======================================================== -->

<section
    class="cta-section"
>

    <div class="container">

        <div
            class="cta-inner"
        >

            <div
                class="cta-content"
                data-aos="fade-right"
            >

                <h2
                    class="cta-title"
                >

                    <?= e($globalCtaPrefix); ?>
                    <strong>
                        <?= e($globalCtaHighlight); ?>
                    </strong>

                </h2>


                <p
                    class="cta-text"
                >

                    <?= e($globalCtaText); ?>

                </p>

            </div>


            <div
                class="cta-actions"
                data-aos="fade-left"
            >

                <?php if (
                    $whatsappNumber !== ''
                ): ?>

                    <a
                        href="<?= e(
                            $whatsappLink
                        ); ?>"
                        target="_blank"
                        rel="noopener noreferrer"
                        class="btn btn-white"
                    >

                        <i
                            class="fa-brands fa-whatsapp"
                        ></i>

                        <?= e($globalCtaWhatsappText); ?>

                    </a>

                <?php endif; ?>


                <a
                    href="<?= e(
                        site_url($globalCtaButtonUrl)
                    ); ?>"
                    class="btn btn-dark"
                >

                    <?= e($globalCtaButtonText); ?>

                    <i
                        class="fa-solid fa-arrow-right"
                    ></i>

                </a>

            </div>

        </div>

    </div>

</section>


<!-- =======================================================
     CONTACT QUICK SECTION
======================================================== -->

<section
    class="section section-light"
>

    <div class="container">

        <div
            class="contact-grid"
        >

            <div
                class="contact-info"
                data-aos="fade-right"
            >

                <div
                    class="section-kicker"
                    style="color:#ff3a3a;"
                >
                    KONTAK
                </div>


                <h2>
                    Mari Terhubung
                </h2>


                <p>

                    Hubungi tim Star Parts Motor
                    untuk informasi produk, distribusi
                    maupun peluang kerja sama.

                </p>


                <div
                    class="contact-list"
                >

                    <?php if (
                        $address !== ''
                    ): ?>

                        <div
                            class="contact-item"
                        >

                            <div
                                class="contact-icon"
                            >

                                <i
                                    class="fa-solid fa-location-dot"
                                ></i>

                            </div>


                            <div
                                class="contact-item-content"
                            >

                                <span
                                    class="contact-item-label"
                                >
                                    Alamat
                                </span>

                                <span
                                    class="contact-item-value"
                                >
                                    <?= e(
                                        $address
                                    ); ?>
                                </span>

                            </div>

                        </div>

                    <?php endif; ?>


                    <?php if (
                        $phone !== ''
                    ): ?>

                        <div
                            class="contact-item"
                        >

                            <div
                                class="contact-icon"
                            >

                                <i
                                    class="fa-solid fa-phone"
                                ></i>

                            </div>


                            <div
                                class="contact-item-content"
                            >

                                <span
                                    class="contact-item-label"
                                >
                                    Telepon
                                </span>

                                <span
                                    class="contact-item-value"
                                >
                                    <?= e(
                                        $phone
                                    ); ?>
                                </span>

                            </div>

                        </div>

                    <?php endif; ?>


                    <?php if (
                        $email !== ''
                    ): ?>

                        <div
                            class="contact-item"
                        >

                            <div
                                class="contact-icon"
                            >

                                <i
                                    class="fa-solid fa-envelope"
                                ></i>

                            </div>


                            <div
                                class="contact-item-content"
                            >

                                <span
                                    class="contact-item-label"
                                >
                                    Email
                                </span>

                                <span
                                    class="contact-item-value"
                                >
                                    <?= e(
                                        $email
                                    ); ?>
                                </span>

                            </div>

                        </div>

                    <?php endif; ?>

                </div>


                <?php if (
                    $whatsappNumber !== ''
                ): ?>

                    <div
                        style="margin-top:28px;"
                    >

                        <a
                            href="<?= e(
                                $whatsappLink
                            ); ?>"
                            target="_blank"
                            rel="noopener noreferrer"
                            class="btn btn-primary"
                        >

                            <i
                                class="fa-brands fa-whatsapp"
                            ></i>

                            Chat WhatsApp

                        </a>

                    </div>

                <?php endif; ?>

            </div>


            <div
                class="contact-form"
                data-aos="fade-left"
            >

                <div
                    style="margin-bottom:24px;"
                >

                    <div
                        class="section-kicker"
                    >
                        QUICK CONTACT
                    </div>


                    <h3
                        style="
                            margin-bottom:7px;
                            font-size:26px;
                            font-weight:800;
                        "
                    >
                        Butuh Informasi?
                    </h3>


                    <p
                        style="
                            margin:0;
                            color:var(--spm-text-soft);
                            font-size:12px;
                        "
                    >
                        Kirim kebutuhan Anda dan tim kami
                        akan menghubungi kembali.
                    </p>

                </div>


                <form
                    action="<?= e(
                        base_url(
                            'api/contact.php'
                        )
                    ); ?>"
                    method="POST"
                    data-contact-form
                >

                    <?= csrf_input(); ?>

                    <!-- Honeypot anti-spam: field ini sengaja disembunyikan dari pengguna. -->
                    <div
                        aria-hidden="true"
                        style="position:absolute;left:-9999px;width:1px;height:1px;overflow:hidden;"
                    >
                        <label for="home_website">Website</label>
                        <input
                            type="text"
                            id="home_website"
                            name="website"
                            tabindex="-1"
                            autocomplete="off"
                        >
                    </div>

                    <div
                        class="form-row"
                    >

                        <div
                            class="form-group"
                        >

                            <label
                                class="form-label"
                                for="home_name"
                            >
                                Nama *
                            </label>

                            <input
                                type="text"
                                id="home_name"
                                name="name"
                                class="form-control"
                                placeholder="Nama lengkap"
                                required
                                maxlength="150"
                            >

                        </div>


                        <div
                            class="form-group"
                        >

                            <label
                                class="form-label"
                                for="home_company"
                            >
                                Perusahaan
                            </label>

                            <input
                                type="text"
                                id="home_company"
                                name="company"
                                class="form-control"
                                placeholder="Nama perusahaan"
                                maxlength="200"
                            >

                        </div>

                    </div>


                    <div
                        class="form-row"
                    >

                        <div
                            class="form-group"
                        >

                            <label
                                class="form-label"
                                for="home_email"
                            >
                                Email
                            </label>

                            <input
                                type="email"
                                id="home_email"
                                name="email"
                                class="form-control"
                                placeholder="nama@email.com"
                                maxlength="150"
                            >

                        </div>


                        <div
                            class="form-group"
                        >

                            <label
                                class="form-label"
                                for="home_phone"
                            >
                                Nomor WhatsApp
                            </label>

                            <input
                                type="tel"
                                id="home_phone"
                                name="phone"
                                class="form-control"
                                placeholder="08xxxxxxxxxx"
                                maxlength="50"
                            >

                        </div>

                    </div>


                    <div
                        class="form-group"
                    >

                        <label
                            class="form-label"
                            for="home_subject"
                        >
                            Subjek
                        </label>

                        <input
                            type="text"
                            id="home_subject"
                            name="subject"
                            class="form-control"
                            placeholder="Kebutuhan / kerja sama / informasi produk"
                            maxlength="255"
                        >

                    </div>


                    <div
                        class="form-group"
                    >

                        <label
                            class="form-label"
                            for="home_message"
                        >
                            Pesan *
                        </label>

                        <textarea
                            id="home_message"
                            name="message"
                            class="form-textarea"
                            placeholder="Tuliskan kebutuhan Anda..."
                            required
                        ></textarea>

                    </div>


                    <button
                        type="submit"
                        class="btn btn-primary"
                    >

                        Kirim Pesan

                        <i
                            class="fa-solid fa-paper-plane"
                        ></i>

                    </button>

                </form>

            </div>

        </div>

    </div>

</section>


<!-- =======================================================
     CONTACT FORM AJAX HANDLER
======================================================== -->
<script>
document.addEventListener('DOMContentLoaded', function () {
    const form = document.querySelector('[data-contact-form]');

    if (!form || form.dataset.ajaxReady === '1') {
        return;
    }

    form.dataset.ajaxReady = '1';

    form.addEventListener('submit', async function (event) {
        event.preventDefault();

        if (form.dataset.submitting === '1') {
            return;
        }

        form.dataset.submitting = '1';

        const submitButton = form.querySelector('button[type="submit"]');
        const originalButtonHtml = submitButton ? submitButton.innerHTML : '';

        if (submitButton) {
            submitButton.disabled = true;
            submitButton.innerHTML = '<i class="fa-solid fa-spinner fa-spin"></i> Mengirim...';
        }

        try {
            const response = await fetch(form.action, {
                method: 'POST',
                body: new FormData(form),
                headers: {
                    'Accept': 'application/json',
                    'X-Requested-With': 'XMLHttpRequest'
                },
                credentials: 'same-origin'
            });

            const data = await response.json();

            if (data && data.success) {
                alert(data.message || 'Pesan Anda berhasil dikirim.');
                form.reset();
            } else {
                alert((data && data.message) ? data.message : 'Pesan belum dapat dikirim.');
            }
        } catch (error) {
            console.error('Star Parts Motor contact form:', error);
            alert('Terjadi kesalahan koneksi. Silakan coba lagi.');
        } finally {
            form.dataset.submitting = '0';

            if (submitButton) {
                submitButton.disabled = false;
                submitButton.innerHTML = originalButtonHtml;
            }
        }
    });
});
</script>


<!-- Marketplace trust / service strip: visual assurance, using existing customer-service and product information. -->
<section class="spm-store-benefits" aria-label="Keunggulan Starparts">
  <div class="container spm-store-benefits-inner">
    <div class="spm-store-benefit"><span><i class="fa-solid fa-shield-halved" aria-hidden="true"></i></span><div><b>Produk Original</b><small>Garansi dan informasi produk resmi</small></div></div>
    <div class="spm-store-benefit"><span><i class="fa-solid fa-truck-fast" aria-hidden="true"></i></span><div><b>Pengiriman ke Seluruh Indonesia</b><small>Opsi pengiriman tersedia saat checkout</small></div></div>
    <div class="spm-store-benefit"><span><i class="fa-solid fa-headset" aria-hidden="true"></i></span><div><b>Bantuan Customer Service</b><small>Tim Starparts siap membantu</small></div></div>
  </div>
</section>

<!-- Retail / store partnership invitation popup (homepage only). -->
<section class="spm-retail-popup" id="spmRetailPartnerPopup" hidden aria-hidden="true">
  <button class="spm-retail-popup-backdrop" type="button" data-spm-retail-popup-close aria-label="Tutup pop-up"></button>
  <div class="spm-retail-popup-dialog" role="dialog" aria-modal="true" aria-labelledby="spmRetailPopupTitle" aria-describedby="spmRetailPopupDescription">
    <button class="spm-retail-popup-x" type="button" data-spm-retail-popup-close aria-label="Tutup">&times;</button>
    <div class="spm-retail-popup-visual">
      <img src="<?= e(media_url('uploads/banners/starparts-retail-partnership-popup.webp')); ?>" alt="Kemitraan toko retail Starparts dengan pilihan ban FDR" loading="eager" decoding="async">
      <span><i class="fa-solid fa-handshake-angle" aria-hidden="true"></i> PROGRAM KEMITRAAN</span>
    </div>
    <div class="spm-retail-popup-content">
      <span class="spm-retail-popup-kicker">BERTUMBUH BERSAMA STARPARTS</span>
      <h2 id="spmRetailPopupTitle">Ingin bermitra dengan kami?</h2>
      <p id="spmRetailPopupDescription">Dapatkan informasi <strong>harga khusus Retail/Toko</strong>, pilihan produk FDR dan OSRAM, serta dukungan tim Starparts untuk kebutuhan usaha Anda.</p>
      <a class="spm-retail-popup-cta" href="<?= e($retailPartnerWhatsappLink); ?>" <?= $retailPartnerWhatsappAvailable ? 'target="_blank" rel="noopener noreferrer"' : ''; ?>>
        <i class="<?= $retailPartnerWhatsappAvailable ? 'fa-brands fa-whatsapp' : 'fa-solid fa-arrow-up-right-from-square'; ?>" aria-hidden="true"></i>
        <?= $retailPartnerWhatsappAvailable ? 'Tanya Kemitraan via WhatsApp' : 'Hubungi Starparts'; ?>
      </a>
      <div class="spm-retail-popup-autoclose"><span class="spm-retail-popup-progress" aria-hidden="true"></span><span>Pop-up tertutup otomatis dalam <b data-spm-popup-countdown>5</b> detik</span></div>
      <button class="spm-retail-popup-close" type="button" data-spm-retail-popup-close>Tutup</button>
    </div>
  </div>
</section>

<script>
(function () {
    var popup = document.getElementById('spmRetailPartnerPopup');
    if (!popup) return;
    var key = 'spmRetailPartnerPopupSeenV1';
    try { if (window.sessionStorage.getItem(key) === '1') return; } catch (e) {}
    var closeButtons = popup.querySelectorAll('[data-spm-retail-popup-close]');
    var countdown = popup.querySelector('[data-spm-popup-countdown]');
    var remaining = 5;
    var countdownTimer = null;
    var closeTimer = null;
    var closed = false;
    function closePopup() {
        if (closed) return;
        closed = true;
        if (countdownTimer) window.clearInterval(countdownTimer);
        if (closeTimer) window.clearTimeout(closeTimer);
        popup.classList.remove('is-visible');
        popup.classList.add('is-closing');
        popup.setAttribute('aria-hidden', 'true');
        window.setTimeout(function () { popup.hidden = true; popup.classList.remove('is-closing'); }, 240);
    }
    closeButtons.forEach(function (button) { button.addEventListener('click', closePopup); });
    document.addEventListener('keydown', function (event) { if (event.key === 'Escape' && !popup.hidden) closePopup(); });
    window.setTimeout(function () {
        popup.hidden = false;
        popup.setAttribute('aria-hidden', 'false');
        window.requestAnimationFrame(function () { popup.classList.add('is-visible'); });
        try { window.sessionStorage.setItem(key, '1'); } catch (e) {}
        countdownTimer = window.setInterval(function () {
            remaining = Math.max(0, remaining - 1);
            if (countdown) countdown.textContent = String(remaining);
        }, 1000);
        closeTimer = window.setTimeout(closePopup, 5000);
    }, 450);
})();
</script>

</main>


<!-- =======================================================
     FOOTER
======================================================== -->

<?php
/*
 * Footer akan kita pisahkan ke:
 *
 * includes/footer.php
 *
 * pada tahap berikutnya.
 *
 * Untuk saat ini kita panggil file tersebut
 * agar struktur homepage sudah modular.
 */

require_once __DIR__ . '/includes/footer.php';

?>