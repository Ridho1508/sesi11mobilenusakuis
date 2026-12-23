import 'package:flutter/material.dart';
import '../core/app_state.dart';
import '../core/komponen.dart';

class ProfilScreen extends StatelessWidget {
  const ProfilScreen({super.key});

  Widget _lencana(IconData ikon, String nama, bool dapat) => Expanded(
        child: Opacity(
          opacity: dapat ? 1 : 0.35,
          child: Kartu(
              child: Column(children: [
            Icon(ikon, color: kuning, size: 32),
            Text(nama, textAlign: TextAlign.center, style: const TextStyle(fontSize: 12)),
          ])),
        ),
      );

  @override
  Widget build(BuildContext context) => ListenableBuilder(
      listenable: appState,
      builder: (context, child) => ListView(padding: const EdgeInsets.all(16), children: [
            judul('Profil'),
            const Kartu(
                child: ListTile(
              leading: CircleAvatar(child: Text('RS')),
              title: Text('Ridho Safutra'),
              subtitle: Text('S1 Teknik Informatika • Angkatan 2024'),
            )),
            Row(children: [
              statistik('${appState.riwayat.length}', 'Kuis Dimainkan'),
              statistik('${appState.akurasi}%', 'Akurasi'),
              statistik('${appState.terbaik}', 'Skor Terbaik'),
            ]),
            judul('Lencana Pencapaian'),
            Row(children: [
              _lencana(Icons.local_fire_department, 'Kuis Pertama', appState.riwayat.isNotEmpty),
              _lencana(Icons.verified, 'Master Sejarah', appState.progres('Sejarah') == 1),
              _lencana(Icons.military_tech, '1000 Poin', appState.poin >= 1000),
            ]),
            judul('Pengaturan'),
            SwitchListTile(
              title: const Text('Mode Gelap'),
              value: appState.gelap,
              onChanged: (v) => appState.atur(modeGelap: v),
            ),
            SwitchListTile(
              title: const Text('Suara Kuis'),
              value: appState.suara,
              onChanged: (v) => appState.atur(bunyi: v),
            ),
          ]));
}
