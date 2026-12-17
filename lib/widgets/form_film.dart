import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../models/film.dart';

class FormFilm extends StatefulWidget {
  final String? judulForm;
  final String labelSimpan;
  final Film? film; // null = tambah baru, ada isi = edit
  final void Function(Film) onSimpan;
  final VoidCallback onBatal;

  const FormFilm({
    super.key,
    this.judulForm,
    required this.labelSimpan,
    this.film,
    required this.onSimpan,
    required this.onBatal,
  });

  @override
  State<FormFilm> createState() => _FormFilmState();
}

class _FormFilmState extends State<FormFilm> {
  late TextEditingController judulController;
  late TextEditingController catatanController;
  late RxString genre;
  late RxDouble rating;
  late Rx<DateTime> tanggal;
  final errorJudul = ''.obs;

  @override
  void initState() {
    super.initState();
    final f = widget.film;
    judulController = TextEditingController(text: f?.judul ?? '');
    catatanController = TextEditingController(text: f?.catatan ?? '');
    genre = (f?.genre ?? daftarGenre.first).obs;
    rating = (f?.rating ?? 5.0).obs;
    tanggal = (f?.tglTonton ?? DateTime.now()).obs;
  }

  @override
  void dispose() {
    judulController.dispose();
    catatanController.dispose();
    super.dispose();
  }

  Future<void> _pilihTanggal() async {
    final hasil = await showDatePicker(
      context: context,
      initialDate: tanggal.value,
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (hasil != null) {
      tanggal.value = hasil;
    }
  }

  void _simpan() {
    final judul = judulController.text.trim();

    // Validasi: judul minimal 2 karakter
    if (judul.length < 2) {
      errorJudul.value = 'Judul wajib diisi minimal 2 karakter';
      Get.snackbar(
        'Validasi Gagal',
        'Judul film minimal 2 karakter',
        backgroundColor: Colors.orange,
        colorText: Colors.white,
        duration: const Duration(seconds: 2),
      );
      return;
    }
    errorJudul.value = '';

    widget.onSimpan(
      Film(
        id: widget.film?.id ?? DateTime.now().millisecondsSinceEpoch.toString(),
        judul: judul,
        genre: genre.value,
        rating: rating.value,
        tglTonton: tanggal.value,
        catatan: catatanController.text.trim(),
        posterPath: widget.film?.posterPath,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (widget.judulForm != null) ...[
          Text(
            widget.judulForm!,
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 12),
        ],
        Obx(
          () => TextField(
            controller: judulController,
            decoration: InputDecoration(
              labelText: 'Judul',
              prefixIcon: const Icon(Icons.movie),
              border: const OutlineInputBorder(),
              errorText: errorJudul.value.isEmpty ? null : errorJudul.value,
            ),
          ),
        ),
        const SizedBox(height: 12),
        TextField(
          controller: catatanController,
          maxLines: 3,
          decoration: const InputDecoration(
            labelText: 'Catatan',
            border: OutlineInputBorder(),
          ),
        ),
        const SizedBox(height: 12),
        DropdownButtonFormField<String>(
          initialValue: genre.value,
          decoration: const InputDecoration(
            labelText: 'Genre',
            border: OutlineInputBorder(),
          ),
          items: daftarGenre
              .map((g) => DropdownMenuItem(value: g, child: Text(g)))
              .toList(),
          onChanged: (nilai) {
            if (nilai != null) genre.value = nilai;
          },
        ),
        const SizedBox(height: 12),
        Obx(
          () => Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Rating: ${rating.value.toStringAsFixed(1)}'),
              Slider(
                value: rating.value,
                min: 0,
                max: 10,
                divisions: 20,
                label: rating.value.toStringAsFixed(1),
                onChanged: (nilai) => rating.value = nilai,
              ),
            ],
          ),
        ),
        Obx(
          () => Row(
            children: [
              Expanded(
                child: Text(
                  'Tanggal Tonton: ${tanggal.value.day}/${tanggal.value.month}/${tanggal.value.year}',
                ),
              ),
              TextButton.icon(
                onPressed: _pilihTanggal,
                icon: const Icon(Icons.calendar_today),
                label: const Text('Pilih'),
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            TextButton(onPressed: widget.onBatal, child: const Text('BATAL')),
            const SizedBox(width: 8),
            ElevatedButton(onPressed: _simpan, child: Text(widget.labelSimpan)),
          ],
        ),
      ],
    );
  }
}
