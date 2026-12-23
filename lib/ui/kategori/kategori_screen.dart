import 'package:flutter/material.dart';
import '../../data/repositories/soal_repository.dart';
import '../core/app_state.dart';
import '../core/komponen.dart';
import '../core/motion.dart';
import '../kuis/kuis_screen.dart';

class KategoriScreen extends StatelessWidget {
  const KategoriScreen({super.key});

  @override
  Widget build(BuildContext context) => ListenableBuilder(
      listenable: appState,
      builder: (context, child) {
        final repo = SoalRepository();
        void main(String k) =>
            Navigator.push(context, Motion.rute(context, KuisScreen(kategori: k)));
        return ListView(padding: const EdgeInsets.all(16), children: [
          const Text('NusaKuis • Universitas Nusa Putra',
              style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
          judul('Halo, Ridho!'),
          Row(children: [
            statistik('${appState.poin}', 'Total Poin'),
            statistik(appState.riwayat.isEmpty ? '0 Hari' : '1 Hari', 'Streak Harian'),
          ]),
          Kartu(
            warna: const Color(0xFF4F46E5),
            child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              const Text('⚡ Bonus +50 jika benar semua',
                  style: TextStyle(color: kuning)),
              const Text('Tantangan Hari Ini',
                  style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
              const SizedBox(height: 12),
              FilledButton.icon(
                style: FilledButton.styleFrom(
                    backgroundColor: kuning, foregroundColor: Colors.black),
                onPressed: () => main('Tantangan'),
                icon: const Icon(Icons.play_arrow),
                label: const Text('Mulai Tantangan'),
              ),
            ]),
          ),
          judul('Pilih Kategori'),
          for (final k in repo.ambilKategori())
            Kartu(
              onTap: () => main(k),
              child: Row(children: [
                IkonKategori(k),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(k, style: const TextStyle(fontWeight: FontWeight.bold)),
                    Text('${repo.ambilSoal(k).length} Soal • ${(appState.progres(k) * 100).round()}%'),
                    const SizedBox(height: 6),
                    LinearProgressIndicator(value: appState.progres(k), color: mint),
                  ]),
                ),
              ]),
            ),
        ]);
      });
}
