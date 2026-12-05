import 'package:flutter/material.dart';

void main() => runApp(const SentraApp());

class SentraApp extends StatelessWidget {
  const SentraApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Sentra UMKM & Kreatif Bandung',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF6750A4)),
        scaffoldBackgroundColor: const Color(0xFFF7F4FB),
      ),
      home: const HomePage(),
    );
  }
}


class Klaster {
  final String nama;
  final String kawasan;
  final int jumlahUsaha;
  final IconData ikon;
  const Klaster(this.nama, this.kawasan, this.jumlahUsaha, this.ikon);
}

const List<Klaster> daftarKlaster = [
  Klaster('Kerajinan Sepatu & Kulit', 'Cibaduyut', 420, Icons.shopping_bag),
  Klaster('Industri Tekstil & Rajut', 'Binong Jati', 310, Icons.checkroom),
  Klaster('Sablon & Kaos Kreatif', 'Suci / Surapati', 280, Icons.palette),
  Klaster('Kuliner Olahan Rakyat', 'Pasirkoja', 190, Icons.restaurant),
];

final List<Map<String, dynamic>> daftarSentra = [
  {
    'nama': 'Sentra Sepatu Cibaduyut',
    'kawasan': 'Jl. Cibaduyut Raya No. 1-150, Bandung',
    'jumlahPerajin': 420,
    'statusBinaan': 'Binaan Mandiri',
    'jamBuka': '08:00 - 20:00 WIB',
  },
  {
    'nama': 'Sentra Rajut Kreatif Binong Jati',
    'kawasan': 'Jl. Binong Jati No. 24, Bandung',
    'jumlahPerajin': 310,
    'statusBinaan': 'Binaan Mandiri',
    'jamBuka': '08:30 - 17:00 WIB',
  },
  {
    'nama': 'Sentra Sablon & Kaos Suci',
    'kawasan': 'Jl. Surapati No. 80-120, Bandung',
    'jumlahPerajin': 280,
    'statusBinaan': 'Binaan Baru',
    'jamBuka': '09:00 - 19:00 WIB',
  },
  {
    'nama': 'Sentra Kuliner Pasirkoja',
    'kawasan': 'Jl. Pasirkoja No. 15, Bandung',
    'jumlahPerajin': 190,
    'statusBinaan': 'Binaan Baru',
    'jamBuka': '06:00 - 21:00 WIB',
  },
  {
    'nama': 'Sentra Boneka Sukajadi',
    'kawasan': 'Jl. Sukajadi No. 200, Bandung',
    'jumlahPerajin': 95,
    'statusBinaan': 'Binaan Mandiri',
    'jamBuka': '09:00 - 17:00 WIB',
  },
];

IconData ikonSentra(String nama) {
  if (nama.contains('Sepatu')) return Icons.shopping_bag;
  if (nama.contains('Rajut')) return Icons.checkroom;
  if (nama.contains('Sablon')) return Icons.palette;
  if (nama.contains('Kuliner')) return Icons.restaurant;
  return Icons.storefront;
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Sentra UMKM & Kreatif Bandung'),
        backgroundColor: scheme.primaryContainer.withOpacity(0.6),
      ),
      body: ListView(
        padding: const EdgeInsets.only(bottom: 16),
        children: [
          const BannerKomitmen(),
          const SectionTitle('Klaster Unggulan Sentra Industri'),
          const KlasterGrid(),
          const SectionTitle('Direktori Unit Sentra Binaan'),
          const DirektoriList(),
        ],
      ),
    );
  }
}

class SectionTitle extends StatelessWidget {
  final String text;
  const SectionTitle(this.text, {super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
      child: Text(
        text,
        style: Theme.of(context)
            .textTheme
            .titleMedium
            ?.copyWith(fontWeight: FontWeight.bold),
      ),
    );
  }
}

class BannerKomitmen extends StatelessWidget {
  const BannerKomitmen({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: Colors.white,
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Komitmen Pemberdayaan Sentra Industri Rakyat',
            style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 6),
          Text(
            'Mendukung sentra industri unggulan & 1.285 perajin aktif binaan Kota Bandung.',
            style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
          ),
        ],
      ),
    );
  }
}

class KlasterGrid extends StatelessWidget {
  const KlasterGrid({super.key});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: 16),
      itemCount: daftarKlaster.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 2.2,
      ),
      itemBuilder: (context, i) {
        final k = daftarKlaster[i];
        final scheme = Theme.of(context).colorScheme;
        return Card(
          elevation: 1,
          color: Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 18,
                  backgroundColor: scheme.primaryContainer,
                  child: Icon(k.ikon, size: 18, color: scheme.primary),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        k.nama,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                            fontSize: 11, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        '${k.jumlahUsaha} Unit Usaha',
                        style:
                            TextStyle(fontSize: 10, color: Colors.grey.shade600),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class DirektoriList extends StatelessWidget {
  const DirektoriList({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: 16),
      itemCount: daftarSentra.length,
      itemBuilder: (context, i) {
        final s = daftarSentra[i];
        final mandiri = s['statusBinaan'] == 'Binaan Mandiri';
        final scheme = Theme.of(context).colorScheme;

        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          elevation: 1,
          color: Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          child: ListTile(
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            leading: CircleAvatar(
              backgroundColor: scheme.primaryContainer,
              child: Icon(ikonSentra(s['nama']), color: scheme.primary),
            ),
            title: Text(
              s['nama'],
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
            ),
            subtitle: Padding(
              padding: const EdgeInsets.only(top: 4),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${s['kawasan']} • ${s['jumlahPerajin']} UKM',
                    style: const TextStyle(fontSize: 12),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    'Buka: ${s['jamBuka']}',
                    style: TextStyle(fontSize: 11, color: Colors.grey.shade600),
                  ),
                ],
              ),
            ),
            trailing: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: mandiri ? Colors.green.shade50 : Colors.blue.shade50,
                border: Border.all(
                    color: mandiri ? Colors.green : Colors.blue, width: 1),
                borderRadius: BorderRadius.circular(6),
              ),
              child: Text(
                s['statusBinaan'],
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w600,
                  color: mandiri ? Colors.green.shade800 : Colors.blue.shade800,
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}