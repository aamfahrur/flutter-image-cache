# flutter_image_cache

Sampel sederhana **caching gambar jaringan di Flutter**: satu repo, satu fitur.

Gambar diunduh sekali, disimpan di disk, lalu dibaca dari cache pada pembukaan berikutnya, sehingga tetap tampil saat offline dan hemat kuota.

## Fitur

- Grid 30 gambar dari [picsum.photos](https://picsum.photos)
- Cache disk otomatis via `cached_network_image`
- Placeholder saat loading dan ikon fallback saat gagal
- `memCacheWidth` untuk menekan pemakaian memori
- Tombol hapus cache (disk + memori) di AppBar

## Cara mencoba

```bash
flutter pub get
flutter run
```

Uji cache:

1. Jalankan app saat **online** dan tunggu gambar termuat.
2. Matikan internet, tutup app, lalu buka lagi. Gambar tetap tampil.
3. Tekan ikon tempat sampah untuk menghapus cache. Saat offline, gambar akan menjadi ikon error.

## Cara kerja

| Lapisan | Mekanisme |
| --- | --- |
| Memori | `ImageCache` bawaan Flutter |
| Disk | `flutter_cache_manager` (dipakai `cached_network_image`) |

Kode utama ada di [lib/gallery_page.dart](lib/gallery_page.dart).

## Stack

Flutter 3.41 · `cached_network_image` · `flutter_cache_manager`
