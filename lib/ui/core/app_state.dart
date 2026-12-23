import 'dart:math';
import 'package:flutter/material.dart';
import '../../domain/models/riwayat.dart';

// disimpan di memori: kembali kosong saat aplikasi ditutup
class AppState extends ChangeNotifier {
  final List<Riwayat> riwayat = [];
  bool gelap = false;
  bool suara = true;

  int get poin => riwayat.fold(0, (t, r) => t + r.skor);
  int get terbaik => riwayat.fold(0, (t, r) => max(t, r.skor));
  int get akurasi {
    final total = riwayat.fold(0, (t, r) => t + r.soal.length);
    final benar = riwayat.fold(0, (t, r) => t + r.benar);
    return total == 0 ? 0 : (benar * 100 / total).round();
  }

  double progres(String k) => riwayat
      .where((r) => r.kategori == k)
      .fold(0.0, (t, r) => max(t, r.benar / r.soal.length));

  void simpan(Riwayat r) {
    riwayat.insert(0, r);
    notifyListeners();
  }

  void atur({bool? modeGelap, bool? bunyi}) {
    gelap = modeGelap ?? gelap;
    suara = bunyi ?? suara;
    notifyListeners();
  }
}

final appState = AppState();
