// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';
import 'package:mymovielist_103082400028/models/film.dart';
import 'package:mymovielist_103082400028/utils/statistik.dart';

// Fungsi bantu untuk membuat film dengan cepat
Film buatFilm(String judul, String genre, double rating) {
  return Film(
    id: judul,
    judul: judul,
    genre: genre,
    rating: rating,
    tglTonton: DateTime(2026, 12, 1),
    catatan: '',
  );
}

void main() {
  group('hitungRataRating', () {
    test('list kosong menghasilkan 0.0', () {
      expect(hitungRataRating([]), 0.0);
    });

    test('rata-rata dibulatkan 2 desimal', () {
      final data = [
        buatFilm('A', 'Action', 8.0),
        buatFilm('B', 'Drama', 7.5),
        buatFilm('C', 'Drama', 9.0),
      ];
      expect(hitungRataRating(data), 8.17);
    });
  });

  group('genreTerbanyak', () {
    test('list kosong menghasilkan "Belum ada"', () {
      expect(genreTerbanyak([]), 'Belum ada');
    });

    test('mengembalikan genre yang paling sering muncul', () {
      final data = [
        buatFilm('A', 'Drama', 8.0),
        buatFilm('B', 'Action', 7.0),
        buatFilm('C', 'Drama', 9.0),
      ];
      expect(genreTerbanyak(data), 'Drama');
    });
  });

  group('filterFavorit', () {
    final data = [
      buatFilm('A', 'Drama', 8.0),
      buatFilm('B', 'Action', 6.5),
      buatFilm('C', 'Comedy', 9.0),
      buatFilm('D', 'Horror', 7.5),
    ];

    test('hanya film dengan rating >= minRating, urut dari terbesar', () {
      final hasil = filterFavorit(data, 8.0);
      expect(hasil.map((f) => f.judul).toList(), ['C', 'A']);
    });

    test('rating yang sama dengan minRating ikut dihitung', () {
      final hasil = filterFavorit(data, 7.5);
      expect(hasil.length, 3);
    });

    test('tidak ada yang memenuhi menghasilkan list kosong', () {
      expect(filterFavorit(data, 9.5), isEmpty);
    });
  });
}