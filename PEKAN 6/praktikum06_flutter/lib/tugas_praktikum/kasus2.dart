import 'package:flutter/material.dart';

void main() {
  runApp(const MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Kasus2PassengerCounter(),
  ));
}

// TODO 1: Buat class turunan dari StatefulWidget
class Kasus2PassengerCounter extends StatefulWidget {
  const Kasus2PassengerCounter({super.key});

  // TODO 2: Override method createState  
  @override
  State<Kasus2PassengerCounter> createState() => _Kasus2PassengerCounterState();
}

// TODO 3: Buat class State yang terikat dengan Kasus2PassengerCounter
class _Kasus2PassengerCounterState extends State<Kasus2PassengerCounter> {
  int _jumlahPenumpang = 0;
  final int _kapasitasMaksimal = 15;

  void _tambahPenumpang() {
    // TODO 4: Gunakan setState untuk menambah _jumlahPenumpang jika belum mencapai kapasitas
    setState(() {
      if (_jumlahPenumpang < _kapasitasMaksimal) {
        _jumlahPenumpang++;
      }
    });
  }

  void _kurangPenumpang() {
    // TODO 5: Gunakan setState untuk mengurangi _jumlahPenumpang (minimal 0)
    setState(() {
      if (_jumlahPenumpang > 0) {
        _jumlahPenumpang--;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    bool isPenuh = _jumlahPenumpang >= _kapasitasMaksimal;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Kasus 2: Counter Okupansi Halte'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Okupansi Halte Smart BRT',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            Text(
              '$_jumlahPenumpang / $_kapasitasMaksimal',
              style: TextStyle(
                fontSize: 48,
                fontWeight: FontWeight.bold,
                color: isPenuh ? Colors.red : Colors.green,
              ),
            ),
            Text(
              isPenuh ? 'Status: HALTE PENUH' : 'Status: RUANG TERSEDIA',
              style: TextStyle(
                fontWeight: FontWeight.w600,
                color: isPenuh ? Colors.red : Colors.green,
              ),
            ),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton.icon(
                  // TODO 6: Hubungkan ke fungsi pengurangan
                  onPressed: _kurangPenumpang,
                  icon: const Icon(Icons.remove),
                  label: const Text('Keluar'),
                ),
                const SizedBox(width: 16),
                ElevatedButton.icon(
                  // TODO 7: Hubungkan ke fungsi penambahan
                  onPressed: _tambahPenumpang,
                  icon: const Icon(Icons.add),
                  label: const Text('Masuk'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// TODO 8: Kesimpulan mekanisme pembaruan tampilan angka di layar:
// Kesimpulan: Pembaruan tampilan angka terjadi saat method setState() dipanggil. Fungsi ini akan memberi tahu Flutter bahwa variabel state (_jumlahPenumpang) telah berubah, sehingga Flutter akan menjalankan ulang (rebuild) method build() untuk memperbarui tampilan UI di layar sesuai data terbaru.