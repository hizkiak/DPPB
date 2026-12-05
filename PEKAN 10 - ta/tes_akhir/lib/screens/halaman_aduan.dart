// File: lib/screens/halaman_aduan.dart

import 'package:flutter/material.dart';

import '../models/tiket_aduan.dart';
import '../widgets/form_aduan.dart';
import '../widgets/daftar_aduan.dart';

class HalamanAduan extends StatefulWidget {
  const HalamanAduan({super.key});

  @override
  State<HalamanAduan> createState() => _HalamanAduanState();
}

class _HalamanAduanState extends State<HalamanAduan> {
  final List<TiketAduan> _daftarTiket = [];
  int _counter = 0;

  // AlertDialog verifikasi (blocking feedback)
  Future<bool?> _tampilkanDialogVerifikasi(
    String alamat,
    String kecamatan,
    DateTime tanggal,
  ) {
    return showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return AlertDialog(
          icon: const Icon(
            Icons.lightbulb_outline,
            size: 48,
            color: Colors.amber,
          ),
          title: const Text('Verifikasi Pengiriman Aduan'),
          content: Text(
            'Alamat: $alamat\n'
            'Kecamatan: $kecamatan\n'
            'Tanggal padam: ${formatTanggal(tanggal)}\n\n'
            'Apakah data sudah benar?',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: const Text('Periksa Kembali'),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(context, true),
              child: const Text('Ya, Kirim Aduan'),
            ),
          ],
        );
      },
    );
  }

  // SnackBar peringatan
  void _tampilkanPeringatan(String pesan) {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(pesan),
        behavior: SnackBarBehavior.floating,
        backgroundColor: Colors.red.shade700,
      ),
    );
  }

  // SnackBar sukses + aksi BATALKAN
  void _tampilkanSnackBarSukses(TiketAduan tiket) {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Tiket ${tiket.nomor} berhasil terbit!'),
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 5),
        persist: false,
        action: SnackBarAction(
          label: 'BATALKAN',
          textColor: Colors.amberAccent,
          onPressed: () => _batalkanTiket(tiket, tampilkanInfo: false),
        ),
      ),
    );
  }

  Future<bool> _kirimAduan(
    String alamat,
    String kecamatan,
    DateTime tanggal,
  ) async {
    final setuju = await _tampilkanDialogVerifikasi(alamat, kecamatan, tanggal);
    if (!mounted) return false;

    if (setuju == true) {
      _counter++;
      final tiket = TiketAduan(
        nomor: 'PJU-BDG-${_counter.toString().padLeft(3, '0')}',
        alamat: alamat,
        kecamatan: kecamatan,
        tanggal: tanggal,
      );
      setState(() => _daftarTiket.insert(0, tiket));
      _tampilkanSnackBarSukses(tiket);
      return true;
    }
    return false;
  }

  void _batalkanTiket(TiketAduan tiket, {bool tampilkanInfo = true}) {
    setState(() => _daftarTiket.removeWhere((t) => t.nomor == tiket.nomor));

    if (tampilkanInfo) {
      ScaffoldMessenger.of(context).hideCurrentSnackBar();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Tiket ${tiket.nomor} dibatalkan.'),
          behavior: SnackBarBehavior.floating,
          duration: const Duration(seconds: 3),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Aduan PJU Kota Bandung'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            FormAduan(onKirim: _kirimAduan, onPeringatan: _tampilkanPeringatan),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 4),
              child: Text(
                'Daftar Laporan Aduan',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
            DaftarAduan(daftar: _daftarTiket, onBatal: _batalkanTiket),
          ],
        ),
      ),
    );
  }
}
