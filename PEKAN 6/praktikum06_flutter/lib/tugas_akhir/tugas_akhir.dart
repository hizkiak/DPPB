import 'package:flutter/material.dart';

// Fungsi opsional untuk menjalankan halaman ini secara mandiri jika diperlukan
void main() {
  runApp(
    const MaterialApp(debugShowCheckedModeBanner: false, home: Pekan6TaPage()),
  );
}

// 1. Bagian Header (Stateless Component)
class HeaderWidget extends StatelessWidget {
  const HeaderWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: Colors.indigo,
        borderRadius: BorderRadius.circular(12.0),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Taman Wisata Hutan Raya',
            style: TextStyle(
              color: Colors.white,
              fontSize: 20.0,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 8.0),
          Text(
            'Buka: 07.00 - 17.00 WIB',
            style: TextStyle(color: Colors.white70, fontSize: 14.0),
          ),
        ],
      ),
    );
  }
}

// 2. Bagian Utama Tiket & Kuota (Stateful Component)
class Pekan6TaPage extends StatefulWidget {
  const Pekan6TaPage({super.key});

  @override
  State<Pekan6TaPage> createState() => _Pekan6TaPageState();
}

class _Pekan6TaPageState extends State<Pekan6TaPage> {
  // Data State
  int kuotaTersedia = 10;
  int pengunjungMasuk = 0;
  bool isGerbangTerkunci = false;

  // Fungsi Tombol Tap Masuk / Beli Tiket
  void _tapMasuk() {
    setState(() {
      if (kuotaTersedia > 0 && !isGerbangTerkunci) {
        kuotaTersedia--;
        pengunjungMasuk++;
        // Jika kuota mencapai 0, gerbang otomatis terkunci
        if (kuotaTersedia == 0) {
          isGerbangTerkunci = true;
        }
      }
    });
  }

  // Fungsi Tombol Kunci / Buka Gerbang Darurat
  void _toggleGerbang() {
    setState(() {
      isGerbangTerkunci = !isGerbangTerkunci;
    });
  }

  // Fungsi Tombol Reset Kuota Harian
  void _resetHarian() {
    setState(() {
      kuotaTersedia = 10;
      pengunjungMasuk = 0;
      isGerbangTerkunci = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Sistem Palang Pintu Otomatis'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Memanggil Header Stateless Component
            const HeaderWidget(),
            const SizedBox(height: 24.0),

            // Bagian Tiket & Kuota (Stateful)
            Card(
              elevation: 4.0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12.0),
              ),
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  children: [
                    // Indikator Visual Dinamis (Badge Status Gerbang)
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16.0,
                        vertical: 8.0,
                      ),
                      decoration: BoxDecoration(
                        color: isGerbangTerkunci
                            ? Colors.red.shade100
                            : Colors.green.shade100,
                        borderRadius: BorderRadius.circular(20.0),
                        border: Border.all(
                          color: isGerbangTerkunci ? Colors.red : Colors.green,
                        ),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            isGerbangTerkunci ? Icons.lock : Icons.lock_open,
                            color: isGerbangTerkunci
                                ? Colors.red
                                : Colors.green,
                          ),
                          const SizedBox(width: 8.0),
                          Text(
                            isGerbangTerkunci
                                ? 'GERBANG TERKUNCI'
                                : 'GERBANG DIBUKA',
                            style: TextStyle(
                              color: isGerbangTerkunci
                                  ? Colors.red.shade800
                                  : Colors.green.shade800,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24.0),

                    // Informasi Sisa Kuota & Pengunjung Masuk
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        Column(
                          children: [
                            const Text(
                              'Sisa Kuota',
                              style: TextStyle(color: Colors.grey),
                            ),
                            const SizedBox(height: 4.0),
                            Text(
                              '$kuotaTersedia',
                              style: const TextStyle(
                                fontSize: 32.0,
                                fontWeight: FontWeight.bold,
                                color: Colors.indigo,
                              ),
                            ),
                          ],
                        ),
                        Container(
                          height: 50.0,
                          width: 1.0,
                          color: Colors.grey.shade300,
                        ),
                        Column(
                          children: [
                            const Text(
                              'Pengunjung Masuk',
                              style: TextStyle(color: Colors.grey),
                            ),
                            const SizedBox(height: 4.0),
                            Text(
                              '$pengunjungMasuk',
                              style: const TextStyle(
                                fontSize: 32.0,
                                fontWeight: FontWeight.bold,
                                color: Colors.indigo,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: 32.0),

                    // Tombol Tap Masuk / Beli Tiket
                    ElevatedButton.icon(
                      onPressed: (isGerbangTerkunci || kuotaTersedia <= 0)
                          ? null
                          : _tapMasuk,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.indigo,
                        foregroundColor: Colors.white,
                        minimumSize: const Size.fromHeight(50),
                      ),
                      icon: const Icon(Icons.confirmation_number),
                      label: const Text(
                        'Tap Masuk / Beli Tiket',
                        style: TextStyle(fontSize: 16.0),
                      ),
                    ),
                    const SizedBox(height: 12.0),

                    // Tombol Kunci / Buka Gerbang Darurat
                    OutlinedButton.icon(
                      onPressed: _toggleGerbang,
                      style: OutlinedButton.styleFrom(
                        minimumSize: const Size.fromHeight(50),
                        side: BorderSide(
                          color: isGerbangTerkunci ? Colors.green : Colors.red,
                        ),
                      ),
                      icon: Icon(
                        isGerbangTerkunci ? Icons.lock_open : Icons.lock,
                        color: isGerbangTerkunci ? Colors.green : Colors.red,
                      ),
                      label: Text(
                        isGerbangTerkunci
                            ? 'Buka Gerbang Darurat'
                            : 'Kunci / Buka Gerbang Darurat',
                        style: TextStyle(
                          color: isGerbangTerkunci ? Colors.green : Colors.red,
                        ),
                      ),
                    ),
                    const SizedBox(height: 12.0),

                    // Tombol Reset Harian
                    TextButton.icon(
                      onPressed: _resetHarian,
                      style: TextButton.styleFrom(
                        foregroundColor: Colors.grey.shade700,
                        minimumSize: const Size.fromHeight(50),
                      ),
                      icon: const Icon(Icons.refresh),
                      label: const Text('Reset Kuota Harian'),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
