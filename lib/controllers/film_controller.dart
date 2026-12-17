import 'package:get/get.dart';

import '../models/film.dart';

class FilmController extends GetxController {
  var daftarFilm = <Film>[].obs;
  var filterGenre = "".obs;

  // Film yang sudah disaring sesuai chip genre yang aktif
  List<Film> get filmTerfilter {
    if (filterGenre.value.isEmpty) return daftarFilm.toList();
    return daftarFilm.where((f) => f.genre == filterGenre.value).toList();
  }

  // 3 film dengan tanggal tonton paling baru
  List<Film> get filmTerbaru {
    final urut = daftarFilm.toList();
    urut.sort((a, b) => b.tglTonton.compareTo(a.tglTonton));
    return urut.take(3).toList();
  }

  void tambahFilm(Film film) {
    daftarFilm.add(film);
  }

  void updateFilm(Film filmBaru) {
    final index = daftarFilm.indexWhere((f) => f.id == filmBaru.id);
    if (index != -1) {
      daftarFilm[index] = filmBaru;
    }
  }

  void hapusFilm(String id) {
    daftarFilm.removeWhere((f) => f.id == id);
  }

  void setPosterPath(String id, String path) {
    final index = daftarFilm.indexWhere((f) => f.id == id);
    if (index != -1) {
      daftarFilm[index].posterPath = path;
      daftarFilm.refresh(); // beri tahu Obx bahwa isi list berubah
    }
  }

  void gantiFilter(String genre) {
    filterGenre.value = genre;
  }

  // Get.back() hanya menutup snackbar jika snackbar sedang tampil,
  // jadi snackbar ditutup dulu supaya halaman/dialog benar-benar tertutup.
  Future<void> kembali() async {
    if (Get.isSnackbarOpen) {
      await Get.closeCurrentSnackbar();
    }
    Get.back();
  }
}
