import 'package:flutter/material.dart';
import 'package:flutter_image_cache/gallery_page.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('GalleryPage menampilkan AppBar dan tombol hapus cache',
      (tester) async {
    await tester.pumpWidget(const MaterialApp(home: GalleryPage()));

    expect(find.text('Image Cache'), findsOneWidget);
    expect(find.byIcon(Icons.delete_outline), findsOneWidget);
    expect(find.byType(GridView), findsOneWidget);
  });
}
