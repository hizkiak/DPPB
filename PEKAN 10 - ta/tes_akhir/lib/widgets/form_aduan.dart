// File: lib/widgets/form_aduan.dart

import 'package:flutter/material.dart';

import '../models/tiket_aduan.dart';

class FormAduan extends StatefulWidget {
  /// Dipanggil saat data valid. Mengembalikan true jika aduan jadi diterbitkan.
  final Future<bool> Function(String alamat, String kecamatan, DateTime tanggal)
  onKirim;
  final void Function(String pesan) onPeringatan;

  const FormAduan({
    super.key,
    required this.onKirim,
    required this.onPeringatan,
  });

  @override
  State<FormAduan> createState() => _FormAduanState();
}

class _FormAduanState extends State<FormAduan> {
  final _alamatController = TextEditingController();
  String? _kecamatan;
  DateTime? _tanggal;

  @override
  void dispose() {
    _alamatController.dispose();
    super.dispose();
  }

  // ModalBottomSheet: pilih kecamatan
  Future<void> _pilihKecamatan() async {
    const daftar = [
      'Coblong',
      'Sukasari',
      'Lengkong',
      'Sumur Bandung',
      'Buahbatu',
    ];

    final hasil = await showModalBottomSheet<String>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Pilih Kecamatan',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              for (final k in daftar)
                ListTile(
                  leading: const Icon(
                    Icons.location_on_outlined,
                    color: Colors.indigo,
                  ),
                  title: Text(k),
                  onTap: () => Navigator.pop(context, k),
                ),
            ],
          ),
        );
      },
    );

    if (hasil != null) setState(() => _kecamatan = hasil);
  }

  // DatePicker: tanggal lampu padam
  Future<void> _pilihTanggal() async {
    final sekarang = DateTime.now();
    final hariIni = DateTime(sekarang.year, sekarang.month, sekarang.day);

    final hasil = await showDatePicker(
      context: context,
      initialDate: hariIni,
      firstDate: hariIni.subtract(const Duration(days: 90)),
      lastDate: hariIni,
      helpText: 'PILIH TANGGAL LAMPU PADAM',
      confirmText: 'PILIH',
      cancelText: 'BATAL',
    );

    if (hasil != null) setState(() => _tanggal = hasil);
  }

  Future<void> _kirim() async {
    final alamat = _alamatController.text.trim();
    if (alamat.isEmpty) return widget.onPeringatan('Alamat wajib diisi.');
    if (_kecamatan == null)
      return widget.onPeringatan('Pilih kecamatan terlebih dahulu.');
    if (_tanggal == null)
      return widget.onPeringatan('Pilih tanggal kejadian terlebih dahulu.');

    final berhasil = await widget.onKirim(alamat, _kecamatan!, _tanggal!);

    if (berhasil && mounted) {
      setState(() {
        _alamatController.clear();
        _kecamatan = null;
        _tanggal = null;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Formulir Aduan Lampu Padam',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _alamatController,
              decoration: const InputDecoration(
                labelText: 'Alamat / titik lampu padam',
                prefixIcon: Icon(Icons.home_outlined),
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            OutlinedButton.icon(
              onPressed: _pilihKecamatan,
              icon: const Icon(Icons.map_outlined),
              label: Text(_kecamatan ?? 'Pilih Kecamatan'),
            ),
            const SizedBox(height: 8),
            OutlinedButton.icon(
              onPressed: _pilihTanggal,
              icon: const Icon(Icons.calendar_month_outlined),
              label: Text(
                _tanggal == null
                    ? 'Pilih Tanggal Kejadian'
                    : formatTanggal(_tanggal!),
              ),
            ),
            const SizedBox(height: 16),
            FilledButton.icon(
              onPressed: _kirim,
              icon: const Icon(Icons.send),
              label: const Text('Kirim Aduan'),
            ),
          ],
        ),
      ),
    );
  }
}

