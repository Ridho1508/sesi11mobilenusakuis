import '../../domain/models/soal.dart';

class SoalRepository {
  static const _soal = [
    Soal(id: 1, kategori: 'Fakultas',
        pertanyaan: 'Prodi Teknik Informatika berada di fakultas apa?',
        pilihan: ['Bisnis dan Humaniora', 'Teknik, Komputer, dan Desain', 'Kedokteran', 'Pertanian'],
        jawabanBenar: 1),
    Soal(id: 2, kategori: 'Fakultas',
        pertanyaan: 'Prodi mana yang termasuk Fakultas Teknik, Komputer, dan Desain?',
        pilihan: ['Akuntansi', 'Hukum', 'Teknik Sipil', 'Manajemen'],
        jawabanBenar: 2),
    Soal(id: 3, kategori: 'Fakultas',
        pertanyaan: 'Desain Komunikasi Visual (DKV) berada di fakultas apa?',
        pilihan: ['Teknik, Komputer, dan Desain', 'Bisnis dan Humaniora', 'Psikologi', 'Farmasi'],
        jawabanBenar: 0),
    Soal(id: 4, kategori: 'Fasilitas',
        pertanyaan: 'Di mana mahasiswa biasanya meminjam buku di kampus?',
        pilihan: ['Kantin', 'Area parkir', 'Aula', 'Perpustakaan'],
        jawabanBenar: 3),
    Soal(id: 5, kategori: 'Fasilitas',
        pertanyaan: 'Praktikum pemrograman paling tepat dilakukan di mana?',
        pilihan: ['Laboratorium komputer', 'Masjid', 'Kantin', 'Lapangan'],
        jawabanBenar: 0),
    Soal(id: 6, kategori: 'Fasilitas',
        pertanyaan: 'Kampus Universitas Nusa Putra berada di kecamatan mana?',
        pilihan: ['Cikole', 'Cisaat', 'Cibadak', 'Cicurug'],
        jawabanBenar: 1),
    Soal(id: 7, kategori: 'Sejarah',
        pertanyaan: 'Tahun berapa Nusa Putra resmi menjadi universitas?',
        pilihan: ['2007', '2012', '2018', '2021'],
        jawabanBenar: 2),
    Soal(id: 8, kategori: 'Sejarah',
        pertanyaan: 'Apa bentuk Nusa Putra sebelum menjadi universitas?',
        pilihan: ['Akademi', 'Politeknik', 'Institut', 'Sekolah Tinggi Teknologi'],
        jawabanBenar: 3),
    Soal(id: 9, kategori: 'Sejarah',
        pertanyaan: 'Tahun berapa STT Nusa Putra diakui?',
        pilihan: ['2007', '1998', '2015', '2018'],
        jawabanBenar: 0),
  ];

  List<String> ambilKategori() => _soal.map((s) => s.kategori).toSet().toList();

  // Tantangan: campuran 5 soal dari semua kategori
  List<Soal> ambilSoal(String kategori) => kategori == 'Tantangan'
      ? [for (final i in [0, 3, 6, 1, 7]) _soal[i]]
      : _soal.where((s) => s.kategori == kategori).toList();
}
