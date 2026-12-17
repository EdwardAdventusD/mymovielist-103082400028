import 'dart:io';

import 'package:flutter/material.dart';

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
    return Image.file(
      File(posterPath!),
      width: lebar,
      height: tinggi,
      fit: BoxFit.cover,
      errorBuilder: (context, error, stackTrace) => _placeholder(),
    );
  }
}