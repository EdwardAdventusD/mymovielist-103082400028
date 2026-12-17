import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/film_controller.dart';
import '../widgets/chip_filter.dart';
import '../widgets/kartu_film.dart';
import '../widgets/poster_film.dart';
import 'kamera_page.dart';

class FilmDetailPage extends StatelessWidget {
  final String filmId;

  const FilmDetailPage({super.key, required this.filmId});

  @override
  Widget build(BuildContext context) {
    final c = Get.find<FilmController>();

    // Obx supaya poster langsung tampil setelah foto dipilih dari kamera
    return Obx(() {
      final film = c.daftarFilm.firstWhereOrNull((f) => f.id == filmId);

      if (film == null) {
        return Scaffold(
          appBar: AppBar(title: const Text('Detail Film')),
          body: const Center(child: Text('Film tidak ditemukan')),
        );
      }

      return Scaffold(
        appBar: AppBar(title: const Text('Detail Film')),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: PosterFilm(
                  posterPath: film.posterPath,
                  lebar: 200,
                  tinggi: 280,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                film.judul,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              ChipGenre(genre: film.genre),
              BintangRating(rating: film.rating),
              const SizedBox(height: 8),
              Text('Ditonton: ${film.tanggalText}'),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Text(
                      film.catatan.isEmpty
                          ? '(Tidak ada catatan)'
                          : film.catatan,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        floatingActionButton: FloatingActionButton(
          heroTag: 'tombolKamera',
          onPressed: () => Get.to(() => KameraFilmPage(filmId: film.id)),
          child: const Icon(Icons.camera_alt),
        ),
      );
    });
  }
}
