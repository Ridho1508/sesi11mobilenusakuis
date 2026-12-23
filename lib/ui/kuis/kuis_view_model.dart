import 'package:flutter/foundation.dart';
import '../../data/repositories/soal_repository.dart';
import '../../domain/models/soal.dart';

class KuisViewModel extends ChangeNotifier {
  KuisViewModel(String kategori, {SoalRepository? repository})
      : daftar = (repository ?? SoalRepository()).ambilSoal(kategori);

  final List<Soal> daftar;
  final List<int?> jawaban = [];
  int nomor = 0;
  int skor = 0;
  int? dipilih;
  bool dijawab = false;

  Soal get soal => daftar[nomor];

  // pilihan null berarti waktu habis
  void jawab(int? pilihan) {
    if (dijawab) return;
    dijawab = true;
    dipilih = pilihan;
    jawaban.add(pilihan);
    if (pilihan == soal.jawabanBenar) skor += 100;
    notifyListeners();
  }

  // false jika soal sudah habis
  bool lanjut() {
    if (nomor == daftar.length - 1) return false;
    nomor++;
    dipilih = null;
    dijawab = false;
    notifyListeners();
    return true;
  }
}
