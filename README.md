# Flutter Image Cache

![Flutter](https://img.shields.io/badge/Flutter-3.41-02569B?logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-3.11-0175C2?logo=dart&logoColor=white)
![Platform](https://img.shields.io/badge/platform-Android%20%7C%20iOS-lightgrey)

Contoh sederhana **caching gambar jaringan di Flutter**. Gambar diunduh sekali, disimpan di disk, lalu dibaca dari cache pada pembukaan berikutnya. Hasilnya gambar tetap tampil saat offline, loading lebih cepat, dan kuota lebih hemat.

> Bagian dari seri sampel Flutter: satu repo, satu fitur.

<!-- Ganti dengan screenshot / GIF demo -->
<!-- ![Demo](docs/demo.gif) -->

## Fitur

- Grid 30 gambar dari [picsum.photos](https://picsum.photos)
- Cache disk otomatis dengan `cached_network_image`
- Placeholder saat loading dan ikon fallback saat gagal
- `memCacheWidth` untuk membatasi pemakaian memori
- Tombol hapus cache (disk dan memori) di AppBar

## Cara menjalankan

Prasyarat: Flutter SDK 3.41+ dan emulator atau perangkat.

```bash
git clone https://github.com/<username>/flutter_image_cache.git
cd flutter_image_cache
flutter pub get
flutter run
```

## Cara menguji cache

1. Jalankan app saat **online** dan tunggu semua gambar termuat.
2. Matikan internet, tutup app, lalu buka lagi. Gambar tetap tampil dari cache.
3. Tekan ikon tempat sampah untuk menghapus cache. Saat offline, gambar berubah menjadi ikon error. Saat online, gambar diunduh ulang.

## Cara kerja

| Lapisan | Mekanisme | Fungsi |
| --- | --- | --- |
| Memori | `ImageCache` bawaan Flutter | Akses instan untuk gambar yang baru dilihat |
| Disk | `flutter_cache_manager` | Bertahan setelah app ditutup, dipakai saat offline |

Alur sederhananya:

```
CachedNetworkImage
  ├─ ada di memori?  → tampilkan
  ├─ ada di disk?    → baca, tampilkan
  └─ tidak ada       → unduh → simpan ke disk → tampilkan
```

Pada [lib/gallery_page.dart](lib/gallery_page.dart), `_clearCache()` memanggil `DefaultCacheManager().emptyCache()` untuk disk dan `imageCache.clear()` untuk memori. Setelah itu `GridView` dibangun ulang dengan `ValueKey` baru agar semua gambar dimuat ulang.

## Struktur project

```
lib/
├── main.dart          # entry point & tema
└── gallery_page.dart  # grid gambar + hapus cache
test/
└── widget_test.dart   # tes widget dasar
```

## Dependensi

- [cached_network_image](https://pub.dev/packages/cached_network_image)
- [flutter_cache_manager](https://pub.dev/packages/flutter_cache_manager)

## Troubleshooting

**Build Android gagal dengan pesan versi JDK (mis. `25.0.3`)**
JDK 25 bawaan Android Studio terlalu baru untuk Gradle 8.x. Project ini sudah memakai Gradle 9.1 dan Android Gradle Plugin 8.13. Alternatifnya, arahkan Flutter ke JDK 17 atau 21 dengan `flutter config --jdk-dir="<path>"`.

## Lisensi

MIT
