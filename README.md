# NusaBookstore — PPM Sesi 4

## Identitas Mahasiswa

| Keterangan | Informasi |
|---|---|
| Nama | Dimas Budi Santoso |
| NIM | 20240040002 |
| Program Studi | Teknik Informatika |
| Universitas | Universitas Nusa Putra |
| Mata Kuliah | Pemrograman Perangkat Mobile |
| Pertemuan | Sesi 4 |

## Deskripsi Aplikasi

NusaBookstore merupakan aplikasi toko buku sederhana berbasis Flutter yang menerapkan state management menggunakan Provider dan ChangeNotifier. Aplikasi memungkinkan pengguna melihat katalog buku, menambahkan buku ke keranjang, mengatur jumlah pembelian, melihat total pembayaran secara otomatis, melakukan simulasi checkout, serta mengganti tema Light Mode dan Dark Mode.

## Fitur Aplikasi

- Katalog dengan empat pilihan buku.
- Penambahan buku ke keranjang belanja.
- Badge jumlah buku secara real-time.
- Penambahan dan pengurangan jumlah buku.
- Perhitungan total harga secara otomatis.
- Navigasi halaman katalog dan keranjang.
- Simulasi checkout menggunakan SnackBar.
- Pengosongan keranjang setelah checkout.
- Light Mode dan Dark Mode.
- Tampilan responsif pada perangkat mobile.

## Teknologi yang Digunakan

- Flutter 3.50.3
- Dart 3.14.3
- Provider
- ChangeNotifier
- MultiProvider
- Material UI
- Intl
- Android Emulator API 37
- Visual Studio Code

## Struktur Project

```text
lib/
├── main.dart
├── models/
│   └── book.dart
├── providers/
│   ├── cart_provider.dart
│   └── theme_provider.dart
└── screens/
    ├── catalog_screen.dart
    └── cart_screen.dart

test/
└── widget_test.dart

screenshots/
```

## Cara Menjalankan Aplikasi

1. Pastikan Flutter SDK sudah terinstal.
2. Buka folder project menggunakan Visual Studio Code.
3. Instal dependency:

```bash
flutter pub get
```

4. Hubungkan perangkat Android atau jalankan emulator.
5. Jalankan aplikasi:

```bash
flutter run
```

## Dokumentasi Aplikasi

### Katalog Buku

![Katalog Buku](screenshots/01_katalog.png)

### Badge Keranjang

![Badge Keranjang](screenshots/02_badge_keranjang.png)

### Keranjang Belanja

![Keranjang Belanja](screenshots/03_keranjang.png)

### Light Mode

![Light Mode](screenshots/04_light_mode.png)

### Dark Mode

![Dark Mode](screenshots/05_dark_mode.png)

### Checkout Berhasil

![Checkout](screenshots/06_checkout.png)

## Pengujian Aplikasi

Pengujian dilakukan menggunakan Flutter Widget Test dengan perintah:

```bash
flutter test --concurrency=1
```

| Pengujian | Hasil |
|---|---|
| Katalog buku berhasil ditampilkan | Passed |
| Tambah buku dan total harga keranjang | Passed |
| Light Mode dan Dark Mode berfungsi | Passed |
| Checkout berhasil dan keranjang kosong | Passed |

Hasil pengujian: 4 dari 4 pengujian berhasil (100%).

![Widget Test](screenshots/07_widget_test.png)

## Kesimpulan

Aplikasi NusaBookstore berhasil menerapkan state management menggunakan Provider, ChangeNotifier, dan MultiProvider. Pengelolaan keranjang belanja, perhitungan total harga, perubahan tema, serta proses checkout dapat berjalan sesuai hasil pengujian. Seluruh widget test yang dilakukan berhasil tanpa kegagalan.