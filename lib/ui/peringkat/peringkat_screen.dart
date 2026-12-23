import 'package:flutter/material.dart';
import '../core/app_state.dart';
import '../core/komponen.dart';

class PeringkatScreen extends StatelessWidget {
  const PeringkatScreen({super.key});

  Widget _podium(String nama, int poin, int posisi, double tinggi) => Expanded(
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          CircleAvatar(backgroundColor: posisi == 1 ? kuning : mint, child: Text(nama[0])),
          Text('$nama\n$poin', textAlign: TextAlign.center),
          Container(
              height: tinggi,
              margin: const EdgeInsets.all(4),
              alignment: Alignment.center,
              color: ungu,
              child: Text('$posisi', style: const TextStyle(color: Colors.white, fontSize: 20))),
        ]),
      );

  @override
  Widget build(BuildContext context) => ListenableBuilder(
      listenable: appState,
      builder: (context, child) {
        // peserta lain adalah data contoh
        final data = [
          ('Nadia', 2180), ('Dimas', 1940), ('Siti', 1720), ('Fajar', 1590),
          ('Aulia', 1380), ('Ridho (Kamu)', appState.poin),
        ]..sort((a, b) => b.$2.compareTo(a.$2));
        return ListView(padding: const EdgeInsets.all(16), children: [
          judul('Peringkat (data contoh)'),
          Kartu(
              child: Row(crossAxisAlignment: CrossAxisAlignment.end, children: [
            _podium(data[1].$1, data[1].$2, 2, 50),
            _podium(data[0].$1, data[0].$2, 1, 80),
            _podium(data[2].$1, data[2].$2, 3, 36),
          ])),
          for (var i = 3; i < data.length; i++)
            Kartu(
                warna: data[i].$1.contains('Kamu')
                    ? Theme.of(context).colorScheme.primaryContainer
                    : null,
                child: Text('${i + 1}.  ${data[i].$1}  —  ${data[i].$2}')),
          judul('Riwayat Skor Saya'),
          if (appState.riwayat.isEmpty) const Text('Belum ada. Mainkan satu kuis dulu.'),
          for (final r in appState.riwayat)
            ListTile(
              leading: IkonKategori(r.kategori, hero: false),
              title: Text(r.kategori),
              subtitle: Text('${r.benar}/${r.soal.length} benar'),
              trailing: Text('${r.skor}'),
            ),
        ]);
      });
}
