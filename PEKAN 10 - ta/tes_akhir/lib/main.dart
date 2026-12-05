// File: lib/main.dart

import 'package:flutter/material.dart';

import 'screens/halaman_aduan.dart';

void main() => runApp(const AplikasiAduanPJU());

class AplikasiAduanPJU extends StatelessWidget {
  const AplikasiAduanPJU({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Aduan PJU Kota Bandung',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.indigo),
      home: const HalamanAduan(),
    );
  }
}
