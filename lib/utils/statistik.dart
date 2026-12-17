import '../models/film.dart';

// Rata-rata rating, 0.0 untuk list kosong, dibulatkan 2 desimal
double hitungRataRating(List<Film> daftar) {
  if (daftar.isEmpty) return 0.0;

  double total = 0;
  for (var film in daftar) {
    total += film.rating;
  }

  double rata = total / daftar.length;
  return double.parse(rata.toStringAsFixed(2));
}

// Nama genre yang paling banyak muncul, "Belum ada" untuk list kosong
String genreTerbanyak(List<Film> daftar) {
  if (daftar.isEmpty) return 'Belum ada';

  // Map: key = nama genre, value = jumlah film
  Map<String, int> hitung = {};
  for (var film in daftar) {
    hitung[film.genre] = (hitung[film.genre] ?? 0) + 1;
  }

  String terbanyak = '';
  int jumlahMax = 0;
  hitung.forEach((genre, jumlah) {
    if (jumlah > jumlahMax) {
      jumlahMax = jumlah;
      terbanyak = genre;
    }
  });
  return terbanyak;
}

// Film dengan rating >= minRating, diurutkan dari rating terbesar
List<Film> filterFavorit(List<Film> daftar, double minRating) {
  var hasil = daftar.where((film) => film.rating >= minRating).toList();
  hasil.sort((a, b) => b.rating.compareTo(a.rating));
  return hasil;
}
