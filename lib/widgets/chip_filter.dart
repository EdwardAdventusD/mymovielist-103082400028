import 'package:flutter/material.dart';

// Warna tiap genre
Color warnaGenre(String genre) {
  switch (genre) {
    case 'Action':
      return Colors.red;
    case 'Drama':
      return Colors.purple;
    case 'Comedy':
      return Colors.orange.shade800;
    case 'Horror':
      return Colors.blueGrey.shade800;
    case 'Sci-Fi':
      return Colors.teal;
    default:
      return Colors.grey;
  }
}

// Chip untuk filter genre; chip aktif warnanya berbeda
class ChipFilter extends StatelessWidget {
  final String label;
  final bool aktif;
  final VoidCallback onTap;

  const ChipFilter({
    super.key,
    required this.label,
    required this.aktif,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: ChoiceChip(
        label: Text(label),
        selected: aktif,
        selectedColor: Colors.indigo,
        checkmarkColor: Colors.white,
        labelStyle: TextStyle(color: aktif ? Colors.white : Colors.black87),
        onSelected: (_) => onTap(),
      ),
    );
  }
}

// Label genre berwarna (dipakai di kartu dan halaman detail)
class ChipGenre extends StatelessWidget {
  final String genre;

  const ChipGenre({super.key, required this.genre});

  @override
  Widget build(BuildContext context) {
    return Chip(
      label: Text(
        genre,
        style: const TextStyle(color: Colors.white, fontSize: 12),
      ),
      backgroundColor: warnaGenre(genre),
      side: BorderSide.none,
      padding: EdgeInsets.zero,
      visualDensity: VisualDensity.compact,
    );
  }
}
