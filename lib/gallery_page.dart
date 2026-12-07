import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_cache_manager/flutter_cache_manager.dart';

/// Galeri gambar yang di-cache ke disk.
///
/// Buka sekali saat online, lalu matikan internet dan buka ulang:
/// gambar tetap tampil karena dibaca dari cache.
class GalleryPage extends StatefulWidget {
  const GalleryPage({super.key});

  @override
  State<GalleryPage> createState() => _GalleryPageState();
}

class _GalleryPageState extends State<GalleryPage> {
  static const _imageCount = 30;

  // Key berubah setelah cache dihapus agar semua gambar dimuat ulang.
  int _reloadKey = 0;

  String _url(int id) => 'https://picsum.photos/id/$id/400/400';

  Future<void> _clearCache() async {
    await DefaultCacheManager().emptyCache(); // cache disk
    PaintingBinding.instance.imageCache.clear(); // cache memori
    PaintingBinding.instance.imageCache.clearLiveImages();

    if (!mounted) return;
    setState(() => _reloadKey++);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Cache dihapus')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Image Cache'),
        actions: [
          IconButton(
            tooltip: 'Hapus cache',
            icon: const Icon(Icons.delete_outline),
            onPressed: _clearCache,
          ),
        ],
      ),
      body: GridView.builder(
        key: ValueKey(_reloadKey),
        padding: const EdgeInsets.all(8),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          mainAxisSpacing: 8,
          crossAxisSpacing: 8,
        ),
        itemCount: _imageCount,
        itemBuilder: (context, index) {
          return ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: CachedNetworkImage(
              imageUrl: _url(index + 10),
              fit: BoxFit.cover,
              // Decode di ukuran kecil agar hemat memori.
              memCacheWidth: 400,
              placeholder: (_, _) => const ColoredBox(
                color: Color(0x11000000),
                child: Center(child: CircularProgressIndicator(strokeWidth: 2)),
              ),
              errorWidget: (_, _, _) => const ColoredBox(
                color: Color(0x11000000),
                child: Icon(Icons.broken_image_outlined),
              ),
            ),
          );
        },
      ),
    );
  }
}
