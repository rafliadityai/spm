<?php
// products.php

require_once __DIR__ . '/config.php';
require_once __DIR__ . '/includes/functions.php';
require_once __DIR__ . '/includes/fdr_catalog.php';
require_once __DIR__ . '/includes/ecommerce.php';
require_once __DIR__ . '/includes/marketplace.php';
require_once __DIR__ . '/includes/fdr_fitment.php';

$pageTitle = trim((string)get_setting('products_page_title', 'Katalog Produk | PT Star Parts Motor'));
if ($pageTitle === '') { $pageTitle = 'Katalog Produk | PT Star Parts Motor'; }
$metaDescription = trim((string)get_setting('products_page_description', get_setting('meta_description', 'Jelajahi katalog produk otomotif dan materi katalog FDR 2026 dari PT Star Parts Motor.')));
if ($metaDescription === '') { $metaDescription = 'Jelajahi katalog produk otomotif dan materi katalog FDR 2026 dari PT Star Parts Motor.'; }
$metaKeywords = get_setting('meta_keywords', 'produk, ban motor, FDR, distributor ban, Star Parts Motor');
$pageDescription = $metaDescription;
$pageImage = get_setting('products_og_image', get_setting('site_logo', ''));
$pageCanonicalUrl = site_url('products.php');

$siteName = trim((string)get_setting(
    'site_name',
    'PT Star Parts Motor'
));
if ($siteName === '') { $siteName = 'PT Star Parts Motor'; }

/*
|--------------------------------------------------------------------------
| Filter
|--------------------------------------------------------------------------
*/

$search = trim(
    get_string('q')
);

$categorySlug = trim(
    get_string('category')
);
if (in_array(strtolower($categorySlug), ['lampu-osram', 'lampu_osram'], true)) {
    $categorySlug = 'osram';
}

$brandSlug = trim(
    get_string('brand')
);

$browseType = strtolower(trim(get_string('browse')));
if (!in_array($browseType, ['all', 'inner', 'tubetype', 'tubeless', 'function', 'size'], true)) {
    $browseType = '';
}
$hasFdrDetails = fdr_details_table_exists();

$page = max(
    1,
    get_int('page')
);

$pageRobots = ($search !== '' || $categorySlug !== '' || $brandSlug !== '' || $browseType !== '' || $page > 1)
    ? 'noindex, follow'
    : 'index, follow';

$perPage = 12;

/*
|--------------------------------------------------------------------------
| Category
|--------------------------------------------------------------------------
*/

$selectedCategory = null;

if ($categorySlug !== '') {

    $stmtCategory = $pdo->prepare("
        SELECT *
        FROM product_categories
        WHERE slug = ?
          AND is_active = 1
        LIMIT 1
    ");

    $stmtCategory->execute([
        $categorySlug
    ]);

    $selectedCategory =
        $stmtCategory->fetch(
            PDO::FETCH_ASSOC
        );
}

/*
|--------------------------------------------------------------------------
| Brand
|--------------------------------------------------------------------------
*/

$selectedBrand = null;

/*
 * Catatan kompatibilitas database:
 * tabel `brands` pada database yang diberikan tidak memiliki kolom `slug`,
 * sedangkan halaman produk sebelumnya menggunakannya.
 * Slug brand sekarang dibentuk dari `name` sehingga UI/filter lama tetap sama.
 */
$brandRows = $pdo->query("
    SELECT *
    FROM brands
    WHERE is_active = 1
    ORDER BY sort_order ASC, name ASC
")->fetchAll(PDO::FETCH_ASSOC);

foreach ($brandRows as $brandRow) {

    $brandRow['slug'] = slugify(
        (string) ($brandRow['name'] ?? '')
    );

    if (
        $brandSlug !== ''
        && $brandSlug === $brandRow['slug']
    ) {

        $selectedBrand = $brandRow;
        break;
    }
}

/*
 * Database saat ini tidak memiliki `products.brand_id`.
 * Relasi brand yang tersedia dapat diturunkan dari kategori produk
 * karena data seed menggunakan nama/slug kategori yang mengikuti brand.
 */
$selectedBrandCategoryIds = [];

$categoryMatchesBrand = static function (array $category, array $brand): bool {
    $categoryName = strtolower(trim((string) ($category['name'] ?? '')));
    $categorySlug = strtolower(trim((string) ($category['slug'] ?? '')));
    $brandName = strtolower(trim((string) ($brand['name'] ?? '')));

    $normalizeKey = static fn(string $value): string => preg_replace('/[^a-z0-9]/', '', strtolower($value)) ?? '';
    $categoryKey = $normalizeKey($categoryName);
    $brandKey = $normalizeKey($brandName);

    if ($brandKey === 'fdr') {
        return str_starts_with($categorySlug, 'fdr-')
            || str_starts_with($categorySlug, 'ban-motor-fdr')
            || str_contains($categoryKey, 'fdr');
    }

    if ($brandKey === 'osram') {
        return $categorySlug === 'osram'
            || $categoryKey === 'osram';
    }

    return $categorySlug === slugify($brandName)
        || $categoryKey === $brandKey
        || str_ends_with($categoryKey, $brandKey);
};

if ($selectedBrand) {
    $brandCategoryRows = $pdo->query("
        SELECT id, name, slug
        FROM product_categories
        WHERE is_active = 1
          AND slug NOT IN ('lampu-osram', 'lampu_osram')
    ")->fetchAll(PDO::FETCH_ASSOC);

    foreach ($brandCategoryRows as $brandCategory) {
        if ($categoryMatchesBrand($brandCategory, $selectedBrand)) {
            $selectedBrandCategoryIds[] = (int) $brandCategory['id'];
        }
    }
}

/*
|--------------------------------------------------------------------------
| Categories
|--------------------------------------------------------------------------
*/

$stmtCategories = $pdo->query("
    SELECT
        c.*,
        COUNT(p.id) AS product_count
    FROM product_categories c
    LEFT JOIN products p
        ON p.category_id = c.id
        AND p.is_active = 1
    WHERE c.is_active = 1
     AND c.slug NOT IN ('lampu-osram', 'lampu_osram')
    GROUP BY c.id
    ORDER BY
        c.sort_order ASC,
        c.name ASC
");

$categories =
    $stmtCategories->fetchAll(
        PDO::FETCH_ASSOC
    );

$categoriesForFilter = $categories;
if ($selectedBrand) {
    $categoriesForFilter = array_values(array_filter(
        $categories,
        static function (array $category) use ($categoryMatchesBrand, $selectedBrand): bool {
            return $categoryMatchesBrand($category, $selectedBrand);
        }
    ));

    if (
        $selectedCategory
        && !in_array(
            (int) $selectedCategory['id'],
            $selectedBrandCategoryIds,
            true
        )
    ) {
        $selectedCategory = null;
        $categorySlug = '';
    }
}

/*
|--------------------------------------------------------------------------
| Brands
|--------------------------------------------------------------------------
*/

$stmtBrands = $pdo->query("
    SELECT *
    FROM brands
    WHERE is_active = 1
    ORDER BY
        sort_order ASC,
        name ASC
");

$brands =
    $stmtBrands->fetchAll(
        PDO::FETCH_ASSOC
    );

/*
 * Tambahkan slug dan jumlah produk tanpa membutuhkan kolom brand_id.
 */
$brandProductCounts = [];

$countStmt = $pdo->query("
    SELECT
        c.id AS category_id,
        c.slug AS category_slug,
        c.name AS category_name,
        COUNT(p.id) AS product_count
    FROM product_categories c
    LEFT JOIN products p
        ON p.category_id = c.id
        AND p.is_active = 1
    WHERE c.is_active = 1
      AND c.slug NOT IN ('lampu-osram', 'lampu_osram')
    GROUP BY
        c.id,
        c.slug,
        c.name
");

$categoryProductCounts =
    $countStmt->fetchAll(PDO::FETCH_ASSOC);

foreach ($brands as &$brand) {

    $brand['slug'] = slugify(
        (string) ($brand['name'] ?? '')
    );

    $productCount = 0;

    foreach ($categoryProductCounts as $countRow) {
        $categoryForMatch = [
            'name' => (string) ($countRow['category_name'] ?? ''),
            'slug' => (string) ($countRow['category_slug'] ?? ''),
        ];

        if ($categoryMatchesBrand($categoryForMatch, $brand)) {
            $productCount +=
                (int) ($countRow['product_count'] ?? 0);
        }
    }

    $brand['product_count'] = $productCount;
}

unset($brand);

/*
|--------------------------------------------------------------------------
| Product Query
|--------------------------------------------------------------------------
*/

$where = [
    'p.is_active = 1'
];

$params = [];

if ($search !== '') {

    $where[] = "
        (
            p.name LIKE ?
            OR p.short_description LIKE ?
            OR p.description LIKE ?
            OR p.slug LIKE ?
        )
    ";

    $like =
        '%' .
        $search .
        '%';

    $params[] = $like;
    $params[] = $like;
    $params[] = $like;
    $params[] = $like;
}

if ($selectedCategory) {

    $where[] =
        'p.category_id = ?';

    $params[] =
        (int) $selectedCategory['id'];
}

if ($selectedBrand) {
    if ($selectedBrandCategoryIds !== []) {
        $brandPlaceholders = implode(',', array_fill(0, count($selectedBrandCategoryIds), '?'));
        $where[] = 'p.category_id IN (' . $brandPlaceholders . ')';
        foreach ($selectedBrandCategoryIds as $categoryId) {
            $params[] = $categoryId;
        }
    } else {
        $where[] = '1 = 0';
    }
}

/*
 * Menu Browse pada mega menu FDR. Jenis ban dapat diubah dari Admin > Konten Detail Ban.
 * Function/Size hanya mengarahkan pengguna ke area katalog tanpa memfilter data secara keliru.
 */
if (in_array($browseType, ['inner', 'tubetype', 'tubeless'], true)) {
    if ($hasFdrDetails) {
        $where[] = "EXISTS (SELECT 1 FROM fdr_product_details fd_filter WHERE fd_filter.product_id = p.id AND fd_filter.tire_type = ?)";
        $params[] = $browseType;
    } else {
        $fallbackTerms = [
            'inner' => "(LOWER(p.name) LIKE '%tube%' OR LOWER(COALESCE(p.short_description,'')) LIKE '%inner tire%')",
            'tubetype' => "(LOWER(COALESCE(p.description,'')) LIKE '%tubetype%' OR LOWER(COALESCE(p.description,'')) LIKE '%tube type%' OR LOWER(COALESCE(p.description,'')) LIKE '% tt %')",
            'tubeless' => "(LOWER(COALESCE(p.description,'')) LIKE '%tubeless%' OR LOWER(COALESCE(p.description,'')) LIKE '% tl %')",
        ];
        $where[] = $fallbackTerms[$browseType];
    }
}

/*
|--------------------------------------------------------------------------
| Count
|--------------------------------------------------------------------------
*/

$countSql = "
    SELECT COUNT(*)
    FROM products p
    WHERE " .
    implode(
        ' AND ',
        $where
    );

$stmtCount =
    $pdo->prepare(
        $countSql
    );

$stmtCount->execute(
    $params
);

$totalProducts =
    (int) $stmtCount->fetchColumn();

$totalPages =
    max(
        1,
        (int) ceil(
            $totalProducts /
            $perPage
        )
    );

if ($page > $totalPages) {
    $page = $totalPages;
}

$offset =
    ($page - 1) *
    $perPage;

/*
|--------------------------------------------------------------------------
| Product List
|--------------------------------------------------------------------------
*/

$fdrDetailSelect = $hasFdrDetails
    ? ", fd.listing_description AS fdr_listing_description, fd.logo_path AS fdr_logo_path, fd.tire_type AS fdr_tire_type, fd.sizes_text AS fdr_sizes_text"
    : '';
$fdrDetailJoin = $hasFdrDetails
    ? " LEFT JOIN fdr_product_details fd ON fd.product_id = p.id "
    : '';

$productSql = "
    SELECT
        p.*,
        c.name AS category_name,
        c.slug AS category_slug,
        b.name AS brand_name" . $fdrDetailSelect . "
    FROM products p

    LEFT JOIN product_categories c
        ON c.id = p.category_id

    " . $fdrDetailJoin . "

    LEFT JOIN brands b
        ON b.is_active = 1
        AND (
            LOWER(TRIM(b.name)) = LOWER(TRIM(c.name))
            OR LOWER(TRIM(c.name)) LIKE CONCAT('% ', LOWER(TRIM(b.name)))
        )

    WHERE " .
    implode(
        ' AND ',
        $where
    ) .
    "
    ORDER BY
        p.is_featured DESC,
        p.sort_order ASC,
        p.created_at DESC,
        p.id DESC

    LIMIT " .
    (int) $perPage .
    "
    OFFSET " .
    (int) $offset;

$stmtProducts =
    $pdo->prepare(
        $productSql
    );

$stmtProducts->execute(
    $params
);

$products =
    $stmtProducts->fetchAll(
        PDO::FETCH_ASSOC
    );

$catalogReviewSummaries = spm_marketplace_review_summary(array_map(static fn(array $row): int => (int)$row['id'], $products));

/*
|--------------------------------------------------------------------------
| Page Description
|--------------------------------------------------------------------------
*/

if ($selectedCategory) {

    $pageTitle =
        $selectedCategory['name'] .
        ' - Produk';

    $metaDescription =
        'Daftar produk kategori ' .
        $selectedCategory['name'] .
        ' dari ' .
        $siteName .
        '.';

} elseif ($selectedBrand) {

    $pageTitle =
        $selectedBrand['name'] .
        ' - Produk';

    $metaDescription =
        'Daftar produk brand ' .
        $selectedBrand['name'] .
        ' dari ' .
        $siteName .
        '.';

}

if (!$selectedCategory && !$selectedBrand && $browseType !== '') {
    $browseTitles = [
        'all' => 'All Products',
        'inner' => 'Inner Tire',
        'tubetype' => 'Tubetype Tire',
        'tubeless' => 'Tubeless Tire',
        'function' => 'Produk Berdasarkan Fungsi',
        'size' => 'Produk Berdasarkan Ukuran',
    ];
    $pageTitle = ($browseTitles[$browseType] ?? 'Katalog Ban') . ' | ' . $siteName;
    $metaDescription = 'Jelajahi ' . strtolower($browseTitles[$browseType] ?? 'katalog ban') . ' dalam katalog PT Star Parts Motor.';
}

$isFdrCatalogPage = ($selectedCategory && in_array((string)($selectedCategory['slug'] ?? ''), ['fdr-tire','fdr-ultimate','fdr-champion'], true))
    || in_array($browseType, ['inner','tubetype','tubeless'], true);
$fdrCatalogLine = $selectedCategory ? fdr_line_presentation((string)($selectedCategory['slug'] ?? '')) : fdr_line_presentation('fdr-tire');
$isOsramCatalogPage = $selectedCategory && (string)($selectedCategory['slug'] ?? '') === 'osram';
if ($isOsramCatalogPage) {
    $pageTitle = 'OSRAM Automotive Lighting | ' . $siteName;
    $metaDescription = 'Katalog lampu OSRAM di PT Star Parts Motor. Lihat model produk dan lengkapi informasi produk melalui admin.';
    $pageDescription = $metaDescription;
    $bodyClass = 'osram-catalog-page';
    $extraHead = (string)($extraHead ?? '') . '<link rel="stylesheet" href="' . e(base_url('assets/css/osram-products.css')) . '">';
}

$catalogTopBanners = [];
try {
    $catalogBannerStmt = $pdo->prepare(
        "SELECT id, title, subtitle, button_text, button_url, image, image_alt, image_link, video, placement
         FROM banners
         WHERE is_active = 1
           AND placement IN ('catalog_top', 'catalog_bottom')
         ORDER BY sort_order ASC, id DESC"
    );
    $catalogBannerStmt->execute();
    foreach ($catalogBannerStmt->fetchAll(PDO::FETCH_ASSOC) as $catalogBanner) {
        $catalogTopBanners[] = $catalogBanner;
    }
} catch (Throwable $e) {}

/*
|--------------------------------------------------------------------------
| Breadcrumb
|--------------------------------------------------------------------------
*/

$breadcrumbLabel =
    'Produk';

if ($selectedCategory) {
    $breadcrumbLabel =
        'Produk / ' .
        $selectedCategory['name'];
}

if ($selectedBrand) {
    $breadcrumbLabel =
        'Produk / ' .
        $selectedBrand['name'];
}

/*
|--------------------------------------------------------------------------
| Pagination URL
|--------------------------------------------------------------------------
*/

function products_page_url(
    int $pageNumber
): string {

    global
        $search,
        $categorySlug,
        $brandSlug,
        $browseType;

    $params = [];

    if ($search !== '') {
        $params['q'] =
            $search;
    }

    if ($categorySlug !== '') {
        $params['category'] =
            $categorySlug;
    }

    if ($brandSlug !== '') {
        $params['brand'] =
            $brandSlug;
    }
    if ($browseType !== '') {
        $params['browse'] = $browseType;
    }

    if ($pageNumber > 1) {
        $params['page'] =
            $pageNumber;
    }

    return
        base_url('products.php') .
        (
            $params
                ? '?' .
                    http_build_query(
                        $params
                    )
                : ''
        );
}

$pageUsesSwiper = !empty($catalogTopBanners);

include __DIR__ .
    '/includes/header.php';
require __DIR__ . '/includes/navbar.php';

?>

<main id="main-content">

    <!--
    |--------------------------------------------------------------------------
    | PAGE HERO
    |--------------------------------------------------------------------------
    -->

    <?php if ($isFdrCatalogPage): ?>
        <section class="fdr-catalog-hero">
            <div class="container">
                <div class="breadcrumb fdr-catalog-breadcrumb">
                    <a href="<?= e(site_url()); ?>">Beranda</a><span>/</span><a href="<?= e(site_url('products.php')); ?>">Produk</a><span>/</span><span><?= e($selectedCategory['name'] ?? ($browseType === 'all' ? 'All Products' : ($browseType === 'function' ? 'By Function' : ($browseType === 'size' ? 'By Size' : ($browseType === 'inner' ? 'Inner Tire' : ($browseType === 'tubetype' ? 'Tubetype Tire' : 'Tubeless Tire')))))); ?></span>
                </div>
                <img class="fdr-catalog-logo" src="<?= e(media_url('uploads/general/fdr-tire-logo-red.png')); ?>" alt="FDR Tire" loading="eager">
                <p><?= e(trim((string)($selectedCategory['description'] ?? 'Varian ban harian FDR yang tersedia dalam beragam kembangan dan ukuran serta dirancang untuk kenyamanan berkendara.'))); ?></p>
            </div>
        </section>
    <?php elseif ($isOsramCatalogPage): ?>
        <section class="osram-catalog-hero">
            <div class="container osram-catalog-hero-inner">
                <div class="osram-catalog-copy">
                    <div class="osram-breadcrumb"><a href="<?= e(site_url()); ?>">Beranda</a><span>/</span><a href="<?= e(site_url('products.php')); ?>">Produk</a><span>/</span><span>OSRAM</span></div>
                    <span class="osram-eyebrow"><span></span> AUTOMOTIVE LIGHTING</span>
                    <h1>OSRAM <em>Lighting</em></h1>
                    <p>Katalog lampu OSRAM yang tersedia di PT Star Parts Motor. Detail dan spesifikasi setiap model dapat dilengkapi melalui panel admin.</p>
                    <a class="osram-hero-button" href="#product-list">Jelajahi Produk <i class="fa-solid fa-arrow-down"></i></a>
                </div>
                <div class="osram-hero-art" aria-label="Foto produk lampu OSRAM">
                    <div class="osram-art-glow"></div>
                    <img src="<?= e(media_url('https://beta-career.starpartsmotor.com/OHS70.png')); ?>" alt="Produk lampu OSRAM" fetchpriority="high" decoding="async">
                    <span class="osram-art-chip"><i class="fa-solid fa-lightbulb"></i> OSRAM</span>
                </div>
            </div>
        </section>
    <?php endif; ?>

    <!--
    |--------------------------------------------------------------------------
    | PRODUCTS AREA
    |--------------------------------------------------------------------------
    -->

    <section
        class="section"
        id="product-list"
        style="padding-top:18px;"
    >

        <div class="container">

            <div
                class="products-layout<?= $isFdrCatalogPage ? ' fdr-catalog-layout' : ($isOsramCatalogPage ? ' osram-catalog-layout' : ''); ?>"
                style="
                    display:grid;
                    grid-template-columns:
                        250px
                        minmax(0,1fr);
                    gap:28px;
                    align-items:start;
                "
            >

                <!--
                |--------------------------------------------------------------------------
                | SIDEBAR FILTER
                |--------------------------------------------------------------------------
                -->

                <aside
                    class="product-filter-sidebar"
                    style="
                        background:#fff;
                        border:1px solid #e9e9e9;
                        border-radius:18px;
                        padding:20px;
                        position:sticky;
                        top:100px;
                    "
                >

                    <div
                        style="
                            display:flex;
                            align-items:center;
                            justify-content:space-between;
                            margin-bottom:18px;
                        "
                    >

                        <h3
                            style="
                                margin:0;
                                font:700 16px Poppins,sans-serif;
                            "
                        >
                            Filter
                        </h3>

                        <a
                            href="<?= e(
                                base_url('products.php')
                            ) ?>"
                            style="
                                font-size:10px;
                                color:#d90000;
                                font-weight:700;
                            "
                        >
                            Reset
                        </a>

                    </div>

                    <form
                        method="get"
                        action="<?= e(
                            base_url('products.php')
                        ) ?>"
                    >

                        <div
                            style="
                                display:flex;
                                flex-direction:column;
                                gap:9px;
                                margin-bottom:20px;
                            "
                        >

                            <label
                                style="
                                    font-size:10px;
                                    font-weight:700;
                                    color:#666;
                                "
                            >
                                Cari Produk
                            </label>

                            <input
                                type="text"
                                name="q"
                                value="<?= e(
                                    $search
                                ) ?>"
                                placeholder="Nama produk..."
                                style="
                                    width:100%;
                                    min-height:43px;
                                    padding:10px 12px;
                                    border:1px solid #ddd;
                                    border-radius:10px;
                                    outline:none;
                                    font-size:12px;
                                "
                            >

                        </div>

                        <div
                            style="
                                display:flex;
                                flex-direction:column;
                                gap:9px;
                                margin-bottom:20px;
                            "
                        >

                            <label
                                style="
                                    font-size:10px;
                                    font-weight:700;
                                    color:#666;
                                "
                            >
                                Brand
                            </label>

                            <select
                                name="brand"
                                onchange="var categoryField=this.form.elements.category;if(categoryField){categoryField.value='';}this.form.submit()"
                                style="
                                    width:100%;
                                    min-height:43px;
                                    padding:10px 12px;
                                    border:1px solid #ddd;
                                    border-radius:10px;
                                    background:#fff;
                                    font-size:12px;
                                    outline:none;
                                "
                            >

                                <option value="">
                                    Semua Brand
                                </option>

                                <?php foreach (
                                    $brands
                                    as $brand
                                ): ?>

                                    <option
                                        value="<?= e(
                                            $brand['slug']
                                        ) ?>"
                                        <?= (
                                            $brandSlug ===
                                            $brand['slug']
                                        )
                                            ? 'selected'
                                            : ''
                                        ?>
                                    >
                                        <?= e(
                                            $brand['name']
                                        ) ?>

                                        (
                                        <?= number_format(
                                            (int) $brand['product_count'],
                                            0,
                                            ',',
                                            '.'
                                        ) ?>
                                        )

                                    </option>

                                <?php endforeach; ?>

                            </select>

                        </div>

                        <div
                            style="
                                display:flex;
                                flex-direction:column;
                                gap:9px;
                                margin-bottom:20px;
                            "
                        >

                            <label
                                style="
                                    font-size:10px;
                                    font-weight:700;
                                    color:#666;
                                "
                            >
                                Kategori
                            </label>

                            <select
                                name="category"
                                onchange="this.form.submit()"
                                style="
                                    width:100%;
                                    min-height:43px;
                                    padding:10px 12px;
                                    border:1px solid #ddd;
                                    border-radius:10px;
                                    background:#fff;
                                    font-size:12px;
                                    outline:none;
                                "
                            >

                                <option value="">
                                    Semua Kategori
                                </option>

                                <?php foreach (
                                    $categoriesForFilter
                                    as $category
                                ): ?>

                                    <option
                                        value="<?= e(
                                            $category['slug']
                                        ) ?>"
                                        <?= (
                                            $categorySlug ===
                                            $category['slug']
                                        )
                                            ? 'selected'
                                            : ''
                                        ?>
                                    >
                                        <?= e(
                                            $category['name']
                                        ) ?>

                                        (
                                        <?= number_format(
                                            (int) $category['product_count'],
                                            0,
                                            ',',
                                            '.'
                                        ) ?>
                                        )

                                    </option>

                                <?php endforeach; ?>

                            </select>

                        </div>

                        <div
                            style="
                                display:flex;
                                flex-direction:column;
                                gap:9px;
                                margin-bottom:20px;
                            "
                        >

                            <label
                                style="
                                    font-size:10px;
                                    font-weight:700;
                                    color:#666;
                                "
                            >
                                Jenis / Browse
                            </label>

                            <select
                                name="browse"
                                onchange="this.form.submit()"
                                style="
                                    width:100%;
                                    min-height:43px;
                                    padding:10px 12px;
                                    border:1px solid #ddd;
                                    border-radius:10px;
                                    background:#fff;
                                    font-size:12px;
                                    outline:none;
                                "
                            >
                                <option value="">Semua Produk</option>
                                <option value="all" <?= $browseType === 'all' ? 'selected' : ''; ?>>All Products</option>
                                <option value="inner" <?= $browseType === 'inner' ? 'selected' : ''; ?>>Inner Tire</option>
                                <option value="tubetype" <?= $browseType === 'tubetype' ? 'selected' : ''; ?>>Tubetype Tire</option>
                                <option value="tubeless" <?= $browseType === 'tubeless' ? 'selected' : ''; ?>>Tubeless Tire</option>
                            </select>

                        </div>

                        <button
                            type="submit"
                            class="btn btn-primary"
                            style="width:100%;"
                        >
                            <i class="fa-solid fa-magnifying-glass"></i>
                            Terapkan Filter
                        </button>

                    </form>

                </aside>

                <!--
                |--------------------------------------------------------------------------
                | PRODUCT RESULTS
                |--------------------------------------------------------------------------
                -->

                <div>

                    <!-- Result Header -->

                    <div
                        style="
                            display:flex;
                            align-items:center;
                            justify-content:space-between;
                            gap:15px;
                            margin-bottom:20px;
                        "
                    >

                        <div>

                            <h2
                                style="
                                    margin:0;
                                    font:700 21px Poppins,sans-serif;
                                "
                            >
                                Produk
                            </h2>

                            <p
                                style="
                                    margin:5px 0 0;
                                    color:#888;
                                    font-size:11px;
                                "
                            >
                                Menampilkan

                                <?= number_format(
                                    count($products),
                                    0,
                                    ',',
                                    '.'
                                ) ?>

                                dari

                                <?= number_format(
                                    $totalProducts,
                                    0,
                                    ',',
                                    '.'
                                ) ?>

                                produk
                            </p>

                        </div>

                        <?php if (
                            $selectedCategory ||
                            $selectedBrand ||
                            $search !== ''
                        ): ?>

                            <div
                                style="
                                    display:flex;
                                    flex-wrap:wrap;
                                    gap:6px;
                                    justify-content:flex-end;
                                "
                            >

                                <?php if (
                                    $search !== ''
                                ): ?>

                                    <span
                                        style="
                                            padding:6px 9px;
                                            border-radius:999px;
                                            background:#fff0f0;
                                            color:#d90000;
                                            font-size:10px;
                                            font-weight:700;
                                        "
                                    >
                                        Search:
                                        <?= e(
                                            $search
                                        ) ?>
                                    </span>

                                <?php endif; ?>

                                <?php if (
                                    $selectedCategory
                                ): ?>

                                    <span
                                        style="
                                            padding:6px 9px;
                                            border-radius:999px;
                                            background:#f3f3f3;
                                            color:#666;
                                            font-size:10px;
                                            font-weight:700;
                                        "
                                    >
                                        <?= e(
                                            $selectedCategory['name']
                                        ) ?>
                                    </span>

                                <?php endif; ?>

                                <?php if (
                                    $selectedBrand
                                ): ?>

                                    <span
                                        style="
                                            padding:6px 9px;
                                            border-radius:999px;
                                            background:#f3f3f3;
                                            color:#666;
                                            font-size:10px;
                                            font-weight:700;
                                        "
                                    >
                                        <?= e(
                                            $selectedBrand['name']
                                        ) ?>
                                    </span>

                                <?php endif; ?>

                            </div>

                        <?php endif; ?>

                    </div>

                    <?php if (
                        !$products
                    ): ?>

                        <div
                            class="empty-state"
                            style="
                                background:#fff;
                                border:1px solid #e9e9e9;
                                border-radius:18px;
                                padding:70px 25px;
                            "
                        >

                            <i
                                class="fa-solid fa-box-open"
                                style="
                                    display:block;
                                    font-size:42px;
                                    color:#ccc;
                                    margin-bottom:15px;
                                "
                            ></i>

                            <h3
                                style="
                                    margin:0 0 6px;
                                    font:700 17px Poppins,sans-serif;
                                    color:#555;
                                "
                            >
                                <?= ($search !== '' || $categorySlug !== '' || $brandSlug !== '' || in_array($browseType, ['inner','tubetype','tubeless'], true)) ? 'Produk tidak ditemukan' : 'Katalog produk sedang disiapkan'; ?>
                            </h3>

                            <p
                                style="
                                    margin:0 auto;
                                    max-width:460px;
                                    color:#777;
                                    font-size:12px;
                                    line-height:1.8;
                                "
                            >
                                <?php if ($search !== '' || $categorySlug !== '' || $brandSlug !== '' || in_array($browseType, ['inner','tubetype','tubeless'], true)): ?>
                                    Belum ada produk yang sesuai dengan pencarian atau filter yang dipilih. Anda tetap dapat melihat materi katalog FDR 2026 atau menghubungi tim kami untuk informasi produk.
                                <?php else: ?>
                                    Daftar produk digital sedang dilengkapi. Sementara itu, buka materi katalog FDR 2026 atau hubungi tim kami untuk menanyakan tipe, ukuran, dan ketersediaan produk.
                                <?php endif; ?>
                            </p>

                            <a
                                href="<?= e(base_url('products.php#catalog')) ?>"
                                class="btn btn-primary"
                                style="margin-top:18px;"
                            >
                                <i class="fa-solid fa-book-open"></i>
                                Lihat Katalog FDR 2026
                            </a>

                        </div>

                    <?php else: ?>

                        <!-- Product Grid -->

                        <div
                            class="product-grid<?= $isFdrCatalogPage ? ' fdr-product-grid' : ($isOsramCatalogPage ? ' osram-product-grid' : ''); ?>"
                            style="
                                display:grid;
                                grid-template-columns:
                                    repeat(<?= ($isFdrCatalogPage || $isOsramCatalogPage) ? 4 : 3; ?>,minmax(0,1fr));
                                gap:20px;
                            "
                        >

                            <?php foreach (
                                $products
                                as $product
                            ): ?>

                                <?php

                                $productImage =
                                    $product['image']
                                    ??
                                    '';

                                $productUrl =
                                    product_url((string)$product['slug']);
                                $catalogVariants = spm_ecom_product_variants((int)$product['id']);
                                $catalogPricedVariants = array_values(array_filter($catalogVariants, static fn(array $v): bool => is_numeric($v['retail_price'] ?? null) && (float)$v['retail_price'] > 0));
                                usort($catalogPricedVariants, static fn(array $a, array $b): int => ((float)$a['retail_price']) <=> ((float)$b['retail_price']));
                                $catalogMinPrice = $catalogPricedVariants ? (float)$catalogPricedVariants[0]['retail_price'] : 0.0;
                                $catalogReview = $catalogReviewSummaries[(int)$product['id']] ?? null;

                                ?>

                                <article
                                    class="product-card<?= $isOsramCatalogPage ? ' osram-product-card' : ''; ?>"
                                >

                                    <?php if ($isFdrCatalogPage): ?>
                                    <div class="product-card-image fdr-card-image">
                                    <?php else: ?>
                                    <a href="<?= e($productUrl); ?>" class="product-card-image<?= $isOsramCatalogPage ? ' osram-product-card-image' : ''; ?>">
                                    <?php endif; ?>

                                        <?php if (
                                            $productImage !== ''
                                        ): ?>

                                            <img
                                                src="<?= e(
                                                    media_url(
                                                        $productImage
                                                    )
                                                ) ?>"
                                                <?= media_image_attrs(
                                                    $productImage,
                                                    (string) $product['name'],
                                                    null,
                                                    'lazy',
                                                    false,
                                                    '(max-width: 600px) 50vw, (max-width: 900px) 33vw, 25vw'
                                                ) ?>
                                            >

                                        <?php else: ?>

                                            <div
                                                style="
                                                    width:100%;
                                                    height:100%;
                                                    min-height:230px;
                                                    display:grid;
                                                    place-items:center;
                                                    color:#ccc;
                                                "
                                            >
                                                <i
                                                    class="fa-solid fa-box-open"
                                                    style="font-size:38px;"
                                                ></i>
                                            </div>

                                        <?php endif; ?>

                                        <?php if (
                                            (int) (
                                                $product[
                                                    'is_featured'
                                                ]
                                                ??
                                                0
                                            ) === 1
                                        ): ?>

                                            <span
                                                style="
                                                    position:absolute;
                                                    top:12px;
                                                    left:12px;
                                                    z-index:2;
                                                    padding:6px 9px;
                                                    background:#d90000;
                                                    color:#fff;
                                                    border-radius:999px;
                                                    font-size:9px;
                                                    font-weight:700;
                                                "
                                            >
                                                <i class="fa-solid fa-star"></i>
                                                Unggulan
                                            </span>

                                        <?php endif; ?>

                                        <?php if ($isFdrCatalogPage): ?>
                                            <?php $fdrExternalBuyUrl = $productUrl . '#purchase'; ?>
                                            <a class="fdr-card-image-hitarea" href="<?= e($productUrl); ?>" aria-label="Detail <?= e((string)$product['name']); ?>"></a>
                                            <div class="fdr-card-hover-actions">
                                                <a href="<?= e($fdrExternalBuyUrl); ?>" class="fdr-card-action-buy">BUY NOW</a>
                                                <a href="<?= e($productUrl); ?>" class="fdr-card-action-details">DETAILS</a>
                                            </div>
                                        </div>
                                        <?php else: ?>
                                    </a>
                                        <?php endif; ?>

                                    <div
                                        class="product-card-content<?= $isFdrCatalogPage ? ' fdr-product-card-content' : ($isOsramCatalogPage ? ' osram-product-card-content' : ''); ?>"
                                    >
                                        <div class="spm-product-card-heading">
                                            <div class="spm-product-card-logo-slot">
                                        <?php if ($isFdrCatalogPage && (str_starts_with((string)($product['category_slug'] ?? ''), 'fdr-') || $browseType !== '')): ?>
                                            <img class="fdr-card-logo" src="<?= e(media_url(trim((string)($product['fdr_logo_path'] ?? '')) !== '' ? (string)$product['fdr_logo_path'] : 'uploads/general/fdr-tire-logo-red.png')); ?>" alt="FDR Tire" loading="lazy">
                                        <?php endif; ?>

                                            </div>
                                            <div class="spm-product-card-meta">
                                        <?php if ($isOsramCatalogPage): ?>
                                            <div class="osram-product-brand">OSRAM AUTOMOTIVE LIGHTING</div>
                                        <?php elseif (
                                            !empty(
                                                $product[
                                                    'brand_name'
                                                ]
                                            )
                                        ): ?>

                                            <div
                                                style="
                                                    margin-bottom:6px;
                                                    color:#d90000;
                                                    font-size:9px;
                                                    font-weight:800;
                                                    text-transform:uppercase;
                                                    letter-spacing:.6px;
                                                "
                                            >
                                                <?= e(
                                                    $product[
                                                        'brand_name'
                                                    ]
                                                ) ?>
                                            </div>

                                        <?php endif; ?>

                                        <?php if (!$isOsramCatalogPage && !empty($product['category_name'])): ?>

                                            <div
                                                class="spm-product-card-category"
                                                style="
                                                    margin-bottom:7px;
                                                    color:#999;
                                                    font-size:9px;
                                                    font-weight:600;
                                                "
                                            >
                                                <?= e(
                                                    $product[
                                                        'category_name'
                                                    ]
                                                ) ?>
                                            </div>

                                        <?php endif; ?>
                                            </div>

                                        <h3
                                            style="
                                                margin:0;
                                                font:700 16px/1.45 Poppins,sans-serif;
                                            "
                                        >

                                            <a
                                                href="<?= e(
                                                    $productUrl
                                                ) ?>"
                                            >
                                                <?= e(
                                                    $product['name']
                                                ) ?>
                                            </a>

                                        </h3>
                                        </div>

                                        <div class="spm-product-card-summary">
                                        <?php if (
                                            trim((string)($product['fdr_listing_description'] ?? '')) !== ''
                                            || !empty($product['short_description'])
                                        ): ?>

                                            <p
                                                style="
                                                    margin:8px 0 0;
                                                    color:#777;
                                                    font-size:11px;
                                                    line-height:1.7;
                                                "
                                            >
                                                <?= e(
                                                    excerpt(
                                                        fdr_hide_price_amounts(
                                                            trim((string)($product['fdr_listing_description'] ?? '')) !== ''
                                                                ? (string)$product['fdr_listing_description']
                                                                : (string)($product['short_description'] ?? '')
                                                        ),
                                                        130
                                                    )
                                                ) ?>
                                            </p>

                                        <?php elseif ($isOsramCatalogPage): ?>
                                            <p class="osram-product-placeholder">Deskripsi produk dapat Anda lengkapi melalui Admin &rarr; Produk.</p>
                                        <?php endif; ?>

                                        <?php if ($isFdrCatalogPage): ?>
                                            <?php $cardFitment = spm_fdr_fitment_for_product_name((string)$product['name']); ?>
                                            <?php if ($cardFitment): ?>
                                                <p class="spm-fdr-card-fitment"><i class="fa-solid fa-motorcycle"></i> Cocok untuk: <?= e(implode(', ', array_map(static fn(array $v): string => trim((string)$v['make'] . ' ' . (string)$v['model']), array_slice($cardFitment, 0, 2)))); ?><?= count($cardFitment) > 2 ? ' +' . (count($cardFitment) - 2) . ' motor' : ''; ?></p>
                                            <?php else: ?>
                                                <p class="spm-fdr-card-fitment muted"><i class="fa-solid fa-circle-info"></i> Data kecocokan motor belum tersedia di panduan.</p>
                                            <?php endif; ?>
                                        <?php endif; ?>
                                        </div>
                                        <div class="spm-catalog-price-line"><?php if($catalogMinPrice>0): ?><span>Mulai</span><strong><?=e(spm_ecom_money_inclusive($catalogMinPrice))?></strong><?php else: ?><strong class="spm-catalog-price-pending">Harga belum tersedia</strong><?php endif; ?></div>
                                        <div class="spm-catalog-rating"><?=spm_marketplace_render_rating($catalogReview)?></div>
                                        <?php $catalogWaNumber=normalize_indonesian_phone(get_setting('whatsapp',''),true); ?>
                                        <div class="spm-product-card-actions<?= $isOsramCatalogPage ? ' spm-osram-card-actions' : ''; ?><?= $catalogWaNumber === '' ? ' spm-product-card-actions-no-wa' : ''; ?>">
                                        <?php if($catalogWaNumber!==''): ?>
                                            <?php $catalogWaFirst=(string)($catalogVariants[0]['variant_label']??''); $catalogWaMessage='Halo Starparts Motor, saya ingin konsultasi produk '.(string)$product['name'].(!empty($product['category_name'])?' dari kategori '.(string)$product['category_name']:'').($catalogWaFirst!==''?' dengan ukuran/varian '.$catalogWaFirst:'').'. Mohon informasi harga dan ketersediaannya.'; ?>
                                            <div class="spm-product-wa-box" data-spm-product-wa data-phone="<?=e($catalogWaNumber)?>" data-product="<?=e((string)$product['name'])?>" data-category="<?=e((string)($product['category_name']??''))?>">
                                                <?php if($catalogVariants): ?><label>Pilih ukuran untuk konsultasi</label><select data-spm-wa-variant aria-label="Pilih ukuran <?=e((string)$product['name'])?>"><?php foreach($catalogVariants as $waVariant): ?><option value="<?=e((string)($waVariant['variant_label']??''))?>"><?=e((string)($waVariant['variant_label']??'Variasi'))?></option><?php endforeach; ?></select><?php endif; ?>
                                                <a class="spm-product-wa-button" data-spm-wa-link aria-label="Konsultasi melalui WhatsApp" title="Konsultasi melalui WhatsApp" href="<?=e(get_whatsapp_link($catalogWaMessage))?>" target="_blank" rel="noopener"><i class="fa-brands fa-whatsapp"></i> WhatsApp</a>
                                            </div>
                                        <?php endif; ?>

                                        <?php if ($isOsramCatalogPage): ?>
                                            <?php $osramBuyUrl = $productUrl . '#purchase'; ?>
                                            <div class="osram-product-actions">
                                                <a href="<?= e($productUrl); ?>" class="osram-details-button">DETAILS <i class="fa-solid fa-arrow-right"></i></a>
                                                <a href="<?= e($osramBuyUrl); ?>" class="osram-buy-button">BUY NOW <i class="fa-solid fa-cart-shopping"></i></a>
                                            </div>
                                        <?php else: ?>
                                            <div class="spm-product-card-detail-row">
                                                <a href="<?= e($productUrl); ?>" class="btn btn-primary spm-product-card-detail-button" aria-label="Lihat detail produk" title="Lihat Produk"><i class="fa-solid fa-arrow-right"></i> Detail</a>
                                            </div>
                                        <?php endif; ?>
                                        </div>

                                    </div>

                                </article>

                            <?php endforeach; ?>

                        </div>

                        <!-- Pagination -->

                        <?php if (
                            $totalPages > 1
                        ): ?>

                            <nav
                                aria-label="Pagination produk"
                                style="
                                    display:flex;
                                    align-items:center;
                                    justify-content:center;
                                    gap:6px;
                                    flex-wrap:wrap;
                                    margin-top:30px;
                                "
                            >

                                <?php if (
                                    $page > 1
                                ): ?>

                                    <a
                                        href="<?= e(
                                            products_page_url(
                                                $page - 1
                                            )
                                        ) ?>"
                                        style="
                                            min-width:38px;
                                            height:38px;
                                            padding:0 11px;
                                            border-radius:10px;
                                            display:inline-flex;
                                            align-items:center;
                                            justify-content:center;
                                            background:#fff;
                                            border:1px solid #e5e5e5;
                                            color:#555;
                                            font-size:11px;
                                            font-weight:700;
                                        "
                                    >
                                        <i
                                            class="fa-solid fa-chevron-left"
                                        ></i>
                                    </a>

                                <?php endif; ?>

                                <?php

                                $startPage =
                                    max(
                                        1,
                                        $page - 2
                                    );

                                $endPage =
                                    min(
                                        $totalPages,
                                        $page + 2
                                    );

                                if (
                                    $startPage > 1
                                ):

                                ?>

                                    <a
                                        href="<?= e(
                                            products_page_url(1)
                                        ) ?>"
                                        style="
                                            min-width:38px;
                                            height:38px;
                                            padding:0 11px;
                                            border-radius:10px;
                                            display:inline-flex;
                                            align-items:center;
                                            justify-content:center;
                                            background:#fff;
                                            border:1px solid #e5e5e5;
                                            color:#555;
                                            font-size:11px;
                                            font-weight:700;
                                        "
                                    >
                                        1
                                    </a>

                                    <?php if (
                                        $startPage > 2
                                    ): ?>

                                        <span
                                            style="
                                                color:#aaa;
                                                padding:0 3px;
                                            "
                                        >
                                            ...
                                        </span>

                                    <?php endif; ?>

                                <?php endif; ?>

                                <?php for (
                                    $pageNumber =
                                        $startPage;
                                    $pageNumber <=
                                        $endPage;
                                    $pageNumber++
                                ): ?>

                                    <a
                                        href="<?= e(
                                            products_page_url(
                                                $pageNumber
                                            )
                                        ) ?>"
                                        style="
                                            min-width:38px;
                                            height:38px;
                                            padding:0 11px;
                                            border-radius:10px;
                                            display:inline-flex;
                                            align-items:center;
                                            justify-content:center;
                                            font-size:11px;
                                            font-weight:700;
                                            <?= $pageNumber === $page
                                                ? 'background:#d90000;color:#fff;border:1px solid #d90000;box-shadow:0 6px 15px rgba(217,0,0,.18);'
                                                : 'background:#fff;color:#555;border:1px solid #e5e5e5;'
                                            ?>
                                        "
                                    >
                                        <?= $pageNumber ?>
                                    </a>

                                <?php endfor; ?>

                                <?php if (
                                    $endPage <
                                    $totalPages
                                ): ?>

                                    <?php if (
                                        $endPage <
                                        $totalPages - 1
                                    ): ?>

                                        <span
                                            style="
                                                color:#aaa;
                                                padding:0 3px;
                                            "
                                        >
                                            ...
                                        </span>

                                    <?php endif; ?>

                                    <a
                                        href="<?= e(
                                            products_page_url(
                                                $totalPages
                                            )
                                        ) ?>"
                                        style="
                                            min-width:38px;
                                            height:38px;
                                            padding:0 11px;
                                            border-radius:10px;
                                            display:inline-flex;
                                            align-items:center;
                                            justify-content:center;
                                            background:#fff;
                                            border:1px solid #e5e5e5;
                                            color:#555;
                                            font-size:11px;
                                            font-weight:700;
                                        "
                                    >
                                        <?= $totalPages ?>
                                    </a>

                                <?php endif; ?>

                                <?php if (
                                    $page <
                                    $totalPages
                                ): ?>

                                    <a
                                        href="<?= e(
                                            products_page_url(
                                                $page + 1
                                            )
                                        ) ?>"
                                        style="
                                            min-width:38px;
                                            height:38px;
                                            padding:0 11px;
                                            border-radius:10px;
                                            display:inline-flex;
                                            align-items:center;
                                            justify-content:center;
                                            background:#fff;
                                            border:1px solid #e5e5e5;
                                            color:#555;
                                            font-size:11px;
                                            font-weight:700;
                                        "
                                    >
                                        <i
                                            class="fa-solid fa-chevron-right"
                                        ></i>
                                    </a>

                                <?php endif; ?>

                            </nav>

                        <?php endif; ?>

                    <?php endif; ?>

                </div>

            </div>

        </div>

    </section>

    <?php if (!empty($catalogTopBanners)): ?>
    <section class="section spm-catalog-page-section" id="catalog">
        <div class="container">
            <div class="spm-catalog-page-panel">
                <?php if (!empty($catalogTopBanners)): ?>
                    <?php
                    $firstCatalogBanner = $catalogTopBanners[0];
                    $firstTitle = trim((string)($firstCatalogBanner['title'] ?? ''));
                    $firstSubtitle = trim((string)($firstCatalogBanner['subtitle'] ?? ''));
                    $firstButtonText = trim((string)($firstCatalogBanner['button_text'] ?? ''));
                    $firstButtonUrl = trim((string)($firstCatalogBanner['button_url'] ?? ''));
                    $firstButtonFinalUrl = $firstButtonUrl !== '' ? (preg_match('~^https?://~i', $firstButtonUrl) ? $firstButtonUrl : base_url(ltrim($firstButtonUrl, '/'))) : '';
                    ?>
                    <div class="spm-catalog-grid spm-catalog-dynamic-banner" data-catalog-copy>
                        <div class="spm-catalog-copy">
                            <div class="section-kicker">MATERI KATALOG</div>
                            <h2 class="section-title" data-catalog-title><?= nl2br(e($firstTitle !== '' ? $firstTitle : 'Katalog FDR 2026')); ?></h2>
                            <p class="section-description" data-catalog-subtitle style="margin-left:0;text-align:left;"><?= nl2br(e($firstSubtitle)); ?></p>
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
                                                    <video class="spm-catalog-cover spm-catalog-cover-light" autoplay muted loop playsinline preload="<?= $bannerIndex === 0 ? 'auto' : 'metadata'; ?>"><source src="<?= e(media_url($catalogVideo)); ?>" type="video/mp4"></video>
                                                <?php elseif ($catalogImage !== ''): ?>
                                                    <img class="spm-catalog-cover spm-catalog-cover-light" src="<?= e(media_url($catalogImage)); ?>" alt="<?= e(trim((string)($catalogBanner['image_alt'] ?? '')) !== '' ? trim((string)$catalogBanner['image_alt']) : ($catalogTitle ?: 'Banner katalog')); ?>" loading="<?= $bannerIndex === 0 ? 'eager' : 'lazy'; ?>">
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
                <?php endif; ?>
            </div>
        </div>
    </section>
    <?php endif; ?>

    <!--
    |--------------------------------------------------------------------------
    | CTA
    |--------------------------------------------------------------------------
    -->

    <section
        class="section section-dark"
        style="
            padding-top:65px;
            padding-bottom:65px;
        "
    >

        <div class="container">

            <div
                style="
                    display:flex;
                    align-items:center;
                    justify-content:space-between;
                    gap:30px;
                    flex-wrap:wrap;
                "
            >

                <div>

                    <div class="section-kicker">
                        PARTNER WITH US
                    </div>

                    <h2
                        style="
                            margin:7px 0 0;
                            color:#fff;
                            font:700 28px Poppins,sans-serif;
                        "
                    >
                        Butuh informasi produk lebih lengkap?
                    </h2>

                    <p
                        style="
                            margin:8px 0 0;
                            color:rgba(255,255,255,.65);
                            font-size:12px;
                            line-height:1.7;
                            max-width:600px;
                        "
                    >
                        Hubungi tim Star Parts Motor untuk informasi
                        produk, kebutuhan distribusi, dan kerja sama.
                    </p>

                </div>

                <?php

                $whatsapp =
                    get_setting(
                        'whatsapp',
                        ''
                    );

                $whatsappNumber =
                    preg_replace(
                        '/[^0-9]/',
                        '',
                        (string) $whatsapp
                    );

                $whatsappUrl = '';

                if (
                    $whatsappNumber !== ''
                ) {

                    $whatsappUrl =
                        'https://wa.me/' .
                        $whatsappNumber .
                        '?text=' .
                        rawurlencode(
                            get_whatsapp_message()
                        );
                }

                ?>

                <?php if (
                    $whatsappUrl !== ''
                ): ?>

                    <a
                        href="<?= e(
                            $whatsappUrl
                        ) ?>"
                        target="_blank"
                        rel="noopener noreferrer"
                        class="btn btn-primary"
                    >
                        <i class="fa-brands fa-whatsapp"></i>
                        Hubungi Kami
                    </a>

                <?php else: ?>

                    <a
                        href="<?= e(
                            base_url('contact.php')
                        ) ?>"
                        class="btn btn-primary"
                    >
                        <i class="fa-solid fa-envelope"></i>
                        Hubungi Kami
                    </a>

                <?php endif; ?>

            </div>

        </div>

    </section>

</main>

?>
<style>.spm-fdr-card-fitment{margin:9px 0 0!important;padding:8px 9px;border-radius:7px;background:#f7f8fa;color:#48566a;font-size:10px!important;line-height:1.55!important}.spm-fdr-card-fitment i{color:#c82027;margin-right:4px}.spm-fdr-card-fitment.muted{color:#8993a1}</style>
<style>
.spm-catalog-price-line{display:flex;align-items:baseline;gap:6px;margin-top:10px;color:#7a8493;font-size:10px}.spm-catalog-price-line strong{color:#c82027;font-size:16px;font-weight:900}.spm-catalog-price-pending{color:#8a94a3!important;font-size:11px!important}.spm-catalog-rating{display:flex;align-items:center;gap:5px;flex-wrap:wrap;margin-top:5px;min-height:16px}.spm-catalog-rating .spm-review-stars{color:#f3b51b;letter-spacing:1px;font-size:13px}.spm-catalog-rating .spm-review-rating,.spm-catalog-rating .spm-review-count,.spm-catalog-rating .spm-review-empty{font-size:10px;color:#748093}
.spm-product-card-actions{display:grid;grid-template-columns:repeat(2,minmax(0,1fr));align-items:stretch;gap:7px;width:100%;margin-top:auto;padding-top:12px}
.spm-product-wa-box{display:contents}.spm-product-wa-box label,.spm-product-wa-box select{grid-column:1/-1}.spm-product-wa-box label{font-size:10px;font-weight:800;color:#596579}.spm-product-wa-box select{width:100%;min-height:36px;box-sizing:border-box;border:1px solid #e1e6ec;border-radius:8px;padding:6px 8px;font-size:11px;background:#fff}.spm-product-wa-button,.spm-product-card-detail-button{display:flex;align-items:center;justify-content:center;gap:4px;width:100%;min-width:0;min-height:36px;box-sizing:border-box;padding:5px 4px;border-radius:7px;color:#fff;text-decoration:none;text-align:center;font-size:9px;font-weight:850;line-height:1.2;white-space:nowrap}.spm-product-wa-button{grid-column:1;background:#16a34a}.spm-product-wa-button:hover{background:#12813b;color:#fff}.spm-product-card-detail-row{grid-column:2;width:100%;margin:0}.spm-product-card-detail-button{background:#c82027!important}.spm-product-card-detail-button:hover{background:#a9151d!important}.spm-product-card-actions-no-wa .spm-product-card-detail-row{grid-column:1/-1}
#product-list .product-card-content .spm-product-wa-button,#product-list .product-card-content .spm-product-card-detail-button,#product-list .fdr-product-card-content .spm-product-wa-button,#product-list .fdr-product-card-content .spm-product-card-detail-button{min-height:36px!important}
.spm-osram-card-actions{grid-template-columns:minmax(0,1fr)}.spm-osram-card-actions .spm-product-wa-box{display:grid;grid-column:1;gap:7px}.spm-osram-card-actions .spm-product-wa-box label,.spm-osram-card-actions .spm-product-wa-box select{grid-column:auto}.spm-osram-card-actions .spm-product-wa-button{grid-column:auto}.spm-osram-card-actions .osram-product-actions{grid-column:1/-1;display:grid;grid-template-columns:repeat(2,minmax(0,1fr));gap:7px;margin:0;padding-top:0}.spm-osram-card-actions .osram-product-actions>a{display:inline-flex;align-items:center;justify-content:center;box-sizing:border-box;min-width:0;width:100%;padding:0 7px;text-align:center}
@media(max-width:600px){.spm-product-card-actions{gap:6px;padding-top:9px}.spm-product-wa-button,.spm-product-card-detail-button{min-height:34px!important;padding:4px 3px;font-size:8px}.spm-osram-card-actions .osram-product-actions{gap:6px}.spm-osram-card-actions .osram-product-actions>a{font-size:8px;padding:0 5px}}
</style>
<script>
(function(){document.querySelectorAll('[data-spm-product-wa]').forEach(function(box){var link=box.querySelector('[data-spm-wa-link]'),select=box.querySelector('[data-spm-wa-variant]');if(!link)return;function update(){var p=box.dataset.product||'produk Starparts',c=box.dataset.category||'',v=select?select.value:'',message='Halo Starparts Motor, saya ingin konsultasi produk '+p+(c?' dari kategori '+c:'')+(v?' dengan ukuran/varian '+v:'')+'. Mohon informasi harga dan ketersediaannya.';link.href='https://wa.me/'+box.dataset.phone+'?text='+encodeURIComponent(message);}if(select)select.addEventListener('change',update);update();});})();
</script>
<?php
include __DIR__ .
    '/includes/footer.php';
?>