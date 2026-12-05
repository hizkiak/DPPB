import 'package:flutter/material.dart';

import 'halaman_dashboard.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Layanan Kelurahan Bandung',
      theme: ThemeData(primarySwatch: Colors.blue, useMaterial3: true),
      home: const HalamanDashboard(),
    );
  }
}
