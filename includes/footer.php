<?php
// =========================================================
// includes/footer.php
// Footer & JavaScript loader PT Star Parts Motor
// =========================================================

declare(strict_types=1);

require_once dirname(__DIR__) . '/config.php';
require_once __DIR__ . '/functions.php';


/*
|--------------------------------------------------------------------------
| SITE DATA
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

$logo = trim(
    (string) get_setting(
        'site_logo',
        ''
    )
);
if ($logo === '') { $logo = 'uploads/general/star-parts-motor-logo.png'; }

$address = trim(
    (string) get_setting(
        'address',
        ''
    )
);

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

$email = trim(
    (string) get_setting(
        'email',
        ''
    )
);

$footerText = trim(
    (string) get_setting(
        'footer_text',
        '© PT Star Parts Motor'
    )
);


/*
|--------------------------------------------------------------------------
| LOGO URL
|--------------------------------------------------------------------------
*/

$logoUrl = '';

if ($logo !== '') {

    $logoUrl =
        media_url($logo);
}


/*
|--------------------------------------------------------------------------
| WHATSAPP
|--------------------------------------------------------------------------
*/

$whatsappNumber = '';

if ($whatsapp !== '') {

    $whatsappNumber =
        preg_replace(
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
| SOCIAL MEDIA
|--------------------------------------------------------------------------
*/

$facebookUrl = trim(
    (string) get_setting(
        'facebook_url',
        ''
    )
);

$instagramUrl = trim(
    (string) get_setting(
        'instagram_url',
        ''
    )
);

$youtubeUrl = trim(
    (string) get_setting(
        'youtube_url',
        ''
    )
);

$linkedinUrl = trim(
    (string) get_setting(
        'linkedin_url',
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
| FOOTER MENUS
|--------------------------------------------------------------------------
*/

try {

    $footerMenus =
        get_menus();

} catch (Throwable $e) {

    $footerMenus = [];
}


/*
|--------------------------------------------------------------------------
| CATEGORIES
|--------------------------------------------------------------------------
*/

try {

    $footerCategories =
        get_categories(true);

} catch (Throwable $e) {

    $footerCategories = [];
}

?>

<!-- =======================================================
     FOOTER
======================================================== -->

<footer
    class="site-footer"
    id="site-footer"
>

    <!-- ===================================================
         FOOTER MAIN
    ==================================================== -->

    <div
        class="footer-main"
    >

        <div
            class="container"
        >

            <div
                class="footer-grid"
            >

                <!-- =========================================
                     COMPANY
                ========================================== -->

                <div
                    class="footer-company"
                >

                    <div
                        class="footer-logo"
                    >

                        <a
                            href="<?= e(
                                base_url(
                                    'index.php'
                                )
                            ); ?>"
                            aria-label="<?= e(
                                $siteName
                            ); ?>"
                        >

                            <?php if (
                                $logoUrl !== ''
                            ): ?>

                                <img
                                    src="<?= e(
                                        $logoUrl
                                    ); ?>"
                                    alt="<?= e(
                                        $siteName
                                    ); ?>"
                                    loading="lazy"
                                >

                            <?php else: ?>

                                <div
                                    style="
                                        display:flex;
                                        flex-direction:column;
                                        line-height:1;
                                    "
                                >

                                    <strong
                                        style="
                                            color:#fff;
                                            font-family:var(--spm-font);
                                            font-size:20px;
                                            font-weight:800;
                                        "
                                    >
                                        STAR PARTS
                                    </strong>

                                    <span
                                        style="
                                            margin-top:6px;
                                            color:var(--spm-red-light);
                                            font-size:9px;
                                            font-weight:800;
                                            letter-spacing:.18em;
                                        "
                                    >
                                        MOTOR
                                    </span>

                                </div>

                            <?php endif; ?>

                        </a>

                    </div>


                    <p
                        class="footer-description"
                    >

                        <?= e(
                            $siteDescription
                        ); ?>

                    </p>


                    <!-- =====================================
                         SOCIAL
                    ====================================== -->

                    <div
                        class="footer-social"
                    >

                        <?php if (
                            $facebookUrl !== ''
                        ): ?>

                            <a
                                href="<?= e(
                                    $facebookUrl
                                ); ?>"
                                target="_blank"
                                rel="noopener noreferrer"
                                class="footer-social-link"
                                aria-label="Facebook"
                            >

                                <i
                                    class="fa-brands fa-facebook-f"
                                ></i>

                            </a>

                        <?php endif; ?>


                        <?php if (
                            $instagramUrl !== ''
                        ): ?>

                            <a
                                href="<?= e(
                                    $instagramUrl
                                ); ?>"
                                target="_blank"
                                rel="noopener noreferrer"
                                class="footer-social-link"
                                aria-label="Instagram"
                            >

                                <i
                                    class="fa-brands fa-instagram"
                                ></i>

                            </a>

                        <?php endif; ?>


                        <?php if (
                            $youtubeUrl !== ''
                        ): ?>

                            <a
                                href="<?= e(
                                    $youtubeUrl
                                ); ?>"
                                target="_blank"
                                rel="noopener noreferrer"
                                class="footer-social-link"
                                aria-label="YouTube"
                            >

                                <i
                                    class="fa-brands fa-youtube"
                                ></i>

                            </a>

                        <?php endif; ?>


                        <?php if (
                            $linkedinUrl !== ''
                        ): ?>

                            <a
                                href="<?= e(
                                    $linkedinUrl
                                ); ?>"
                                target="_blank"
                                rel="noopener noreferrer"
                                class="footer-social-link"
                                aria-label="LinkedIn"
                            >

                                <i
                                    class="fa-brands fa-linkedin-in"
                                ></i>

                            </a>

                        <?php endif; ?>


                        <?php if (
                            $tiktokUrl !== ''
                        ): ?>

                            <a
                                href="<?= e(
                                    $tiktokUrl
                                ); ?>"
                                target="_blank"
                                rel="noopener noreferrer"
                                class="footer-social-link"
                                aria-label="TikTok"
                            >

                                <i
                                    class="fa-brands fa-tiktok"
                                ></i>

                            </a>

                        <?php endif; ?>

                    </div>

                </div>


                <!-- =========================================
                     QUICK LINKS
                ========================================== -->

                <div
                    class="footer-column"
                >

                    <h3
                        class="footer-title"
                    >
                        QUICK LINKS
                    </h3>


                    <nav
                        class="footer-links"
                        aria-label="Quick links"
                    >

                        <?php if (
                            !empty(
                                $footerMenus
                            )
                        ): ?>

                            <?php foreach (
                                array_slice(
                                    $footerMenus,
                                    0,
                                    7
                                )
                                as $menu
                            ): ?>

                                <?php

                                $menuTitle =
                                    trim(
                                        (string)
                                        (
                                            $menu['title']
                                            ?? ''
                                        )
                                    );

                                $menuUrl =
                                    trim(
                                        (string)
                                        (
                                            $menu['menu_url']
                                            ?? ''
                                        )
                                    );

                                if (
                                    $menuTitle === ''
                                ) {
                                    continue;
                                }

                                ?>

                                <a
                                    href="<?= e(
                                        base_url(
                                            ltrim(
                                                $menuUrl !== ''
                                                    ? $menuUrl
                                                    : '#',
                                                '/'
                                            )
                                        )
                                    ); ?>"
                                >

                                    <?= e(
                                        $menuTitle
                                    ); ?>

                                </a>

                            <?php endforeach; ?>

                        <?php else: ?>

                            <a
                                href="<?= e(
                                    base_url(
                                        'index.php'
                                    )
                                ); ?>"
                            >
                                Home
                            </a>

                            <a
                                href="<?= e(
                                    base_url(
                                        'about.php'
                                    )
                                ); ?>"
                            >
                                Tentang Kami
                            </a>

                            <a
                                href="<?= e(
                                    base_url(
                                        'products.php'
                                    )
                                ); ?>"
                            >
                                Produk
                            </a>

                            <a
                                href="<?= e(
                                    base_url(
                                        'news.php'
                                    )
                                ); ?>"
                            >
                                Berita
                            </a>

                            <a
                                href="<?= e(
                                    base_url(
                                        'career.php'
                                    )
                                ); ?>"
                            >
                                Karir
                            </a>

                            <a
                                href="<?= e(
                                    base_url(
                                        'contact.php'
                                    )
                                ); ?>"
                            >
                                Kontak
                            </a>

                        <?php endif; ?>

                    </nav>

                </div>


                <!-- =========================================
                     PRODUCTS
                ========================================== -->

                <div
                    class="footer-column"
                >

                    <h3
                        class="footer-title"
                    >
                        PRODUK
                    </h3>


                    <nav
                        class="footer-links"
                        aria-label="Produk"
                    >

                        <?php if (
                            !empty(
                                $footerCategories
                            )
                        ): ?>

                            <?php foreach (
                                array_slice(
                                    $footerCategories,
                                    0,
                                    6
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

                                if (
                                    $categoryName === ''
                                ) {
                                    continue;
                                }

                                ?>

                                <a
                                    href="<?= e(
                                        base_url(
                                            'products.php?category='
                                            .
                                            rawurlencode(
                                                $categorySlug
                                            )
                                        )
                                    ); ?>"
                                >

                                    <?= e(
                                        $categoryName
                                    ); ?>

                                </a>

                            <?php endforeach; ?>

                        <?php else: ?>

                            <a
                                href="<?= e(
                                    base_url(
                                        'products.php'
                                    )
                                ); ?>"
                            >
                                Ban Motor FDR
                            </a>

                            <a
                                href="<?= e(
                                    base_url(
                                        'products.php'
                                    )
                                ); ?>"
                            >
                                Tayori
                            </a>

                            <a
                                href="<?= e(
                                    base_url(
                                        'products.php'
                                    )
                                ); ?>"
                            >
                                HQ-Federal
                            </a>

                        <?php endif; ?>

                    </nav>

                </div>


                <!-- =========================================
                     CONTACT
                ========================================== -->

                <div
                    class="footer-column"
                >

                    <h3
                        class="footer-title"
                    >
                        HUBUNGI KAMI
                    </h3>


                    <div
                        class="footer-contact-list"
                    >

                        <?php if (
                            $address !== ''
                        ): ?>

                            <div
                                class="footer-contact-item"
                            >

                                <i
                                    class="fa-solid fa-location-dot"
                                    aria-hidden="true"
                                ></i>

                                <span>
                                    <?= e(
                                        $address
                                    ); ?>
                                </span>

                            </div>

                        <?php endif; ?>


                        <?php if (
                            $phone !== ''
                        ): ?>

                            <div
                                class="footer-contact-item"
                            >

                                <i
                                    class="fa-solid fa-phone"
                                    aria-hidden="true"
                                ></i>

                                <a
                                    href="tel:<?= e(
                                        preg_replace(
                                            '/[^0-9+]/',
                                            '',
                                            $phone
                                        )
                                    ); ?>"
                                >

                                    <?= e(
                                        $phone
                                    ); ?>

                                </a>

                            </div>

                        <?php endif; ?>


                        <?php if (
                            $whatsappNumber !== ''
                        ): ?>

                            <div
                                class="footer-contact-item"
                            >

                                <i
                                    class="fa-brands fa-whatsapp"
                                    aria-hidden="true"
                                ></i>

                                <a
                                    href="<?= e(
                                        $whatsappLink
                                    ); ?>"
                                    target="_blank"
                                    rel="noopener noreferrer"
                                >

                                    WhatsApp

                                </a>

                            </div>

                        <?php endif; ?>


                        <?php if (
                            $email !== ''
                        ): ?>

                            <div
                                class="footer-contact-item"
                            >

                                <i
                                    class="fa-solid fa-envelope"
                                    aria-hidden="true"
                                ></i>

                                <a
                                    href="mailto:<?= e(
                                        $email
                                    ); ?>"
                                >

                                    <?= e(
                                        $email
                                    ); ?>

                                </a>

                            </div>

                        <?php endif; ?>

                    </div>


                    <?php if (
                        $whatsappNumber !== ''
                    ): ?>

                        <a
                            href="<?= e(
                                $whatsappLink
                            ); ?>"
                            target="_blank"
                            rel="noopener noreferrer"
                            class="btn btn-primary btn-sm"
                            style="margin-top:20px;"
                        >

                            <i
                                class="fa-brands fa-whatsapp"
                            ></i>

                            Chat Sekarang

                        </a>

                    <?php endif; ?>

                </div>

            </div>

        </div>

    </div>


    <!-- ===================================================
         FOOTER BOTTOM
    ==================================================== -->

    <div
        class="footer-bottom"
    >

        <div
            class="container"
        >

            <div
                class="footer-bottom-inner"
            >

                <p
                    class="footer-copyright"
                >

                    <?= e(
                        $footerText
                    ); ?>

                    <?php if (
                        !str_contains(
                            $footerText,
                            (string) date('Y')
                        )
                    ): ?>

                        <?= ' ' . e(
                            (string) date('Y')
                        ); ?>

                    <?php endif; ?>

                </p>


                <div
                    class="footer-bottom-links"
                >

                    <a
                        href="<?= e(
                            base_url(
                                'privacy.php'
                            )
                        ); ?>"
                    >
                        Privacy Policy
                    </a>

                    <a
                        href="<?= e(
                            base_url(
                                'terms.php'
                            )
                        ); ?>"
                    >
                        Terms & Conditions
                    </a>

                </div>

            </div>

        </div>

    </div>

</footer>

<?php
$spmMobileNavPath = basename((string)(parse_url((string)($_SERVER['REQUEST_URI'] ?? '/'), PHP_URL_PATH) ?: 'index.php'));
if ($spmMobileNavPath === '' || $spmMobileNavPath === '.') { $spmMobileNavPath = 'index.php'; }
$spmMobileRequestPath = (string)(parse_url((string)($_SERVER['REQUEST_URI'] ?? '/'), PHP_URL_PATH) ?: '/');
$spmMobileIsProductDetail = preg_match('~(?:^|/)produk/[^/]+/?$~', $spmMobileRequestPath) === 1;
$spmMobileCartCount = function_exists('spm_ecom_cart_count') ? (int)spm_ecom_cart_count() : 0;
$spmMobileNavActive = static function(array $paths) use ($spmMobileNavPath, $spmMobileIsProductDetail): string {
    return in_array($spmMobileNavPath, $paths, true)
        || ($spmMobileIsProductDetail && in_array('products.php', $paths, true))
        ? ' is-active'
        : '';
};
?>
<nav class="spm-mobile-bottom-nav" aria-label="Navigasi belanja mobile">
  <a class="<?= $spmMobileNavActive(['index.php']); ?>" href="<?= e(base_url('index.php')); ?>"><i class="fa-solid fa-house" aria-hidden="true"></i><span>Home</span></a>
  <a class="<?= $spmMobileNavActive(['products.php','product.php','collection.php','bundle.php']); ?>" href="<?= e(base_url('products.php')); ?>"><i class="fa-solid fa-grip" aria-hidden="true"></i><span>Kategori</span></a>
  <a class="<?= $spmMobileNavActive(['rekomendasi-ban.php']); ?>" href="<?= e(base_url('rekomendasi-ban.php')); ?>"><i class="fa-solid fa-magnifying-glass" aria-hidden="true"></i><span>Cari Ban</span></a>
  <a class="<?= $spmMobileNavActive(['cart.php','checkout-redirect.php']); ?>" href="<?= e(base_url('cart.php')); ?>"><span class="spm-mobile-cart-icon"><i class="fa-solid fa-cart-shopping" aria-hidden="true"></i><?php if($spmMobileCartCount>0): ?><b><?= $spmMobileCartCount; ?></b><?php endif; ?></span><span>Keranjang</span></a>
  <a class="<?= $spmMobileNavActive(['account.php']); ?>" href="<?= e(base_url('account.php')); ?>"><i class="fa-regular fa-user" aria-hidden="true"></i><span>Akun</span></a>
</nav>

<?php if (!empty($headerUsesVue)): ?>
    <script defer src="https://unpkg.com/vue@3/dist/vue.global.prod.js"></script>
<?php endif; ?>

<?php if (!empty($headerUsesSwiper)): ?>
    <script defer src="https://cdn.jsdelivr.net/npm/swiper@11/swiper-bundle.min.js"></script>
<?php endif; ?>

<?php if (!empty($headerUsesAos)): ?>
    <script defer src="https://unpkg.com/aos@2.3.4/dist/aos.js"></script>
<?php endif; ?>


<!-- =======================================================
     APPLICATION JS
======================================================== -->

<?php
    $footerAppScriptPath = __DIR__ . '/../assets/js/app.js';
    $footerAppScriptVersion = is_file($footerAppScriptPath)
        ? (string) filemtime($footerAppScriptPath)
        : (string) time();
    $footerAppScriptUrl = base_url('assets/js/app.js');
    $footerAppScriptUrl .= (str_contains($footerAppScriptUrl, '?') ? '&' : '?')
        . 'v=' . rawurlencode($footerAppScriptVersion);
?>
<script defer src="<?= e($footerAppScriptUrl); ?>"></script>


<!-- =======================================================
     OPTIONAL PAGE SCRIPT
======================================================== -->

<?php if (
    isset($pageScript)
    &&
    trim((string) $pageScript) !== ''
): ?>

    <?= $pageScript; ?>

<?php endif; ?>


<!-- =======================================================
     CONTACT FORM ENHANCEMENT
======================================================== -->

<script>

document.addEventListener(
    "DOMContentLoaded",
    function () {

        const forms =
            document.querySelectorAll(
                "[data-contact-form]"
            );


        if (!forms.length) {
            return;
        }


        forms.forEach(
            function (form) {

                form.addEventListener(
                    "submit",
                    function (event) {

                        /*
                         * Untuk sementara form tetap
                         * menggunakan POST biasa ke API.
                         *
                         * Handler ini hanya memberikan
                         * feedback visual ketika API
                         * mengembalikan halaman secara
                         * normal.
                         */

                        const button =
                            form.querySelector(
                                'button[type="submit"]'
                            );


                        if (!button) {
                            return;
                        }


                        button.classList.add(
                            "is-loading"
                        );

                    }
                );

            }
        );

    }
);

</script>


<!-- =======================================================
     END PAGE
======================================================== -->


<!-- Phase 26: asynchronous add-to-cart, cart badge animation and feedback. -->
<script>
(function () {
    if (window.__spmAjaxCartBound) return;
    window.__spmAjaxCartBound = true;

    var toastTimer = null;
    function getToast() {
        var toast = document.getElementById('spmCartFeedbackToast');
        if (toast) return toast;
        toast = document.createElement('div');
        toast.id = 'spmCartFeedbackToast';
        toast.className = 'spm-cart-feedback-toast';
        toast.setAttribute('role', 'status');
        toast.setAttribute('aria-live', 'polite');
        toast.innerHTML = '<i class="fa-solid fa-check" aria-hidden="true"></i><span></span>';
        document.body.appendChild(toast);
        return toast;
    }
    function showToast(message, success) {
        var toast = getToast();
        var icon = toast.querySelector('i');
        var text = toast.querySelector('span');
        if (text) text.textContent = message || (success ? 'Produk berhasil ditambahkan.' : 'Produk belum dapat ditambahkan.');
        toast.classList.toggle('is-error', !success);
        if (icon) icon.className = success ? 'fa-solid fa-check' : 'fa-solid fa-circle-exclamation';
        toast.classList.add('is-visible');
        if (toastTimer) window.clearTimeout(toastTimer);
        toastTimer = window.setTimeout(function () { toast.classList.remove('is-visible'); }, 2800);
    }
    function updateCartCount(count) {
        count = Math.max(0, parseInt(count || 0, 10) || 0);
        document.querySelectorAll('.spm-commerce-count').forEach(function (badge) {
            badge.textContent = String(count);
            badge.classList.remove('spm-cart-count-pop');
            void badge.offsetWidth;
            badge.classList.add('spm-cart-count-pop');
        });
        document.querySelectorAll('.spm-mobile-cart-icon').forEach(function (wrap) {
            var badge = wrap.querySelector('b');
            if (count > 0 && !badge) {
                badge = document.createElement('b');
                wrap.appendChild(badge);
            }
            if (badge) {
                if (count > 0) {
                    badge.textContent = String(count);
                    badge.classList.remove('spm-cart-count-pop');
                    void badge.offsetWidth;
                    badge.classList.add('spm-cart-count-pop');
                } else {
                    badge.remove();
                }
            }
        });
        document.querySelectorAll('.spm-commerce-nav,.spm-mobile-bottom-nav a[href*="cart.php"]').forEach(function (link) {
            link.classList.remove('spm-cart-bump');
            void link.offsetWidth;
            link.classList.add('spm-cart-bump');
            var bubble = document.createElement('span');
            bubble.className = 'spm-cart-fly-bubble';
            bubble.textContent = '+1';
            link.appendChild(bubble);
            window.setTimeout(function () { bubble.remove(); }, 850);
            window.setTimeout(function () { link.classList.remove('spm-cart-bump'); }, 700);
        });
    }

    document.addEventListener('submit', async function (event) {
        var form = event.target;
        if (!(form instanceof HTMLFormElement)) return;
        var actionField = form.querySelector('input[name="action"]');
        if (!actionField) return;
        var action = String(actionField.value || '').toLowerCase();
        if (!['add', 'add_recommendation', 'add_flash_sale'].includes(action)) return;
        if (form.dataset.noCartAjax === '1') return;
        if (form.dataset.spmCartSubmitting === '1') {
            event.preventDefault();
            return;
        }
        var target;
        try { target = new URL(form.getAttribute('action') || '', window.location.href); } catch (e) { return; }
        if (!/\/cart\.php$/i.test(target.pathname)) return;

        event.preventDefault();
        form.dataset.spmCartSubmitting = '1';
        var button = form.querySelector('button[type="submit"],button:not([type])');
        var originalButton = button ? button.innerHTML : '';
        var addSucceeded = false;
        if (button) {
            button.disabled = true;
            button.classList.add('is-cart-loading');
            button.innerHTML = '<i class="fa-solid fa-spinner fa-spin" aria-hidden="true"></i> Menambahkan...';
        }
        try {
            var response = await fetch(target.href, {
                method: 'POST',
                body: new FormData(form),
                headers: {'Accept':'application/json','X-Requested-With':'XMLHttpRequest'},
                credentials: 'same-origin'
            });
            var payload = await response.json();
            if (!response.ok || !payload || !payload.success) {
                showToast(payload && payload.message ? payload.message : 'Produk belum dapat ditambahkan ke keranjang.', false);
                return;
            }
            addSucceeded = true;
            updateCartCount(payload.count);
            showToast(payload.message || 'Produk berhasil ditambahkan ke keranjang.', true);
            if (button) button.innerHTML = '<i class="fa-solid fa-check" aria-hidden="true"></i> Ditambahkan';
            window.setTimeout(function () {
                if (button && button.isConnected) button.innerHTML = originalButton;
            }, 1000);
        } catch (error) {
            showToast('Koneksi belum berhasil. Silakan coba kembali.', false);
        } finally {
            form.dataset.spmCartSubmitting = '0';
            if (button) {
                button.disabled = false;
                button.classList.remove('is-cart-loading');
                if (!addSucceeded) button.innerHTML = originalButton;
            }
        }
    }, true);
})();
</script>

</body>
</html>