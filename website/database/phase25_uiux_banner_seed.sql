-- Starparts Marketplace Phase 25 — homepage hero + promo banner seed
-- Target database: strprtsmtr01_beta
-- Requires Phase 24 banner columns (banner_mode, bundle_id).
-- Existing home banner rows are kept in the table; the old active hero slides
-- are switched OFF once and can be re-enabled later from Seller Center.

SET NAMES utf8mb4;
START TRANSACTION;

SET @spm_phase25_hero_exists := (
    SELECT COUNT(*) FROM banners
    WHERE placement='home' AND title='TEMUKAN BAN FDR UNTUK HONDA SCOOPY'
);

-- Replace the current active hero display on the first installation only.
UPDATE banners
SET is_active=0, updated_at=CURRENT_TIMESTAMP
WHERE placement='home' AND is_active=1 AND @spm_phase25_hero_exists=0;

INSERT INTO banners
(title,subtitle,button_text,button_url,image,image_alt,video,sort_order,is_active,placement,image_link,banner_mode,bundle_id)
SELECT
'TEMUKAN BAN FDR UNTUK HONDA SCOOPY',
'Pilihan ban FDR yang sesuai untuk Honda Scoopy. Kualitas FDR, performa maksimal.',
'Belanja Sekarang',
'rekomendasi-ban.php',
'uploads/banners/starparts-hero-scoopy.webp',
'Promo ban FDR untuk Honda Scoopy dengan foto motor dan ban FDR',
NULL,1,1,'home',NULL,'interactive',NULL
WHERE NOT EXISTS (SELECT 1 FROM banners WHERE placement='home' AND title='TEMUKAN BAN FDR UNTUK HONDA SCOOPY');

INSERT INTO banners
(title,subtitle,button_text,button_url,image,image_alt,video,sort_order,is_active,placement,image_link,banner_mode,bundle_id)
SELECT
'TEMUKAN BAN FDR UNTUK YAMAHA NMAX',
'Pilihan ban FDR untuk perjalanan harian dan touring bersama Yamaha NMAX.',
'Belanja Sekarang',
'rekomendasi-ban.php',
'uploads/banners/starparts-hero-nmax.webp',
'Promo ban FDR untuk Yamaha NMAX dengan foto motor dan ban FDR',
NULL,2,1,'home',NULL,'interactive',NULL
WHERE NOT EXISTS (SELECT 1 FROM banners WHERE placement='home' AND title='Ban FDR untuk Yamaha NMAX | Starparts');

INSERT INTO banners
(title,subtitle,button_text,button_url,image,image_alt,video,sort_order,is_active,placement,image_link,banner_mode,bundle_id)
SELECT
'TEMUKAN BAN FDR UNTUK HONDA BEAT',
'Pilihan ban FDR untuk kenyamanan dan performa harian Honda Beat.',
'Belanja Sekarang',
'rekomendasi-ban.php',
'uploads/banners/starparts-hero-beat.webp',
'Promo ban FDR untuk Honda Beat dengan foto motor dan ban FDR',
NULL,3,1,'home',NULL,'interactive',NULL
WHERE NOT EXISTS (SELECT 1 FROM banners WHERE placement='home' AND title='Ban FDR untuk Honda Beat | Starparts');

-- Keep two old demo click-through strips inactive so the new premium ad is the only demo secondary campaign.
UPDATE banners SET is_active=0, updated_at=CURRENT_TIMESTAMP
WHERE placement='home_secondary' AND title IN ('[DEMO] Banner Etalase FDR','[DEMO] Banner Etalase Velogrip');

-- Secondary campaign creative. This is a single wide clickable promo/ad banner.
INSERT INTO banners
(title,subtitle,button_text,button_url,image,image_alt,video,sort_order,is_active,placement,image_link,banner_mode,bundle_id)
SELECT
'Promo & Paket Hemat Starparts Motor',
'Ban FDR pilihan dan lampu OSRAM dalam promo spesial. Lihat penawaran dan paket hemat Starparts.',
'Belanja Sekarang',
'products.php',
'uploads/banners/starparts-promo-hemat-bundling.webp',
'Banner promo paket hemat Starparts Motor, produk ban FDR dan lampu OSRAM',
NULL,1,1,'home_secondary','products.php','non_interactive',NULL
WHERE NOT EXISTS (SELECT 1 FROM banners WHERE placement='home_secondary' AND title='Promo & Paket Hemat Starparts Motor');

COMMIT;
