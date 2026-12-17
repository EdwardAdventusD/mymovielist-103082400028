import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/film_controller.dart';
import '../models/film.dart';
import '../widgets/chip_filter.dart';
import '../widgets/form_film.dart';
import '../widgets/kartu_film.dart';
// import 'film_detail_page.dart';
// import 'film_edit_page.dart';

class FilmListPage extends StatelessWidget {
  const FilmListPage({super.key});

  // Dialog form tambah film
  void _tampilDialogTambah(FilmController c) {
    Get.dialog(
      Dialog(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: FormFilm(
            judulForm: 'Tambah Film',
            labelSimpan: 'SIMPAN',
            onSimpan: (film) async {
              c.tambahFilm(film);
              await c.kembali(); // tutup dialog
              Get.snackbar(
                'Berhasil',
                'Film "${film.judul}" ditambahkan',
                backgroundColor: Colors.green,
                colorText: Colors.white,
              );
            },
            onBatal: () => c.kembali(),
          ),
        ),
      ),
    );
  }

  // Dialog konfirmasi hapus
  void _konfirmasiHapus(FilmController c, Film film) {
    Get.dialog(
      AlertDialog(
        title: const Text('Hapus Film'),
        content: Text('Hapus film ${film.judul}?'),
        actions: [
          TextButton(onPressed: () => c.kembali(), child: const Text('BATAL')),
          TextButton(
            onPressed: () async {
              c.hapusFilm(film.id);
              await c.kembali();
              Get.snackbar(
                'Dihapus',
                'Film "${film.judul}" berhasil dihapus',
                backgroundColor: Colors.red,
                colorText: Colors.white,
              );
            },
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final c = Get.find<FilmController>();

    return Scaffold(
      appBar: AppBar(title: const Text('Daftar Film')),
      body: Column(
        children: [
          // Chip filter genre
          SizedBox(
            height: 56,
            child: Obx(
              () => ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                children: [
                  ChipFilter(
                    label: 'Semua',
                    aktif: c.filterGenre.value == '',
                    onTap: () => c.gantiFilter(''),
                  ),
                  for (final genre in daftarGenre)
                    ChipFilter(
                      label: genre,
                      aktif: c.filterGenre.value == genre,
                      onTap: () => c.gantiFilter(genre),
                    ),
                ],
              ),
            ),
          ),
          // Daftar film (otomatis berubah saat data/filter berubah)
          Expanded(
            child: Obx(() {
              final data = c.filmTerfilter;
              if (data.isEmpty) {
                return const Center(child: Text('Belum ada film'));
              }
              return ListView.builder(
                itemCount: data.length,
                itemBuilder: (context, index) {
                  final film = data[index];
                  return KartuFilm(
                    film: film,
                    onTap: () => Get.to(() => FilmDetailPage(filmId: film.id)),
                    onLongPress: () => Get.to(() => FilmEditPage(film: film)),
                    onDoubleTap: () => _konfirmasiHapus(c, film),
                  );
                },
              );
            }),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: const Text('Mau tambah film?'),
              action: SnackBarAction(
                label: 'TAMBAH',
                onPressed: () => _tampilDialogTambah(c),
              ),
            ),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}