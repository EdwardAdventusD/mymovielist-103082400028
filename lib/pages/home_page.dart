import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'beranda_page.dart';
import 'film_list_page.dart';
import 'profil_page.dart';

class HomePage extends StatelessWidget {
  HomePage({super.key});

  // Nomor tab yang aktif (reactive)
  final tabAktif = 0.obs;

  final List<Widget> halaman = const [
    BerandaPage(),
    FilmListPage(),
    ProfilPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Scaffold(
        // IndexedStack menjaga state tiap tab agar tidak hilang saat pindah tab
        body: IndexedStack(index: tabAktif.value, children: halaman),
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: tabAktif.value,
          onTap: (index) => tabAktif.value = index,
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Beranda'),
            BottomNavigationBarItem(
              icon: Icon(Icons.movie),
              label: 'Daftar Film',
            ),
            BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profil'),
          ],
        ),
      ),
    );
  }
}
