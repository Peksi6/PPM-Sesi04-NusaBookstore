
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
- Penghapusan buku ketika jumlah mencapai nol.
- Perhitungan subtotal dan total harga secara otomatis.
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
├── 01_katalog.png
├── 02_badge_keranjang.png
├── 03_keranjang.png
├── 04_light_mode.png
├── 05_dark_mode.png
├── 06_checkout.png
├── 07_widget_test.png
├── 08_tambah_jumlah.png
└── 09_kurang_jumlah.png
```

## Cara Menjalankan Aplikasi

1. Pastikan Flutter SDK sudah terinstal.
2. Clone repository GitHub:

```bash
git clone https://github.com/Peksi6/PPM-Sesi04-NusaBookstore.git
```

3. Masuk ke folder project:

```bash
cd PPM-Sesi04-NusaBookstore
```

4. Instal dependency:

```bash
flutter pub get
```

5. Hubungkan perangkat Android atau jalankan emulator.
6. Jalankan aplikasi:

```bash
flutter run
```

## Dokumentasi Aplikasi

### 1. Katalog Buku

Halaman utama menampilkan empat pilihan buku beserta judul, penulis, harga, dan tombol tambah ke keranjang.

![Katalog Buku](screenshots/01_katalog.png)

### 2. Badge Keranjang

Badge pada ikon keranjang menampilkan jumlah buku yang dipilih dan diperbarui secara otomatis menggunakan Provider.

![Badge Keranjang](screenshots/02_badge_keranjang.png)

### 3. Keranjang Belanja

Halaman keranjang menampilkan daftar buku yang dipilih, harga satuan, jumlah buku, subtotal, dan total pembayaran.

![Keranjang Belanja](screenshots/03_keranjang.png)

### 4. Light Mode

Tampilan aplikasi menggunakan tema terang yang dikelola melalui ThemeProvider.

![Light Mode](screenshots/04_light_mode.png)

### 5. Dark Mode

Tampilan aplikasi menggunakan tema gelap. Perubahan tema diterapkan secara global melalui ThemeProvider.

![Dark Mode](screenshots/05_dark_mode.png)

### 6. Checkout Berhasil

Proses checkout menampilkan notifikasi keberhasilan melalui SnackBar dan mengosongkan seluruh isi keranjang.

![Checkout](screenshots/06_checkout.png)

### 7. Penambahan Jumlah Buku (+)

Tombol tambah digunakan untuk meningkatkan jumlah buku dalam keranjang. CartProvider memperbarui jumlah buku, subtotal, dan total pembayaran secara otomatis melalui notifyListeners().

![Tambah Jumlah Buku](screenshots/08_tambah_jumlah.png)

### 8. Pengurangan Jumlah Buku (-)

Tombol kurang digunakan untuk mengurangi jumlah buku dalam keranjang. CartProvider memperbarui jumlah buku, subtotal, dan total pembayaran secara otomatis. Apabila jumlah buku mencapai nol, buku tersebut dihapus dari keranjang.

![Kurang Jumlah Buku](screenshots/09_kurang_jumlah.png)

## Pengujian Aplikasi

### Flutter Analyze

Pemeriksaan source code dilakukan menggunakan perintah:

```bash
flutter analyze
```

Hasil pemeriksaan:

```text
No issues found!
```

### Flutter Widget Test

Pengujian dilakukan menggunakan Flutter Widget Test dengan perintah:

```bash
flutter test --concurrency=1
```

| No. | Pengujian | Hasil |
|---|---|---|
| 1 | Katalog buku berhasil ditampilkan | Passed |
| 2 | Tambah buku dan total harga keranjang | Passed |
| 3 | Light Mode dan Dark Mode berfungsi | Passed |
| 4 | Checkout berhasil dan keranjang kosong | Passed |

Hasil pengujian: 4 dari 4 pengujian berhasil (100%).

![Widget Test](screenshots/07_widget_test.png)

## Kesimpulan

Aplikasi NusaBookstore berhasil menerapkan state management menggunakan Provider, ChangeNotifier, dan MultiProvider. CartProvider digunakan untuk mengelola keranjang belanja, penambahan dan pengurangan jumlah buku, serta perhitungan total harga secara otomatis. ThemeProvider digunakan untuk mengelola perubahan tema Light Mode dan Dark Mode secara global.

Berdasarkan hasil Flutter Analyze, tidak ditemukan permasalahan pada source code. Seluruh widget test yang dilakukan juga berhasil dengan tingkat keberhasilan 100%.
