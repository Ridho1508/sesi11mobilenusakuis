import 'package:flutter/material.dart';
import '../../domain/models/riwayat.dart';
import '../core/komponen.dart';

class PembahasanScreen extends StatelessWidget {
  const PembahasanScreen({super.key, required this.hasil});
  final Riwayat hasil;

  Widget _kotak(String label, String isi, bool benar) => Container(
        width: double.infinity,
        margin: const EdgeInsets.only(top: 8),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
            color: Color(benar ? 0xFFDCFCE7 : 0xFFFEE2E2),
            borderRadius: BorderRadius.circular(12)),
        child: Text('$label\n$isi', style: const TextStyle(color: Colors.black)),
      );

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: Text('Pembahasan (${hasil.benar}/${hasil.soal.length} benar)')),
        body: ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: hasil.soal.length,
          itemBuilder: (context, i) {
            final s = hasil.soal[i];
            final j = hasil.jawaban[i];
            final benar = j == s.jawabanBenar;
            return Kartu(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('Soal ${i + 1}'),
                Text(s.pertanyaan, style: const TextStyle(fontWeight: FontWeight.bold)),
                _kotak('Jawaban Kamu', j == null ? 'Waktu habis' : s.pilihan[j], benar),
                if (!benar) _kotak('Jawaban Benar', s.pilihan[s.jawabanBenar], true),
              ]),
            );
          },
        ),
      );
}
