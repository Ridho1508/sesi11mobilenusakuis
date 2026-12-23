import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../domain/models/riwayat.dart';
import '../core/app_state.dart';
import '../core/komponen.dart';
import '../core/motion.dart';
import '../hasil/hasil_screen.dart';
import 'kuis_view_model.dart';
import 'widgets/bar_waktu.dart';
import 'widgets/pilihan_jawaban.dart';

class KuisScreen extends StatefulWidget {
  const KuisScreen({super.key, required this.kategori});

  final String kategori;

  @override
  State<KuisScreen> createState() => _KuisScreenState();
}

class _KuisScreenState extends State<KuisScreen>
    with SingleTickerProviderStateMixin {
  late final KuisViewModel _vm = KuisViewModel(widget.kategori);
  late final AnimationController _waktu;

  @override
  void initState() {
    super.initState();
    _waktu = AnimationController(
      vsync: this,
      duration: Motion.waktuSoal,
      // agar 15 detik tidak dipercepat saat animasi sistem dimatikan
      animationBehavior: AnimationBehavior.preserve,
    )..addStatusListener((status) {
        if (status == AnimationStatus.completed) _jawab(null);
      });
    _waktu.forward();
  }

  void _jawab(int? pilihan) {
    if (_vm.dijawab) return;
    _waktu.stop();
    _vm.jawab(pilihan);
    if (appState.suara) SystemSound.play(SystemSoundType.click);
  }

  void _lanjut() {
    if (!mounted) return;
    if (_vm.lanjut()) {
      _waktu.forward(from: 0);
      return;
    }
    final hasil = Riwayat(widget.kategori, _vm.daftar, _vm.jawaban);
    appState.simpan(hasil);
    Navigator.pushReplacement(
        context, Motion.rute(context, HasilScreen(hasil: hasil)));
  }

  @override
  void dispose() {
    _waktu.dispose();
    _vm.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          leading: const CloseButton(), title: Text('Kuis ${widget.kategori}')),
      body: ListenableBuilder(
        listenable: _vm,
        builder: (context, child) => ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Center(child: IkonKategori(widget.kategori, radius: 36)),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Soal ${_vm.nomor + 1}/${_vm.daftar.length}'),
                AnimatedSwitcher(
                  duration: Motion.durasi(context, Motion.skor),
                  switchInCurve: Motion.kurva,
                  switchOutCurve: Motion.kurva,
                  transitionBuilder: (child, animation) =>
                      ScaleTransition(scale: animation, child: child),
                  child: Text(
                    'Skor: ${_vm.skor}',
                    key: ValueKey(_vm.skor),
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            BarWaktu(animasi: _waktu),
            const SizedBox(height: 16),
            Kartu(
              child: Text(_vm.soal.pertanyaan,
                  style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            ),
            for (var i = 0; i < _vm.soal.pilihan.length; i++)
              PilihanJawaban(
                key: ValueKey('${_vm.soal.id}-$i'),
                huruf: 'ABCD'[i],
                teks: _vm.soal.pilihan[i],
                benar: _vm.dijawab && i == _vm.soal.jawabanBenar,
                salah: _vm.dijawab &&
                    i == _vm.dipilih &&
                    i != _vm.soal.jawabanBenar,
                onTap: _vm.dijawab ? null : () => _jawab(i),
              ),
            if (_vm.dijawab)
              FilledButton(
                onPressed: _lanjut,
                child: Text(_vm.nomor == _vm.daftar.length - 1
                    ? 'Lihat Hasil'
                    : 'Soal Berikutnya'),
              ),
          ],
        ),
      ),
    );
  }
}
