import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/film_controller.dart';
import '../models/film.dart';
import '../widgets/form_film.dart';

class FilmEditPage extends StatelessWidget {
  final Film film;

  const FilmEditPage({super.key, required this.film});

  @override
  Widget build(BuildContext context) {
    final c = Get.find<FilmController>();

    return Scaffold(
      appBar: AppBar(title: const Text('Edit Film')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: FormFilm(
          labelSimpan: 'PERBARUI',
          film: film,
          onSimpan: (filmBaru) async {
            c.updateFilm(filmBaru);
            await c.kembali(); // kembali ke daftar
            Get.snackbar(
              'Berhasil',
              'Film "${filmBaru.judul}" diperbarui',
              backgroundColor: Colors.blue,
              colorText: Colors.white,
            );
          },
          onBatal: () => c.kembali(),
        ),
      ),
    );
  }
}
