class Soal {
  final int id;
  final String kategori;
  final String pertanyaan;
  final List<String> pilihan;
  final int jawabanBenar; // indeks pada pilihan

  const Soal({
    required this.id,
    required this.kategori,
    required this.pertanyaan,
    required this.pilihan,
    required this.jawabanBenar,
  });
}
