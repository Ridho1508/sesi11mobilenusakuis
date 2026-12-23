import 'package:flutter/material.dart';
import 'ui/core/app_state.dart';
import 'ui/core/komponen.dart';
import 'ui/kategori/kategori_screen.dart';
import 'ui/peringkat/peringkat_screen.dart';
import 'ui/profil/profil_screen.dart';

void main() => runApp(const NusaKuisApp());

ThemeData _tema(Brightness b) => ThemeData(
      colorScheme: ColorScheme.fromSeed(seedColor: ungu, brightness: b).copyWith(
        primary: b == Brightness.light ? ungu : null,
        surface: b == Brightness.light ? Colors.white : null,
      ),
      scaffoldBackgroundColor: b == Brightness.light ? const Color(0xFFF8F6FF) : null,
    );

class NusaKuisApp extends StatelessWidget {
  const NusaKuisApp({super.key});

  @override
  Widget build(BuildContext context) => ListenableBuilder(
        listenable: appState,
        builder: (context, child) => MaterialApp(
          title: 'NusaKuis',
          debugShowCheckedModeBanner: false,
          theme: _tema(Brightness.light),
          darkTheme: _tema(Brightness.dark),
          themeMode: appState.gelap ? ThemeMode.dark : ThemeMode.light,
          home: const Beranda(),
        ),
      );
}

class Beranda extends StatefulWidget {
  const Beranda({super.key});
  @override
  State<Beranda> createState() => _BerandaState();
}

class _BerandaState extends State<Beranda> {
  int tab = 0;

  @override
  Widget build(BuildContext context) => Scaffold(
        body: SafeArea(
          child: IndexedStack(index: tab, children: const [
            KategoriScreen(),
            PeringkatScreen(),
            ProfilScreen(),
          ]),
        ),
        bottomNavigationBar: NavigationBar(
          selectedIndex: tab,
          onDestinationSelected: (i) => setState(() => tab = i),
          destinations: const [
            NavigationDestination(icon: Icon(Icons.home_outlined), label: 'Beranda'),
            NavigationDestination(icon: Icon(Icons.leaderboard_outlined), label: 'Peringkat'),
            NavigationDestination(icon: Icon(Icons.person_outline), label: 'Profil'),
          ],
        ),
      );
}
