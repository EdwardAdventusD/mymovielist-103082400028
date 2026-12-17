import 'package:flutter/material.dart';

import '../models/film.dart';
import 'chip_filter.dart';
import 'poster_film.dart';

// Menampilkan rating 0-10 sebagai 5 bintang
class BintangRating extends StatelessWidget {
  final double rating;

  const BintangRating({super.key, required this.rating});

  @override
  Widget build(BuildContext context) {
    final nilai = rating / 2; // 10 poin -> 5 bintang
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (int i = 0; i < 5; i++)
          Icon(
            i + 1 <= nilai
                ? Icons.star
                : (i + 0.5 <= nilai ? Icons.star_half : Icons.star_border),
            color: Colors.amber,
            size: 18,
          ),
        const SizedBox(width: 4),
        Text(rating.toStringAsFixed(1), style: const TextStyle(fontSize: 12)),
      ],
    );
  }
}

class KartuFilm extends StatelessWidget {
  final Film film;
  final VoidCallback onTap;
  final VoidCallback onLongPress;
  final VoidCallback onDoubleTap;

  const KartuFilm({
    super.key,
    required this.film,
    required this.onTap,
    required this.onLongPress,
    required this.onDoubleTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: onTap,
        onLongPress: onLongPress,
        onDoubleTap: onDoubleTap,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: PosterFilm(
                  posterPath: film.posterPath,
                  lebar: 60,
                  tinggi: 80,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      film.judul,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    ChipGenre(genre: film.genre),
                    BintangRating(rating: film.rating),
                    const SizedBox(height: 4),
                    Text(
                      film.tanggalText,
                      style: const TextStyle(fontSize: 12, color: Colors.grey),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
