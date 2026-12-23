import 'package:flutter/material.dart';

const ungu = Color(0xFF3525CD), kuning = Color(0xFFF9BD22), mint = Color(0xFF3CDDC7);

class Kartu extends StatelessWidget {
  const Kartu({super.key, required this.child, this.warna, this.onTap});
  final Widget child;
  final Color? warna;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) => Card(
        color: warna ?? Theme.of(context).colorScheme.surface,
        elevation: 1,
        margin: const EdgeInsets.only(bottom: 12),
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: InkWell(
            onTap: onTap,
            child: Padding(padding: const EdgeInsets.all(16), child: child)),
      );
}

class IkonKategori extends StatelessWidget {
  const IkonKategori(this.kategori, {super.key, this.radius = 24, this.hero = true});
  final String kategori;
  final double radius;
  final bool hero;

  @override
  Widget build(BuildContext context) {
    final ikon = switch (kategori) {
      'Fakultas' => Icons.school_outlined,
      'Fasilitas' => Icons.apartment,
      'Sejarah' => Icons.history_edu,
      _ => Icons.bolt,
    };
    final bulat = CircleAvatar(
        radius: radius,
        backgroundColor: const Color(0xFFE2DFFF),
        child: Icon(ikon, size: radius, color: ungu));
    return hero ? Hero(tag: 'kategori-$kategori', child: bulat) : bulat;
  }
}

Widget judul(String teks) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 10),
    child: Text(teks, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)));

Widget statistik(String nilai, String label) => Expanded(
    child: Kartu(
        child: Column(children: [
      Text(nilai, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
      Text(label, textAlign: TextAlign.center, style: const TextStyle(fontSize: 12)),
    ])));
