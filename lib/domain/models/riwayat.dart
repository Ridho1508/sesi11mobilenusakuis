import 'soal.dart';

class Riwayat {
  final String kategori;
  final List<Soal> soal;
  final List<int?> jawaban;
  Riwayat(this.kategori, this.soal, this.jawaban);

  int get benar => [
        for (var i = 0; i < jawaban.length; i++)
          if (jawaban[i] == soal[i].jawabanBenar) i
      ].length;
  int get bonus => kategori == 'Tantangan' && benar == soal.length ? 50 : 0;
  int get skor => benar * 100 + bonus;
}
