import 'dart:io';

import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';

// Menampilkan gambar dari path hasil kamera.
// Android/iOS: path file biasa (Image.file). Web: alamat blob (Image.network).
Widget gambarDariPath(
  String path, {
  double? lebar,
  double? tinggi,
  BoxFit fit = BoxFit.cover,
  Widget Function(BuildContext, Object, StackTrace?)? errorBuilder,
}) {
  if (kIsWeb) {
    return Image.network(
      path,
      width: lebar,
      height: tinggi,
      fit: fit,
      errorBuilder: errorBuilder,
    );
  }
  return Image.file(
    File(path),
    width: lebar,
    height: tinggi,
    fit: fit,
    errorBuilder: errorBuilder,
  );
}

class PosterFilm extends StatelessWidget {
  final String? posterPath;
  final double lebar;
  final double tinggi;

  const PosterFilm({
    super.key,
    required this.posterPath,
    required this.lebar,
    required this.tinggi,
  });

  Widget _placeholder() {
    return Container(
      width: lebar,
      height: tinggi,
      color: Colors.grey.shade300,
      child: const Icon(Icons.movie, size: 32, color: Colors.grey),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (posterPath == null) return _placeholder();
    return gambarDariPath(
      posterPath!,
      lebar: lebar,
      tinggi: tinggi,
      errorBuilder: (context, error, stackTrace) => _placeholder(),
    );
  }
}
