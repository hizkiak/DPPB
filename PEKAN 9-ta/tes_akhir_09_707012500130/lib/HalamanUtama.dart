import 'package:flutter/material.dart';

import 'tabs/tab_beranda.dart';
import 'tabs/tab_riwayat.dart';
import 'tabs/tab_profile.dart';

class HalamanUtama extends StatefulWidget {
  const HalamanUtama({super.key});

  @override
  State<HalamanUtama> createState() => _HalamanUtamaState();
}

class _HalamanUtamaState extends State<HalamanUtama> {
  int _selectedIndex = 0;

  // Data riwayat disimpan di sini agar bisa dibaca tab Riwayat
  final List<String> _riwayat = [];

  void _tambahRiwayat(String data) {
    setState(() {
      _riwayat.insert(0, data);
    });
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> pages = [
      TabBeranda(onPengajuanSelesai: _tambahRiwayat),
      TabRiwayat(riwayat: _riwayat),
      const TabProfil(),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Layanan Kelurahan'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Beranda'),
          BottomNavigationBarItem(icon: Icon(Icons.history), label: 'Riwayat'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profil'),
        ],
      ),
    );
  }
}
