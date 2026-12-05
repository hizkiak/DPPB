import 'package:flutter/material.dart';
import 'halaman_login.dart';

void main() {
  runApp(AplikasiPenjualan());
}

class AplikasiPenjualan extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Penjualan UMKM Bandung',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'Roboto',
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.indigo,
        ),
      ),
      home: HalamanLogin(),
    );
  }
}

// KESIMPULAN KODE UTAMA APLIKASI (MAIN):
// 1. Fungsi main() bertugas sebagai titik awal (entry point) eksekusi program Flutter dengan memanggil runApp untuk menjalankan widget root AplikasiPenjualan.
// 2. AplikasiPenjualan adalah sebuah StatelessWidget yang mendeklarasikan struktur global aplikasi menggunakan widget MaterialApp.
// 3. Konfigurasi MaterialApp menetapkan judul aplikasi 'Penjualan UMKM Bandung', menyembunyikan banner debug (debugShowCheckedModeBanner: false), serta menerapkan Material 3 dengan skema warna berbasis warna utama indigo.
// 4. Properti home diatur ke HalamanLogin(), yang bertindak sebagai halaman utama atau gerbang awal penampil antarmuka saat aplikasi pertama kali dijalankan.