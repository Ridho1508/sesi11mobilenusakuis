import 'package:flutter/material.dart';
import '../../domain/models/riwayat.dart';
import '../core/komponen.dart';
import '../core/motion.dart';
import '../kuis/kuis_screen.dart';
import '../pembahasan/pembahasan_screen.dart';

class HasilScreen extends StatelessWidget {
  const HasilScreen({super.key, required this.hasil});
  final Riwayat hasil;

  @override
  Widget build(BuildContext context) => Scaffold(
        body: SafeArea(
          child: ListView(padding: const EdgeInsets.all(24), children: [
            const CircleAvatar(
                radius: 40,
                backgroundColor: Color(0xFFFFEFD4),
                child: Icon(Icons.emoji_events_outlined, size: 40, color: Color(0xFF5C4300))),
            const SizedBox(height: 16),
            Text('Kategori ${hasil.kategori} Selesai', textAlign: TextAlign.center),
            TweenAnimationBuilder<int>(
              tween: IntTween(begin: 0, end: hasil.skor),
              duration: Motion.durasi(context, Motion.hitung),
              curve: Motion.kurva,
              builder: (context, nilai, child) => Text('$nilai Poin',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.displaySmall),
            ),
            Text(
                hasil.benar == hasil.soal.length
                    ? 'Keren banget, semua benar!'
                    : 'Tetap semangat, cek pembahasannya!',
                textAlign: TextAlign.center),
            const SizedBox(height: 16),
            Row(children: [
              statistik('${hasil.benar}', '✅ Jawaban Benar'),
              statistik('${hasil.soal.length - hasil.benar}', '❌ Jawaban Salah'),
            ]),
            Kartu(
              onTap: () => Navigator.push(
                  context, Motion.rute(context, PembahasanScreen(hasil: hasil))),
              child: const Text('📖 Lihat pembahasan jawaban'),
            ),
            FilledButton(
              onPressed: () => Navigator.pushReplacement(context,
                  Motion.rute(context, KuisScreen(kategori: hasil.kategori))),
              child: const Text('Ulangi Kuis'),
            ),
            OutlinedButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Pilih Kategori Lain'),
            ),
          ]),
        ),
      );
}
