import 'package:flutter/material.dart';
import 'models/dokumen.dart';

class HalamanFormPengajuan extends StatefulWidget {
  // Constructor Injection: data dari layar asal
  final Dokumen dokumen;

  const HalamanFormPengajuan({super.key, required this.dokumen});

  @override
  State<HalamanFormPengajuan> createState() => _HalamanFormPengajuanState();
}

class _HalamanFormPengajuanState extends State<HalamanFormPengajuan> {
  final TextEditingController _namaController = TextEditingController();
  final TextEditingController _nikController = TextEditingController();
  String? _error;

  @override
  void dispose() {
    _namaController.dispose();
    _nikController.dispose();
    super.dispose();
  }

  void _ajukan() {
    final nama = _namaController.text.trim();
    final nik = _nikController.text.trim();

    if (nama.isEmpty || nik.length != 16) {
      setState(() {
        _error = 'Nama wajib diisi dan NIK harus 16 digit';
      });
      return;
    }

    // Kirim hasil balik ke layar asal
    Navigator.pop(context, '${widget.dokumen.nama} - $nama');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.dokumen.nama),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(widget.dokumen.ikon, size: 40, color: Colors.indigo),
                const SizedBox(width: 12),
                Expanded(child: Text(widget.dokumen.deskripsi)),
              ],
            ),
            const SizedBox(height: 24),
            TextField(
              controller: _namaController,
              decoration: const InputDecoration(
                labelText: 'Nama Pemohon',
                prefixIcon: Icon(Icons.person),
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _nikController,
              keyboardType: TextInputType.number,
              maxLength: 16,
              decoration: const InputDecoration(
                labelText: 'NIK (16 digit)',
                prefixIcon: Icon(Icons.badge),
                border: OutlineInputBorder(),
              ),
            ),
            if (_error != null)
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Text(_error!, style: const TextStyle(color: Colors.red)),
              ),
            const SizedBox(height: 8),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: _ajukan,
                child: const Text('Ajukan'),
              ),
            ),
            const SizedBox(height: 8),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Batal'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

