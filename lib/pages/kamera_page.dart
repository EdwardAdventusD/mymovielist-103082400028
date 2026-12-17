import 'package:flutter/foundation.dart' show kIsWeb;

import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/film_controller.dart';
import '../widgets/poster_film.dart';

class KameraFilmPage extends StatefulWidget {
  final String filmId;

  const KameraFilmPage({super.key, required this.filmId});

  @override
  State<KameraFilmPage> createState() => _KameraFilmPageState();
}

class _KameraFilmPageState extends State<KameraFilmPage> {
  final c = Get.find<FilmController>();

  CameraController? kamera;
  List<CameraDescription> daftarKamera = [];
  int indexKamera = 0;

  final siap = false.obs; // true jika preview kamera sudah siap
  final fotoPath = ''.obs; // path foto terakhir yang diambil
  final pesanError = ''.obs;

  @override
  void initState() {
    super.initState();
    _mulaiKamera();
  }

  @override
  void dispose() {
    kamera?.dispose();
    super.dispose();
  }

  // Cari kamera, pilih kamera belakang sebagai default
  Future<void> _mulaiKamera() async {
    try {
      daftarKamera = await availableCameras();
      if (daftarKamera.isEmpty) {
        pesanError.value = 'Kamera tidak ditemukan';
        return;
      }
      int awal = daftarKamera.indexWhere(
        (k) => k.lensDirection == CameraLensDirection.back,
      );
      if (awal == -1) awal = 0;
      await _pasangKamera(awal);
    } catch (e) {
      pesanError.value = 'Gagal membuka kamera: $e';
    }
  }

  // Menyalakan kamera pada index tertentu (dipakai juga saat ganti kamera)
  Future<void> _pasangKamera(int index) async {
    siap.value = false;
    // Tunggu 1 frame agar preview lama sudah dilepas sebelum controller lama di-dispose
    await WidgetsBinding.instance.endOfFrame;
    await kamera?.dispose();
    kamera = null;

    final baru = CameraController(
      daftarKamera[index],
      ResolutionPreset.medium,
      enableAudio: false,
    );
    try {
      await baru.initialize();
    } catch (e) {
      await baru.dispose();
      pesanError.value = 'Gagal membuka kamera: $e';
      return;
    }
    if (!mounted) {
      await baru.dispose();
      return;
    }
    kamera = baru;
    indexKamera = index;
    siap.value = true;
  }

  // Bergantian kamera depan dan belakang tanpa restart aplikasi
  Future<void> _gantiKamera() async {
    if (!siap.value) return;
    final arahSekarang = daftarKamera[indexKamera].lensDirection;
    final tujuan = daftarKamera.indexWhere(
      (k) => k.lensDirection != arahSekarang,
    );
    if (tujuan == -1) {
      Get.snackbar(
        'Info',
        'Perangkat ini hanya punya 1 kamera',
        backgroundColor: Colors.orange,
        colorText: Colors.white,
      );
      return;
    }
    await _pasangKamera(tujuan);
  }

  Future<void> _ambilFoto() async {
    final k = kamera;
    if (!siap.value || k == null || k.value.isTakingPicture) return;
    try {
      final foto = await k.takePicture();
      fotoPath.value = foto.path;
    } catch (e) {
      Get.snackbar(
        'Error',
        'Gagal mengambil foto: $e',
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
  }

  // Simpan path foto ke controller, tutup sheet, kembali ke Detail
  Future<void> _gunakanFoto() async {
    c.setPosterPath(widget.filmId, fotoPath.value);
    await c.kembali(); // tutup bottom sheet
    Get.back(); // kembali ke halaman Detail
    Get.snackbar(
      'Poster Tersimpan',
      'Foto dipakai sebagai poster film',
      backgroundColor: Colors.deepPurple,
      colorText: Colors.white,
    );
  }

  // Tampilkan foto full-size di ModalBottomSheet
  void _lihatFoto() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (sheetContext) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                gambarDariPath(
                  fotoPath.value,
                  tinggi: MediaQuery.of(sheetContext).size.height * 0.6,
                  fit: BoxFit.contain,
                ),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    OutlinedButton(
                      onPressed: () => c.kembali(),
                      child: const Text('Close'),
                    ),
                    ElevatedButton(
                      onPressed: _gunakanFoto,
                      child: const Text('Gunakan Foto Ini'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(title: const Text('Kamera Film')),
      body: Stack(
        children: [
          // Preview kamera
          Positioned.fill(
            child: Obx(() {
              if (pesanError.value.isNotEmpty) {
                return Center(
                  child: Text(
                    pesanError.value,
                    textAlign: TextAlign.center,
                    style: const TextStyle(color: Colors.white),
                  ),
                );
              }
              if (!siap.value || kamera == null) {
                return const Center(child: CircularProgressIndicator());
              }
              if (kIsWeb) {
                // Di web ukuran preview diberi kotak tetap lalu diskalakan memenuhi layar
                return ClipRect(
                  child: SizedBox.expand(
                    child: FittedBox(
                      fit: BoxFit.cover,
                      child: SizedBox(
                        width: 640,
                        height: 480,
                        child: CameraPreview(kamera!),
                      ),
                    ),
                  ),
                );
              }
              return Center(child: CameraPreview(kamera!));
            }),
          ),
          // Thumbnail 60x60 di pojok kanan atas
          Positioned(
            top: 12,
            right: 12,
            child: Obx(() {
              if (fotoPath.value.isEmpty) return const SizedBox.shrink();
              return GestureDetector(
                onTap: _lihatFoto,
                child: Container(
                  width: 60,
                  height: 60,
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.white, width: 2),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(6),
                    child: gambarDariPath(fotoPath.value, fit: BoxFit.cover),
                  ),
                ),
              );
            }),
          ),
          // Tombol ganti kamera dan ambil foto
          Positioned(
            left: 0,
            right: 0,
            bottom: 32,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                FloatingActionButton(
                  heroTag: 'tombolGanti',
                  onPressed: _gantiKamera,
                  child: const Icon(Icons.cameraswitch),
                ),
                const SizedBox(width: 32),
                FloatingActionButton(
                  heroTag: 'tombolAmbil',
                  onPressed: _ambilFoto,
                  child: const Icon(Icons.camera_alt),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
