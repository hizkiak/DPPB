import 'package:flutter/material.dart';

void main() {
  runApp(const MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Kasus3SmartPju(),
  ));
}

class Kasus3SmartPju extends StatefulWidget {
  const Kasus3SmartPju({super.key});

  @override
  State<Kasus3SmartPju> createState() => _Kasus3SmartPjuState();
}

class _Kasus3SmartPjuState extends State<Kasus3SmartPju> {
  // TODO 1: Inisialisasi variabel state boolean untuk saklar (default: mati/false)
  bool _isLampuNyala = false;

  void _toggleSaklar() {
    // TODO 2: Balikkan nilai boolean _isLampuNyala di dalam blok setState
    setState(() {
      _isLampuNyala = !_isLampuNyala;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Kasus 3: Saklar Smart PJU'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // TODO 3: Tampilkan Icon lampu menyala (Icons.lightbulb) atau mati (Icons.lightbulb_outline)
            Icon(
              _isLampuNyala ? Icons.lightbulb : Icons.lightbulb_outline,
              size: 100,
              color: _isLampuNyala ? Colors.amber : Colors.grey,
            ),
            const SizedBox(height: 20),
            Text(
              // TODO 4: Conditional text berdasarkan nilai _isLampuNyala
              _isLampuNyala ? 'Lampu Jalan: Menyala' : 'Lampu Jalan: Padam',
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: _toggleSaklar,
              style: ElevatedButton.styleFrom(
                // TODO 5: Warna merah saat menyala (untuk mematikan), hijau saat mati
                backgroundColor: _isLampuNyala ? Colors.redAccent : Colors.green,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              ),
              // TODO 6: Teks tombol berubah antara "Matikan Lampu" dan "Nyalakan Lampu"
              child: Text(_isLampuNyala ? 'Matikan Lampu' : 'Nyalakan Lampu'),
            ),
          ],
        ),
      ),
    );
  }
}

// TODO 7: Kesimpulan penerapan ternary operator pada antarmuka Flutter:
// Kesimpulan: Ternary operator digunakan untuk mengatur perubahan elemen antarmuka (UI) secara dinamis—seperti ikon, teks status, warna latar tombol, dan teks label tombol—berdasarkan nilai kondisi boolean (_isLampuNyala) secara ringkas dalam satu baris.