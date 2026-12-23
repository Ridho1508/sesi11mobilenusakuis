import 'package:flutter/material.dart';
import '../../core/motion.dart';

class PilihanJawaban extends StatelessWidget {
  const PilihanJawaban({
    super.key,
    required this.huruf,
    required this.teks,
    required this.benar,
    required this.salah,
    required this.onTap,
  });

  final String huruf;
  final String teks;
  final bool benar;
  final bool salah;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final warna = benar
        ? const Color(0xFFDCFCE7)
        : salah
            ? const Color(0xFFFEE2E2)
            : Theme.of(context).colorScheme.surface;

    return AnimatedContainer(
      duration: Motion.durasi(context, Motion.warna),
      curve: Motion.kurva,
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: warna,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
            color: benar ? Colors.green : salah ? Colors.red : Colors.black12,
            width: 1.5),
      ),
      child: Material(
        type: MaterialType.transparency,
        child: ListTile(
          textColor: benar || salah ? Colors.black : null,
          iconColor: benar ? Colors.green.shade800 : Colors.red.shade800,
          leading: CircleAvatar(child: Text(huruf)),
          title: Text(teks),
          trailing: benar
              ? const Icon(Icons.check_circle)
              : salah
                  ? const Icon(Icons.cancel)
                  : null,
          onTap: onTap,
        ),
      ),
    );
  }
}
