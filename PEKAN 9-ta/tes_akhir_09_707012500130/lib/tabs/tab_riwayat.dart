import 'package:flutter/material.dart';

class TabRiwayat extends StatelessWidget {
  final List<String> riwayat;

  const TabRiwayat({super.key, required this.riwayat});

  @override
  Widget build(BuildContext context) {
    if (riwayat.isEmpty) {
      return const Center(
        child: Text('Belum ada pengajuan', style: TextStyle(fontSize: 16)),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: riwayat.length,
      itemBuilder: (context, index) {
        return Card(
          child: ListTile(
            leading: CircleAvatar(child: Text('${riwayat.length - index}')),
            title: Text(riwayat[index]),
            subtitle: const Text('Status: Menunggu verifikasi'),
            trailing: const Icon(Icons.hourglass_top, color: Colors.orange),
          ),
        );
      },
    );
  }
}
