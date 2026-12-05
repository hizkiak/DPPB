import 'package:flutter/material.dart';

import 'data/daftar_tarif.dart';
import 'pages/beranda_page.dart';
import 'pages/setoran_page.dart';
import 'pages/tarif_page.dart';
import 'home_page.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key, required this.namaPetugas});

  final String namaPetugas;

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int _selectedIndex = 0;
  bool _loketBuka = true;

  @override
  Widget build(BuildContext context) {
    final pages = <Widget>[
      BerandaPage(
        namaPetugas: widget.namaPetugas,
        loketBuka: _loketBuka,
        onStatusChanged: (value) => setState(() => _loketBuka = value),
        jumlahKategori: daftarTarif.length,
      ),
      const TarifPage(),
      const SetoranPage(),
    ];

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          'Bandung Ecobank',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: false,
        backgroundColor: const Color.fromARGB(255, 76, 79, 175),
        foregroundColor: Colors.white,
        scrolledUnderElevation: 0,
      ),
      body: SafeArea(child: pages[_selectedIndex]),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (index) =>
            setState(() => _selectedIndex = index),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Beranda',
          ),
          NavigationDestination(
            icon: Icon(Icons.sell_outlined),
            selectedIcon: Icon(Icons.sell),
            label: 'Tarif',
          ),
          NavigationDestination(
            icon: Icon(Icons.recycling_outlined),
            selectedIcon: Icon(Icons.recycling),
            label: 'Setoran',
          ),
        ],
      ),
    );
  }
}
