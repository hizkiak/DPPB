import 'package:flutter/material.dart';

void main() {
  runApp(
    const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Kasus1CitizenCard(
        namaWarga: 'Asep Ridwan',
        nik: '12345678901234567',
        wilayah: 'Coblong, Kota Bandung',
      ),
    ),
  );
}

// TODO 1: Menjelma jadi BebanStateless
class Kasus1CitizenCard extends StatelessWidget {
  final String namaWarga;
  final String nik;
  final String wilayah;

  // TODO 2: Pasrah nerima nasib dan super.key
  const Kasus1CitizenCard({
    super.key,
    required this.namaWarga,
    required this.nik,
    required this.wilayah,
  });

  // TODO 3: Timpa takdir dan rakit tampilan
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Kasus 1: Kartu Warga Cerdas'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Card(
          elevation: 4,
          margin: const EdgeInsets.all(16.0),
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'KARTU IDENTITAS WARGA BANDUNG',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16.0,
                    color: Colors.indigo,
                  ),
                ),
                const Divider(thickness: 1.5),
                const SizedBox(height: 10),
                // TODO 4: Bongkar rahasia negara
                Text('Nama Lengkap : $namaWarga'),
                Text('NIK          : $nik'),
                Text('Wilayah Dom. : $wilayah'),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// TODO 5: Kenapa pakai StatelessWidget?
// Kesimpulan: Karena kartu identitas ini hanya menampilkan data statis yang diterima melalui konstruktor dan tidak memerlukan perubahan state (keadaan) secara dinamis selama aplikasi berjalan.
