# Sistem Informasi Petani Kopi Giri Mekar

Source code tahap awal aplikasi web data petani kopi.

## Teknologi
- HTML/PHP untuk struktur halaman
- CSS untuk desain responsive
- JavaScript untuk validasi, tabel dinamis, dan pencarian
- Chart.js untuk grafik awal

## Struktur folder
```text
data-petani-kopi/
├── assets/
│   ├── css/style.css
│   └── js/script.js
└── index.php
```

## Cara menjalankan
1. Ekstrak folder `data-petani-kopi` ke `C:\xampp\htdocs`.
2. Jalankan Apache dari XAMPP.
3. Buka `http://localhost/data-petani-kopi/` di browser.

Chart.js dimuat melalui CDN sehingga membutuhkan koneksi internet.

## Catatan
Versi ini mencakup tahap HTML, CSS, dan JavaScript awal. Data disimpan sementara di array JavaScript sehingga akan hilang ketika halaman dimuat ulang. Integrasi PHP-MySQL, CRUD database, pengelolaan data panen, dan grafik yang mengambil data dari database akan ditambahkan pada tahap selanjutnya.
