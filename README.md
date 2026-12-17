# **# MyMovieList**

# 

# Aplikasi katalog film pribadi untuk mencatat film yang sudah atau mau ditonton.

# Project UTS Take-Home Pemrograman Perangkat Bergerak, Semester Ganjil 2026/2027.

# 

# **## Identitas**

# 

# &#x20;Nama: Edward Adventus Dembo

# &#x20;NIM: 103082400028

# &#x20;Kelas: SE-07-02

# &#x20;Email: edward.a.4242@gmail.com

# &#x20;Mata Kuliah: Pemrograman Perangkat Bergerak

# &#x20;Kampus: Telkom University, Direktorat Kampus Surabaya

# 

# **## Fitur Utama**

# 

# \- Bottom Navigation 3 tab (Beranda, Daftar Film, Profil) dengan IndexedStack.

# \- Beranda: header gradient, kartu statistik (Total Film, Rata Rating, Genre Top), 3 film terbaru.

# \- Daftar Film: chip filter genre (reactive), tambah film lewat dialog form dengan validasi.

# \- Tap item = Detail, long press = Edit, double tap = Hapus (dengan konfirmasi).

# \- Kamera: preview, ganti kamera depan/belakang, ambil foto, thumbnail, dan simpan sebagai poster.

# \- Notifikasi memakai Get.snackbar dengan warna berbeda per aksi.

# 

# **## Tech Stack**

# 

# \- Flutter + Dart

# \- \[get](https://pub.dev/packages/get) (GetX): state management, dependency injection, navigasi

# \- \[camera](https://pub.dev/packages/camera): kamera

# \- flutter\_test: unit test

# 

# **## Struktur Folder**

# 

# ```

# lib/

# &#x20; main.dart

# &#x20; models/        film.dart

# &#x20; controllers/   film\_controller.dart

# &#x20; pages/         home\_page, beranda\_page, film\_list\_page, profil\_page,

# &#x20;                film\_detail\_page, film\_edit\_page, kamera\_page

# &#x20; utils/         statistik.dart

# &#x20; widgets/       kartu\_film, chip\_filter, form\_film, poster\_film

# test/            statistik\_test.dart

# ```

# 

# **## Cara Menjalankan**

# 

# ```bash

# git clone https://github.com/EdwardAdventusD/mymovielist-103082400028.git

# cd mymovielist-103082400028

# flutter pub get

# flutter run          # pakai chrome dengan emulator Android atau HP

# flutter test         # menjalankan unit test

# ```

# 

# Catatan: kamera butuh permission CAMERA di `android/app/src/main/AndroidManifest.xml`

# dan `minSdk = 21` di `android/app/build.gradle.kts`.

# 

# **## Credit**

# 

# \- Modul Praktikum Pemrograman Perangkat Bergerak (Laboratorium Praktikum Informatika, Telkom University)

# \- Dokumentasi resmi Flutter, Dart, package `get`, dan package `camera`

# \- Bantuan AI (Claude) untuk menyusun draf kode; seluruh kode sudah dipelajari dan dipahami penulis

# \- (isi di sini jika memakai tutorial YouTube: judul, channel, link)

