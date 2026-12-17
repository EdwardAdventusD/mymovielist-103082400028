# MyMovieList

Aplikasi katalog film pribadi untuk mencatat film yang sudah atau mau ditonton.
Project UTS Take-Home Pemrograman Perangkat Bergerak, Semester Ganjil 2026/2027.

## Identitas

 Nama: Edward Adventus Dembo
 NIM: 103082400028
 Kelas: SE-07-02
 Email: edward.a.4242@gmail.com
 Mata Kuliah: Pemrograman Perangkat Bergerak
 Kampus: Telkom University, Direktorat Kampus Surabaya

## Fitur Utama

- Bottom Navigation 3 tab (Beranda, Daftar Film, Profil) dengan IndexedStack.
- Beranda: header gradient, kartu statistik (Total Film, Rata Rating, Genre Top), 3 film terbaru.
- Daftar Film: chip filter genre (reactive), tambah film lewat dialog form dengan validasi.
- Tap item = Detail, long press = Edit, double tap = Hapus (dengan konfirmasi).
- Kamera: preview, ganti kamera depan/belakang, ambil foto, thumbnail, dan simpan sebagai poster.
- Notifikasi memakai Get.snackbar dengan warna berbeda per aksi.

## Tech Stack

- Flutter + Dart
- [get](https://pub.dev/packages/get) (GetX): state management, dependency injection, navigasi
- [camera](https://pub.dev/packages/camera): kamera
- flutter_test: unit test

## Struktur Folder

```
lib/
  main.dart
  models/        film.dart
  controllers/   film_controller.dart
  pages/         home_page, beranda_page, film_list_page, profil_page,
                 film_detail_page, film_edit_page, kamera_page
  utils/         statistik.dart
  widgets/       kartu_film, chip_filter, form_film, poster_film
test/            statistik_test.dart
```

## Cara Menjalankan

```bash
git clone https://github.com/EdwardAdventusD/mymovielist-103082400028.git
cd mymovielist-103082400028
flutter pub get
flutter run -d chrome.
flutter test         # menjalankan unit test
```

## Credit

- Modul Praktikum Pemrograman Perangkat Bergerak (Laboratorium Praktikum Informatika, Telkom University)
- Dokumentasi resmi Flutter, Dart, package 'get', dan package 'camera'
- Bantuan AI (Claude, ChatGPT) untuk menyusun draf kode;