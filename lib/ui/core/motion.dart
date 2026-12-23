import 'package:flutter/material.dart';

class Motion {
  static const waktuSoal = Duration(seconds: 15); // batas waktu kuis, bukan hiasan
  static const jeda = Duration(milliseconds: 1200); // waktu membaca jawaban
  static const warna = Duration(milliseconds: 300);
  static const skor = Duration(milliseconds: 400);
  static const hitung = Duration(milliseconds: 1200);
  static const transisi = Duration(milliseconds: 500);
  static const kurva = Curves.easeInOut;

  static Duration durasi(BuildContext context, Duration normal) =>
      MediaQuery.disableAnimationsOf(context) ? Duration.zero : normal;

  static Route<void> rute(BuildContext context, Widget halaman) {
    final d = durasi(context, transisi);
    return PageRouteBuilder<void>(
      transitionDuration: d,
      reverseTransitionDuration: d,
      pageBuilder: (context, a, b) => halaman,
      transitionsBuilder: (context, a, b, child) => FadeTransition(
        opacity: CurvedAnimation(parent: a, curve: kurva),
        child: child,
      ),
    );
  }
}
