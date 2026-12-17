import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/film_controller.dart';
import '../models/film.dart';
import '../utils/statistik.dart';
import '../widgets/poster_film.dart';
import 'film_detail_page.dart';

class BerandaPage extends StatelessWidget {
  const BerandaPage({super.key});

  // Satu kolom statistik (angka besar + label)
  Widget _metrik(String nilai, String label) {
    return Expanded(
      child: Column(
        children: [
          Text(
            nilai,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 4),
          Text(label, style: const TextStyle(color: Colors.grey)),
        ],
      ),
    );
  }

  Widget _kartuTerbaru(Film film) {
    return GestureDetector(
      onTap: () => Get.to(() => FilmDetailPage(filmId: film.id)),
      child: Container(
        width: 130,
        margin: const EdgeInsets.only(right: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: PosterFilm(
                posterPath: film.posterPath,
                lebar: 130,
                tinggi: 150,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              film.judul,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            Text('⭐ ${film.rating.toStringAsFixed(1)}'),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final c = Get.find<FilmController>();

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            clipBehavior: Clip.none,
            children: [
              // Header gradient
              Container(
                width: double.infinity,
                height: 200,
                padding: const EdgeInsets.symmetric(horizontal: 20),
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Colors.indigo, Colors.purpleAccent],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: const SafeArea(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: 16),
                      Text(
                        'MyMovieList',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        'Katalog film pribadimu',
                        style: TextStyle(color: Colors.white70),
                      ),
                    ],
                  ),
                ),
              ),
              // Kartu statistik yang menumpuk di atas header
              Positioned(
                left: 16,
                right: 16,
                top: 140,
                child: Card(
                  elevation: 4,
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Obx(
                      () => Row(
                        children: [
                          _metrik('${c.daftarFilm.length}', 'Total Film'),
                          _metrik(
                            hitungRataRating(c.daftarFilm).toString(),
                            'Rata Rating',
                          ),
                          _metrik(genreTerbanyak(c.daftarFilm), 'Genre Top'),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 60),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              'Film Terbaru',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),
          const SizedBox(height: 8),
          Obx(() {
            final terbaru = c.filmTerbaru;
            if (terbaru.isEmpty) {
              return const Padding(
                padding: EdgeInsets.all(16),
                child: Text('Belum ada film. Tambah lewat tab Daftar Film.'),
              );
            }
            return SizedBox(
              height: 220,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: terbaru.length,
                itemBuilder: (context, index) => _kartuTerbaru(terbaru[index]),
              ),
            );
          }),
        ],
      ),
    );
  }
}
