<?php

declare(strict_types=1);

function admin_sidebar_items(): array
{
    $admin = function_exists('current_admin') ? current_admin() : null;
    $role = strtolower((string) ($admin['role'] ?? $_SESSION['admin_role'] ?? 'admin'));
    if ($role === 'seller') {
        return [[
            'label' => 'Toko',
            'items' => [
                ['seller-center.php', 'fa-solid fa-store', 'Seller Center'],
            ],
        ], [
            'label' => 'Promosi',
            'items' => [
                ['banners.php', 'fa-solid fa-images', 'Banner & Promo'],
                ['affiliates.php', 'fa-solid fa-bullhorn', 'Affiliate'],
            ],
        ]];
    }

    $groups = [
        [
            'label' => 'Utama',
            'items' => [
                ['dashboard.php', 'fa-solid fa-gauge-high', 'Dashboard'],
            ],
        ],
        [
            'label' => 'Katalog',
            'items' => [
                ['products.php', 'fa-solid fa-box-open', 'Produk'],
                ['categories.php', 'fa-solid fa-layer-group', 'Kategori'],
                ['brands.php', 'fa-solid fa-tags', 'Brand'],
                ['fdr-details.php', 'fa-solid fa-motorcycle', 'Konten Detail Ban'],
            ],
        ],
        [
            'label' => 'Operasional & Partner',
            'items' => [
                ['ecommerce.php', 'fa-solid fa-cart-shopping', 'Ecommerce'],
                ['affiliates.php', 'fa-solid fa-bullhorn', 'Affiliate'],
                ['locations.php', 'fa-solid fa-location-dot', 'Lokasi'],
                ['messages.php', 'fa-solid fa-envelope', 'Pesan'],
            ],
        ],
        [
            'label' => 'Konten & Media',
            'items' => [
                ['banners.php', 'fa-solid fa-images', 'Banner'],
                ['posts.php', 'fa-solid fa-newspaper', 'Berita'],
                ['media.php', 'fa-solid fa-photo-film', 'Media'],
                ['testimonials.php', 'fa-solid fa-comment-dots', 'Testimoni'],
            ],
        ],
        [
            'label' => 'Website',
            'items' => [
                ['pages.php', 'fa-regular fa-file-lines', 'Halaman'],
                ['careers.php', 'fa-solid fa-briefcase', 'Lowongan Karir'],
                ['menus.php', 'fa-solid fa-bars', 'Menu Website'],
                ['settings.php', 'fa-solid fa-sliders', 'Pengaturan'],
                ['content.php', 'fa-solid fa-pen-ruler', 'Content Center'],
            ],
        ],
        [
            'label' => 'Administrasi',
            'items' => [
                ['security.php', 'fa-solid fa-shield-halved', 'Security'],
            ],
        ],
    ];

    if ($role === 'superadmin') {
        $groups[count($groups) - 1]['items'][] = [
            'users.php',
            'fa-solid fa-users-gear',
            'Admin Users',
        ];
    }

    return $groups;
}

function render_admin_sidebar(string $activePage): void
{
    $groups = admin_sidebar_items();
    $siteName = trim((string) get_setting('site_name', 'Star Parts Motor'));
    $logoUrl = '';

    if (function_exists('media_url')) {
        $logo = trim((string) get_setting('site_logo', ''));
        if ($logo === '') {
            $logo = trim((string) get_setting('logo', ''));
        }
        $logoUrl = $logo !== '' ? media_url($logo) : '';
    }

    ?>
    <button
        type="button"
        class="spm-admin-sidebar-toggle"
        id="spm-admin-sidebar-toggle"
        aria-controls="spm-admin-sidebar"
        aria-expanded="true"
        aria-label="Tutup sidebar"
        title="Tutup atau buka sidebar"
    >
        <i class="fa-solid fa-bars" aria-hidden="true"></i>
    </button>

    <aside class="spm-admin-sidebar" id="spm-admin-sidebar">
        <div class="spm-admin-sidebar-brand">
            <a href="<?= e(base_url('admin/dashboard.php')); ?>">
                <?php if ($logoUrl !== ''): ?>
                    <img src="<?= e($logoUrl); ?>" alt="<?= e($siteName); ?>">
                <?php else: ?>
                    <span class="spm-admin-brand-mark">SPM</span>
                    <span>
                        <strong><?= e($siteName); ?></strong>
                        <small>Administration Panel</small>
                    </span>
                <?php endif; ?>
            </a>
        </div>

        <nav class="spm-admin-sidebar-nav" aria-label="Navigasi admin">
            <?php foreach ($groups as $group): ?>
                <?php if (empty($group['items'])) continue; ?>
                <span class="spm-admin-sidebar-label"><?= e($group['label']); ?></span>
                <?php foreach ($group['items'] as [$page, $icon, $label]): ?>
                    <a
                        href="<?= e(base_url('admin/' . $page)); ?>"
                        class="spm-admin-sidebar-link<?= $activePage === $page ? ' active' : ''; ?>"
                        <?= $activePage === $page ? 'aria-current="page"' : ''; ?>
                    >
                        <i class="<?= e($icon); ?>" aria-hidden="true"></i>
                        <span><?= e($label); ?></span>
                    </a>
                <?php endforeach; ?>
            <?php endforeach; ?>
        </nav>
    </aside>
    <div class="spm-admin-sidebar-overlay" id="spm-admin-sidebar-overlay"></div>
    <div class="spm-admin-page-progress" aria-hidden="true"></div>
    <?php
}

function render_admin_sidebar_assets(): void
{
    // Load the media picker only on pages that contain file upload controls.
    $mediaPickerPages = [
        'banners.php',
        'brands.php',
        'careers.php',
        'categories.php',
        'content.php',
        'media.php',
        'pages.php',
        'posts.php',
        'products.php',
        'settings.php',
        'testimonials.php',
    ];
    $loadMediaPicker = in_array(
        basename((string) ($_SERVER['SCRIPT_NAME'] ?? '')),
        $mediaPickerPages,
        true
    );

    ?>
    <style>
        .spm-admin-sidebar-toggle {
            position: fixed;
            z-index: 1210;
            left: 276px;
            top: 18px;
            width: 42px;
            height: 42px;
            display: grid;
            place-items: center;
            border: 1px solid #e5e7eb;
            border-radius: 10px;
            background: #fff;
            color: #111827;
            box-shadow: 0 8px 20px rgba(15,23,42,.12);
            cursor: pointer;
            transition: left .2s ease, background .15s ease, color .15s ease;
        }
        .spm-admin-sidebar-toggle:hover { background: #dc2626; border-color: #dc2626; color: #fff; }
        .spm-admin-sidebar {
            position: fixed;
            z-index: 1200;
            left: 0;
            top: 0;
            bottom: 0;
            width: 260px;
            max-width: 260px;
            display: flex;
            flex-direction: column;
            background: #111827;
            color: #fff;
            border-right: 1px solid #1f2937;
            box-sizing: border-box;
            zoom: 1;
            transform: none;
            font-size: 16px;
            line-height: 1.55;
            -webkit-text-size-adjust: 100%;
            text-size-adjust: 100%;
        }
        .spm-admin-sidebar *,
        .spm-admin-sidebar-toggle {
            box-sizing: border-box;
            zoom: 1;
        }
        .spm-admin-sidebar-nav { font-size: 16px; }
        .spm-admin-sidebar-link { font-size: 13px; line-height: 1.55; }
        .spm-admin-sidebar-label { font-size: 10px; line-height: 1; }
        .spm-admin-sidebar-brand { height: 78px; flex: 0 0 78px; display: flex; align-items: center; padding: 14px 18px; border-bottom: 1px solid rgba(255,255,255,.08); }
        .spm-admin-sidebar-brand a { display: flex; align-items: center; gap: 11px; color: #fff; text-decoration: none; min-width: 0; }
        .spm-admin-sidebar-brand img { max-width: 218px; max-height: 48px; object-fit: contain; }
        .spm-admin-sidebar-brand strong, .spm-admin-sidebar-brand small { display: block; }
        .spm-admin-sidebar-brand strong { font-size: 14px; line-height: 1.2; }
        .spm-admin-sidebar-brand small { margin-top: 4px; color: #9ca3af; font-size: 10px; }
        .spm-admin-brand-mark { width: 42px; height: 42px; flex: 0 0 42px; display: grid; place-items: center; border-radius: 10px; background: #dc2626; font-weight: 900; }
        .spm-admin-sidebar-nav { flex: 1; min-height: 0; overflow-y: auto; padding: 14px 12px 24px; scrollbar-width: thin; scrollbar-color: #374151 transparent; }
        .spm-admin-sidebar-label { display: block; margin: 10px 10px 7px; color: #6b7280; font-size: 10px; line-height: 1; text-transform: uppercase; letter-spacing: .12em; font-weight: 800; }
        .spm-admin-sidebar-label:not(:first-child) { margin-top: 18px; }
        .spm-admin-sidebar-link { min-height: 42px; display: flex; align-items: center; gap: 11px; margin: 3px 0; padding: 10px 12px; border-radius: 9px; color: #cbd5e1; text-decoration: none; font-size: 13px; font-weight: 700; transition: background .15s ease, color .15s ease; }
        .spm-admin-sidebar-link i { width: 18px; text-align: center; color: #9ca3af; }
        .spm-admin-sidebar-link:hover { background: rgba(255,255,255,.07); color: #fff; }
        .spm-admin-sidebar-link.active { background: #dc2626; color: #fff; box-shadow: 0 8px 18px rgba(220,38,38,.18); }
        .spm-admin-sidebar-link.active i { color: #fff; }
        .spm-admin-sidebar-toggle:focus-visible,
        .spm-admin-sidebar-link:focus-visible { outline: 3px solid #fca5a5; outline-offset: 3px; }
        .spm-admin-sidebar-overlay { display: none; }
        .spm-admin-page-progress {
            position: fixed;
            z-index: 1300;
            left: 260px;
            right: 0;
            top: 0;
            height: 3px;
            pointer-events: none;
            background: linear-gradient(90deg, #dc2626 0 35%, #f97316 35% 55%, #dc2626 55% 100%);
            transform: scaleX(0);
            transform-origin: left;
            opacity: 0;
        }
        body.spm-admin-navigating .spm-admin-page-progress {
            opacity: 1;
            animation: spm-admin-page-loading .75s ease-in-out infinite alternate;
        }
        body.spm-sidebar-collapsed .spm-admin-page-progress { left: 0; }
        @keyframes spm-admin-page-loading {
            from { transform: scaleX(.08); }
            to { transform: scaleX(.72); }
        }
        @media (min-width: 901px) {
            body .admin-main {
                width: calc(100% - 260px) !important;
                margin-left: 260px !important;
                box-sizing: border-box;
            }
            body.spm-sidebar-collapsed .admin-main {
                width: 100% !important;
                margin-left: 0 !important;
            }
        }

        aside.admin-sidebar,
        aside.sidebar,
        aside.side {
            display: none !important;
        }
        @media (min-width: 901px) {
            .admin-main,
            .main,
            .content {
                margin-left: 260px;
            }
            body > .wrap,
            .wrap.spm-shift,
            .security-wrap {
                margin-left: 260px;
                width: calc(100% - 260px);
            }
            .admin-layout,
            .admin-app,
            .app {
                min-width: 0;
            }
            body.spm-sidebar-collapsed .spm-admin-sidebar {
                transform: translateX(-100%);
            }
            body.spm-sidebar-collapsed .spm-admin-sidebar-toggle {
                left: 18px;
            }
            body.spm-sidebar-collapsed .admin-main,
            body.spm-sidebar-collapsed .main,
            body.spm-sidebar-collapsed .content,
            body.spm-sidebar-collapsed > .wrap,
            body.spm-sidebar-collapsed .wrap.spm-shift,
            body.spm-sidebar-collapsed .security-wrap {
                margin-left: 0;
                width: 100%;
            }
            body.spm-sidebar-collapsed > .admin-layout,
            body.spm-sidebar-collapsed > .layout,
            body.spm-sidebar-collapsed > .admin-shell,
            body.spm-sidebar-collapsed > .app,
            body.spm-sidebar-collapsed > .wrap {
                margin-left: 0;
                width: 100%;
            }

            /* Normalize migrated admin pages that still contain legacy layouts. */
            .admin-layout > .main,
            .layout > .main,
            body > .wrap > .main {
                margin-left: 0 !important;
                width: 100% !important;
            }
            body > .wrap {
                margin-left: 260px;
                width: calc(100% - 260px);
            }
            body > .admin-layout,
            body > .layout,
            body > .admin-shell {
                margin-left: 260px;
                width: calc(100% - 260px);
            }
            body > .app {
                margin-left: 260px;
                width: calc(100% - 260px);
            }
            .admin-layout > .main,
            .layout > .main,
            .admin-shell > .admin-main,
            body > .wrap > .main {
                margin-left: 0 !important;
                width: 100% !important;
                max-width: 100% !important;
            }
            body > .app > .main,
            body > .app > .admin-main {
                margin-left: 0 !important;
                width: 100% !important;
                max-width: 100% !important;
            }
            .admin-layout > .admin-main,
            .layout > .admin-main,
            .admin-layout > .main,
            .layout > .main,
            .app > .main {
                margin-left: 0 !important;
                flex: 1 1 auto;
                width: auto !important;
                min-width: 0;
            }
            .admin-layout .content,
            .layout .content,
            .admin-shell .admin-main,
            body > .wrap .content,
            body > .wrap .main {
                margin-left: 0 !important;
            }
            body > .wrap > .main {
                min-width: 0;
            }
            .admin-shell > .admin-main {
                width: 100%;
                max-width: none;
                margin-left: 0;
            }
            .admin-layout,
            .layout,
            .admin-shell,
            body > .wrap {
                min-width: 0;
                overflow-x: hidden;
            }
        }

        @media (max-width: 900px) {
            body.spm-admin-has-header-toggle .spm-admin-sidebar-toggle {
                display: none;
            }
            .spm-admin-sidebar-toggle {
                left: 14px;
                top: 14px;
            }
            .spm-admin-sidebar { width: 260px; max-width: 260px; transform: translateX(-100%); transition: transform .2s ease; box-shadow: 18px 0 40px rgba(15,23,42,.18); }
            .spm-admin-sidebar.open { transform: translateX(0) !important; }
            .spm-admin-sidebar-overlay.show { display: block; position: fixed; z-index: 1190; inset: 0; background: rgba(15,23,42,.45); }
            .admin-layout > .main,
            .layout > .main,
            .admin-shell > .admin-main,
            body > .wrap,
            body > .wrap > .main {
                margin-left: 0;
                width: 100%;
                max-width: 100%;
            }
            body > .admin-layout,
            body > .layout,
            body > .admin-shell {
                margin-left: 0;
                width: 100%;
            }
            body > .app,
            body > .app > .main {
                margin-left: 0;
                width: 100%;
            }
        }
        @media (prefers-reduced-motion: reduce) {
            .spm-admin-sidebar,
            .spm-admin-sidebar-toggle,
            .spm-admin-sidebar-link { transition: none !important; }
        }
    </style>
    <?php if ($loadMediaPicker): ?>
        <script src="<?= e(base_url('admin/assets/media-picker.js')); ?>" defer></script>
    <?php endif; ?>
    <script>
        document.addEventListener('DOMContentLoaded', function () {
            var sidebar = document.getElementById('spm-admin-sidebar');
            var overlay = document.getElementById('spm-admin-sidebar-overlay');
            var toggle = document.getElementById('spm-admin-sidebar-toggle');
            var sidebarNav = sidebar ? sidebar.querySelector('.spm-admin-sidebar-nav') : null;
            var sidebarScrollKey = 'spm-admin-sidebar-scroll';
            var legacyToggleSelector = '.admin-mobile-toggle, .mobile-toggle, .mobile-sidebar-toggle, .mobile-sidebar-button';
            if (!sidebar) return;

            function saveSidebarScroll() {
                if (!sidebarNav) return;
                try {
                    sessionStorage.setItem(sidebarScrollKey, String(sidebarNav.scrollTop));
                } catch (error) {}
            }

            function restoreSidebarScroll() {
                if (!sidebarNav) return;
                var savedScroll = null;
                try {
                    savedScroll = sessionStorage.getItem(sidebarScrollKey);
                } catch (error) {}

                if (savedScroll !== null && savedScroll !== '') {
                    sidebarNav.scrollTop = parseInt(savedScroll, 10) || 0;
                }
            }

            restoreSidebarScroll();
            window.requestAnimationFrame(restoreSidebarScroll);
            window.addEventListener('pageshow', restoreSidebarScroll);
            if (sidebarNav) {
                sidebarNav.addEventListener('scroll', saveSidebarScroll, { passive: true });
            }

            var legacyToggles = document.querySelectorAll(legacyToggleSelector);
            if (legacyToggles.length) {
                document.body.classList.add('spm-admin-has-header-toggle');
                legacyToggles.forEach(function (legacyToggle) {
                    legacyToggle.setAttribute('aria-expanded', 'false');
                });
                document.addEventListener('click', function (event) {
                    var target = event.target;
                    if (!(target instanceof Element) || !target.closest(legacyToggleSelector) || !toggle) return;
                    event.preventDefault();
                    event.stopImmediatePropagation();
                    toggle.click();
                    var expanded = toggle.getAttribute('aria-expanded') === 'true';
                    legacyToggles.forEach(function (legacyToggle) {
                            legacyToggle.setAttribute('aria-expanded', expanded ? 'true' : 'false');
                            legacyToggle.setAttribute('aria-label', expanded ? 'Tutup menu' : 'Buka menu');
                    });
                }, true);
            }

            if (!window.matchMedia('(max-width: 900px)').matches) {
                var collapsed = false;
                try {
                    collapsed = localStorage.getItem('spm-admin-sidebar-collapsed') === 'true';
                } catch (error) {}
                document.body.classList.toggle('spm-sidebar-collapsed', collapsed);
                if (toggle) {
                    toggle.setAttribute('aria-expanded', collapsed ? 'false' : 'true');
                    toggle.setAttribute('aria-label', collapsed ? 'Buka sidebar' : 'Tutup sidebar');
                }
            } else if (toggle) {
                toggle.setAttribute('aria-expanded', 'false');
                toggle.setAttribute('aria-label', 'Buka sidebar');
            }

            function closeSidebar(restoreFocus) {
                sidebar.classList.remove('open');
                if (overlay) overlay.classList.remove('show');
                if (window.matchMedia('(max-width: 900px)').matches) {
                    if (toggle) toggle.setAttribute('aria-expanded', 'false');
                    if (toggle) toggle.setAttribute('aria-label', 'Buka sidebar');
                    legacyToggles.forEach(function (legacyToggle) {
                        legacyToggle.setAttribute('aria-expanded', 'false');
                        legacyToggle.setAttribute('aria-label', 'Buka menu');
                    });
                }
                if (restoreFocus) {
                    var focusTarget = window.matchMedia('(max-width: 900px)').matches && legacyToggles.length
                        ? legacyToggles[0]
                        : toggle;
                    if (focusTarget) focusTarget.focus();
                }
            }

            if (toggle) {
                toggle.addEventListener('click', function () {
                    var isMobile = window.matchMedia('(max-width: 900px)').matches;
                    var isOpen;

                    if (isMobile) {
                        isOpen = sidebar.classList.toggle('open');
                        if (overlay) overlay.classList.toggle('show', isOpen);
                    } else {
                        isOpen = document.body.classList.toggle('spm-sidebar-collapsed');
                        isOpen = !isOpen;
                        try {
                            localStorage.setItem('spm-admin-sidebar-collapsed', isOpen ? 'false' : 'true');
                        } catch (error) {}
                    }

                    toggle.setAttribute('aria-expanded', isOpen ? 'true' : 'false');
                    toggle.setAttribute('aria-label', isOpen ? 'Tutup sidebar' : 'Buka sidebar');
                });
            }
            if (overlay) {
                overlay.addEventListener('click', function () {
                    closeSidebar(false);
                });
            }
            document.addEventListener('keydown', function (event) {
                if (event.key === 'Escape' && sidebar.classList.contains('open')) {
                    closeSidebar(true);
                }
            });
            sidebar.querySelectorAll('a').forEach(function (link) {
                link.addEventListener('click', function () {
                    if (link.href && link.target !== '_blank') {
                        saveSidebarScroll();
                        sidebar.querySelectorAll('a').forEach(function (item) {
                            item.classList.remove('active');
                        });
                        link.classList.add('active');
                        document.body.classList.add('spm-admin-navigating');
                    }
                    closeSidebar(false);
                });
                link.addEventListener('mouseenter', function () {
                    if (link.href) {
                        var existing = Array.prototype.some.call(document.querySelectorAll('link[rel="prefetch"]'), function (item) {
                            return item.href === link.href;
                        });
                        if (existing) return;
                        var prefetch = document.createElement('link');
                        prefetch.rel = 'prefetch';
                        prefetch.href = link.href;
                        document.head.appendChild(prefetch);
                    }
                }, { once: true });
            });
        });
    </script>
    <?php
}
