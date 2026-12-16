# Starparts UI/UX Refinement — Phase 25

## Basis dan cakupan
Patch ini merupakan kelanjutan dari UI/UX Refresh Desktop & Mobile yang sudah dipasang. Basis kerja adalah ZIP website Starparts tanggal 3 Desember 2026 ditambah patch UI/UX terakhir. Patch hanya menyentuh homepage dan stylesheet marketplace, menambah empat aset banner, serta menambahkan data banner homepage ke database website.

**Tidak ada perubahan** pada server `order.starpartsmotor.com`, AI chatbot, RelayRouter/GPT-6 Sol, Fonnte, checkout pusat, SAP integration, file konfigurasi rahasia, atau navigasi bawah HP yang sudah dipasang.

## Isi patch

- `website/index.php`
  - Menambahkan logo FDR pada tiga slide hero yang baru.
  - Menghilangkan mode `contain` khusus untuk rasio gambar hero baru agar banner mengisi lebar dengan benar.
  - Mengisi gambar kategori yang kosong/rusak dengan logo aset lokal yang sudah ada.
  - Mengganti ikon Semua Produk yang sebelumnya tidak cocok dengan ikon grid yang tersedia.
  - Menampilkan nominal harga dari varian aktif di database ecommerce.
  - Menyediakan pilihan ukuran bila produk punya beberapa varian, dan tombol Masukkan Keranjang yang menggunakan endpoint `cart.php` yang sudah ada.
  - Menampilkan lima posisi bintang berdasarkan rating ulasan aktual; produk tanpa ulasan tetap menampilkan lima bintang netral dan teks Belum ada ulasan.
  - Menata banner iklan kedua dengan copy, tombol, dan link yang mengambil isi dari tabel `banners`.
- `website/assets/css/marketplace-refresh.css`
  - Melebarkan canvas desktop, memperbesar artwork kategori, memperbaiki kartu produk, dan menata banner iklan.
  - Tampilan navigasi bawah dan layout utama mobile tidak diganti; hero model di HP diberi tinggi minimum 180px agar logo FDR, judul, dan tombol tetap terbaca.
- `website/uploads/banners/`
  - `starparts-hero-scoopy.webp`
  - `starparts-hero-nmax.webp`
  - `starparts-hero-beat.webp`
  - `starparts-promo-hemat-bundling.webp`
- `website/database/phase25_uiux_banner_seed.sql`
  - Menambahkan tiga slide hero dan satu banner iklan sekunder ke tabel `banners`.

Foto motor di banner disusun dari aset gambar rekomendasi kendaraan yang memang sudah berada di ZIP website. Foto ban/OSRAM, logo FDR, dan gambar kategori menggunakan aset media website yang sudah tersedia; tidak mengganti logo utama atau foto produk katalog di database.

## Cara instalasi

**Persyaratan:** Phase 24 Marketplace/Seller Center sudah dipasang, termasuk kolom `banners.banner_mode` dan `banners.bundle_id`.

1. Backup file website dan database `strprtsmtr01_beta`.
2. Upload `website/index.php` ke document root `beta.starpartsmotor.com`, overwrite file lama.
3. Upload `website/assets/css/marketplace-refresh.css` ke folder yang sama di website, overwrite file lama.
4. Upload empat file di `website/uploads/banners/` ke folder `uploads/banners/` website. Buat folder jika belum ada.
5. Buka phpMyAdmin, pilih database `strprtsmtr01_beta`, lalu import `website/database/phase25_uiux_banner_seed.sql`.
6. Buka homepage dan lakukan hard refresh `Ctrl + F5`. Bersihkan cache CDN/server bila masih menampilkan banner lama.

**Jangan import SQL ini ke database `asfw2262_starparts`.** Tidak ada file yang perlu diunggah ke `order.starpartsmotor.com`.

## Dampak terhadap banner lama

Pada pemasangan pertama, SQL akan menonaktifkan banner aktif di placement `home` agar homepage langsung menampilkan tiga slide baru Scoopy, NMAX, dan Beat. Data banner lama tidak dihapus; banner tersebut dapat diaktifkan kembali dari pengelolaan Banner/Seller Center. Dua banner sekunder yang bertanda `[DEMO]` dari seed lama juga dinonaktifkan agar desain promo baru tidak bercampur dengan contoh banner lama.

SQL bersifat aman untuk dijalankan ulang: judul banner Phase 25 yang sudah ada tidak diduplikasi, dan banner aktif lama tidak dinonaktifkan ulang bila slide Scoopy Phase 25 sudah ditemukan.

## Perilaku harga dan keranjang

- Harga kartu produk menggunakan `spm_ecom_product_variants()` dan `retail_price` yang tersimpan pada katalog ecommerce (harga sebelum PPN 11%, konsisten dengan detail produk).
- Bila satu produk memiliki beberapa varian, kartu menampilkan harga terendah sebagai harga awal dan menyediakan dropdown ukuran. Harga berubah sesuai ukuran yang dipilih.
- Tombol Masukkan Keranjang mengirim `action=add`, `variant_id`, `quantity=1`, dan CSRF token ke `cart.php`, mengikuti kontrak keranjang yang sudah digunakan website.
- Produk tanpa varian aktif dengan harga tetap menampilkan tautan detail, bukan tombol tambah yang tidak valid.
- Bintang mengambil rating dan jumlah ulasan aktual; tidak membuat klaim 5 bintang untuk produk yang belum memiliki ulasan.

## Rollback

Pulihkan `index.php` dan `assets/css/marketplace-refresh.css` dari backup/patch UI sebelumnya, hapus empat aset banner Phase 25 jika tidak dipakai lagi, lalu nonaktifkan empat record banner Phase 25 dari menu Banner. Banner lama yang dinonaktifkan pada pemasangan pertama dapat diaktifkan kembali melalui menu tersebut.

## Batas pengujian

Pemeriksaan sintaks PHP/JavaScript, keberadaan aset lokal, struktur SQL, dan integritas ZIP dilakukan secara lokal. Import SQL pada hosting, tampilan browser live, dan transaksi add-to-cart pada staging belum dilakukan dari lingkungan ini. Lakukan uji di `beta.starpartsmotor.com` sebelum produksi.

**Catatan referensi iklan:** tautan prnt.sc untuk poin banner iklan hanya mengembalikan halaman Lightshot, bukan konten screenshot yang dapat diperiksa di sesi ini. Banner promo yang disediakan sudah memakai arah visual Starparts merah-hitam, FDR, ban, dan OSRAM. Untuk menyamakan layout iklan poin 5 persis dengan referensinya, unggah screenshot tersebut langsung sebagai file gambar.
