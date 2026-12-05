import 'package:flutter/material.dart';

import '../data/daftar_tarif.dart';

class TarifPage extends StatelessWidget {
  const TarifPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 4),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Daftar Tarif',
                style: Theme.of(context)
                    .textTheme
                    .headlineSmall
                    ?.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 5),
              Text(
                'Harga sampah terpilah per kilogram',
                style: TextStyle(color: Colors.grey.shade600),
              ),
            ],
          ),
        ),
        Expanded(
          child: ListView.separated(
            padding: const EdgeInsets.fromLTRB(20, 14, 20, 20),
            itemCount: daftarTarif.length,
            separatorBuilder: (_, __) => const Divider(height: 1, indent: 72),
            itemBuilder: (context, index) {
              final tarif = daftarTarif[index];
              final icon = switch (tarif['kategori']) {
                'Plastik' => Icons.water_drop_outlined,
                'Kertas' => Icons.description_outlined,
                'Logam' => Icons.hardware_outlined,
                _ => Icons.wine_bar_outlined,
              };

              return Container(
                color: Colors.white,
                child: ListTile(
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 6,
                  ),
                  leading: CircleAvatar(
                    backgroundColor: const Color.fromARGB(255, 230, 230, 255),
                    child: Icon(icon, color: const Color.fromARGB(255, 17, 17, 209)),
                  ),
                  title: Text(
                    tarif['jenis']!,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text(tarif['kategori']!),
                  trailing: Text(
                    tarif['harga']!,
                    style: TextStyle(
                      color: const Color.fromARGB(255, 17, 17, 209),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
