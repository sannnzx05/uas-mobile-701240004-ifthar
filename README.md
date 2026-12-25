# IFTHAR – Ramadan Food Explorer

**IFTHAR** merupakan aplikasi mobile berbasis Flutter yang dirancang untuk membantu pengguna menemukan inspirasi menu sahur dan berbuka puasa selama bulan Ramadan. Aplikasi ini juga menghadirkan fitur *Takjil Hunting* dengan konsep gamifikasi agar pengalaman menjelajahi berbagai makanan khas Ramadan menjadi lebih menarik dan menyenangkan.

## Tentang Aplikasi

Selama bulan Ramadan, pengguna sering membutuhkan inspirasi menu makanan untuk sahur dan berbuka puasa. IFTHAR hadir sebagai solusi dengan menyediakan rekomendasi makanan, resep, tutorial memasak, serta fitur pencatatan makanan takjil yang sudah dicoba.

Aplikasi ini menggabungkan konsep **Ramadan Food Explorer** dan **Gamifikasi** untuk memberikan pengalaman penggunaan yang interaktif.

### Tujuan Aplikasi

- Memberikan rekomendasi menu sahur dan berbuka puasa.
- Menyediakan informasi bahan dan cara membuat makanan.
- Membantu pengguna mencatat takjil yang sudah dicoba.
- Memberikan pengalaman Ramadan yang lebih menarik melalui sistem poin, level, dan pencapaian.

## Identitas Pengembang

| Keterangan | Informasi |
|---|---|
| Nama | Sanuri |
| NIM | 701240004 |
| Kelas | SI 5 |
| Program Studi | Sistem Informasi |
| Nama Aplikasi | IFTHAR |

## Fitur Aplikasi

1. **Beranda** – Menampilkan informasi dan navigasi utama aplikasi.
2. **Menu Sahur** – Menyediakan berbagai rekomendasi makanan sahur.
3. **Menu Iftar** – Menyediakan inspirasi makanan untuk berbuka puasa.
4. **Detail Makanan** – Menampilkan deskripsi, bahan, resep, dan tutorial pembuatan makanan.
5. **Takjil Hunting** – Memungkinkan pengguna mencatat takjil yang sudah dicoba.
6. **Gamifikasi** – Menghadirkan sistem poin, level, quest, dan achievement.
7. **Meal Planner** – Membantu pengguna mengatur jadwal menu makanan.
8. **Favorites** – Menyimpan makanan favorit pengguna.
9. **Dynamic Theme** – Menyediakan pilihan tema Original dan Maghrib/Senja.
10. **Splash Screen Animation** – Menghadirkan animasi pembuka saat aplikasi dijalankan.
11. **Profil Pengguna** – Menampilkan informasi dan progres aktivitas pengguna.

## Tampilan Aplikasi

Berikut beberapa dokumentasi tampilan utama aplikasi IFTHAR.

### 1. Beranda
![Home IFTHAR](screenshots/home.jpeg)

### 2. Menu Sahur
![Menu Sahur IFTHAR](screenshots/sahur.jpeg)

### 3. Menu Iftar
![Menu Iftar IFTHAR](screenshots/ifthar.jpeg)

### 4. Takjil Hunting
![Takjil Hunting IFTHAR](screenshots/hunting.jpeg)

### 5. Profil Pengguna
![Profil IFTHAR](screenshots/profile.jpeg)

## Teknologi yang Digunakan

Aplikasi IFTHAR dikembangkan menggunakan teknologi berikut:

| Teknologi / Package | Kegunaan |
|---|---|
| Flutter 3.47.5 | Framework pengembangan aplikasi |
| Dart 3.x | Bahasa pemrograman |
| Material Design 3 | Sistem desain antarmuka |
| Provider | State management |
| SQLite / sqflite | Penyimpanan data lokal |
| sqflite_common_ffi_web | Dukungan database SQLite pada web |
| intl | Format tanggal dan waktu |
| table_calendar | Komponen kalender untuk pengaturan jadwal |

**Backend:** Aplikasi menggunakan penyimpanan database lokal SQLite dan tidak menggunakan backend server eksternal.

## Struktur Folder Project

```text
lib/
├── database/
├── models/
├── providers/
├── screens/
├── services/
├── theme/
├── utils/
├── widgets/
└── main.dart

assets/
└── images/

screenshots/
├── home.jpeg
├── sahur.jpeg
├── ifthar.jpeg
├── hunting.jpeg
└── profile.jpeg

test/
android/
ios/
web/
linux/
macos/
windows/

pubspec.yaml
pubspec.lock
README.md
```

## Cara Menjalankan Aplikasi

Pastikan Flutter dan Dart sudah terpasang pada perangkat.

1. Clone repository:

```bash
git clone https://github.com/sannnzx05/uas-mobile-701240004-ifthar.git
```

2. Masuk ke folder project:

```bash
cd uas-mobile-701240004-ifthar
```

3. Install dependency:

```bash
flutter pub get
```

4. Jalankan aplikasi:

```bash
flutter run
```

Untuk menjalankan melalui browser Chrome:

```bash
flutter run -d chrome
```

## Download Aplikasi

## Download Aplikasi

**IFTHAR – Ramadan Food Explorer v1.0.0**

Aplikasi IFTHAR versi Android dapat diunduh melalui GitHub Releases.

[Download IFTHAR v1.0.0](https://github.com/sannnzx05/uas-mobile-701240004-ifthar/releases/tag/v1.0.0)

Nama file: `IFTHAR_701240004_v1.0.0.apk`

## Video Demo Aplikasi

Video demo aplikasi IFTHAR berisi penjelasan mengenai konsep aplikasi, demonstrasi fitur utama, penjelasan struktur dan kode program, serta pengujian aplikasi.

Video dapat diakses melalui Google Drive pada tautan berikut:

[**Tonton Video Demo IFTHAR – Google Drive**](https://drive.google.com/drive/folders/17XhtsRgf-_2Zet5PQtjMQQn_7fagvPro?usp=sharing)

## Repository GitHub

Source code aplikasi IFTHAR dapat diakses melalui repository berikut:

https://github.com/sannnzx05/uas-mobile-701240004-ifthar

## Referensi dan Sumber

Teknologi dan package yang digunakan:

- Flutter: https://flutter.dev/
- Dart: https://dart.dev/
- Provider: https://pub.dev/packages/provider
- sqflite: https://pub.dev/packages/sqflite
- sqflite_common_ffi_web: https://pub.dev/packages/sqflite_common_ffi_web
- intl: https://pub.dev/packages/intl
- table_calendar: https://pub.dev/packages/table_calendar

**Sumber aset:** Cantumkan sumber asli gambar makanan, ilustrasi, ikon, dan aset visual lain yang digunakan dalam aplikasi pada bagian ini.

---

**Dikembangkan oleh Sanuri**  
Program Studi Sistem Informasi  
NIM 701240004