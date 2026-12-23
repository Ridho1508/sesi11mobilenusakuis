import 'package:flutter/material.dart';
import '../../core/motion.dart';

class BarWaktu extends StatelessWidget {
  const BarWaktu({super.key, required this.animasi});

  final Animation<double> animasi;

  @override
  Widget build(BuildContext context) {
    final diam = MediaQuery.disableAnimationsOf(context);
    final total = Motion.waktuSoal.inSeconds;

    return AnimatedBuilder(
      animation: animasi,
      builder: (context, child) {
        final detik = ((1 - animasi.value) * total).ceil();
        return Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            LinearProgressIndicator(
              // tanpa animasi: bar turun per detik, tidak bergerak halus
              value: diam ? detik / total : 1 - animasi.value,
              minHeight: 10,
            ),
            Text('$detik detik'),
          ],
        );
      },
    );
  }
}
