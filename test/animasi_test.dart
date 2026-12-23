import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nusa_kuis/data/repositories/soal_repository.dart';
import 'package:nusa_kuis/domain/models/riwayat.dart';
import 'package:nusa_kuis/ui/hasil/hasil_screen.dart';
import 'package:nusa_kuis/ui/kuis/kuis_screen.dart';

void main() {
  final soal = SoalRepository().ambilSoal('Sejarah').first;
  // satu jawaban benar = 100 poin
  final hasil = Riwayat('Sejarah', [soal], [soal.jawabanBenar]);

  testWidgets('jawaban benar: hijau, skor naik, bar berhenti', (tester) async {
    await tester.pumpWidget(
        const MaterialApp(home: KuisScreen(kategori: 'Sejarah')));
    await tester.pump(const Duration(seconds: 2));

    final teks = find.text(soal.pilihan[soal.jawabanBenar]);
    await tester.tap(teks);
    await tester.pump();

    final kotak = tester.widget<AnimatedContainer>(
        find.ancestor(of: teks, matching: find.byType(AnimatedContainer)));
    expect((kotak.decoration as BoxDecoration).color, const Color(0xFFDCFCE7));
    expect(find.text('Skor: 100'), findsOneWidget);

    double? nilaiBar() => tester
        .widget<LinearProgressIndicator>(find.byType(LinearProgressIndicator))
        .value;
    final sebelum = nilaiBar();
    await tester.pump(const Duration(milliseconds: 500));
    expect(nilaiBar(), sebelum);
  });

  testWidgets('skor akhir menghitung naik dari 0', (tester) async {
    await tester.pumpWidget(MaterialApp(home: HasilScreen(hasil: hasil)));
    expect(find.text('0 Poin'), findsOneWidget);
    await tester.pumpAndSettle();
    expect(find.text('100 Poin'), findsOneWidget);
  });

  testWidgets('animasi dimatikan: skor langsung tampil', (tester) async {
    await tester.pumpWidget(MaterialApp(
      builder: (context, child) => MediaQuery(
        data: MediaQuery.of(context).copyWith(disableAnimations: true),
        child: child!,
      ),
      home: HasilScreen(hasil: hasil),
    ));
    await tester.pump();
    expect(find.text('100 Poin'), findsOneWidget);
  });
}
