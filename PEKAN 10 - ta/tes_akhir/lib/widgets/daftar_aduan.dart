// File: lib/widgets/daftar_aduan.dart

import 'package:flutter/material.dart';

import '../models/tiket_aduan.dart';

class DaftarAduan extends StatelessWidget {
  final List<TiketAduan> daftar;
  final void Function(TiketAduan tiket) onBatal;

  const DaftarAduan({super.key, required this.daftar, required this.onBatal});

  @override
  Widget build(BuildContext context) {
    if (daftar.isEmpty) {
      return const Padding(
        padding: EdgeInsets.all(24),
        child: Center(child: Text('Belum ada aduan tersimpan.')),
      );
    }

    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: daftar.length,
      itemBuilder: (context, index) {
        final t = daftar[index];
        return Card(
          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
          child: ListTile(
            leading: const CircleAvatar(child: Icon(Icons.lightbulb_outline)),
            title: Text(
              t.nomor,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: Text(
              '${t.alamat}\nKec. ${t.kecamatan} • ${formatTanggal(t.tanggal)}',
            ),
            isThreeLine: true,
            trailing: IconButton(
              tooltip: 'Batalkan aduan',
              icon: const Icon(Icons.delete_outline, color: Colors.red),
              onPressed: () => onBatal(t),
            ),
          ),
        );
      },
    );
  }
}
