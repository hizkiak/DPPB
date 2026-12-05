import 'package:flutter/material.dart';

import 'halaman_dashboard.dart';

class HalamanLogin extends StatefulWidget {
  @override
  State<HalamanLogin> createState() {
    return _HalamanLoginState();
  }
}

class _HalamanLoginState extends State<HalamanLogin> {
  final TextEditingController namaController = TextEditingController(
    text: 'Budi',
  );

  void prosesLogin() {
    // TODO 1: Ambil teks nama kasir dari controller dan hilangkan spasi
    String nama = namaController.text.trim();
    // TODO 2: Cek kondisi jika nama kosong berikan nilai default 'Kasir Bandung'
    if (nama.isEmpty) {
      nama = 'Kasir Bandung';
    }
    // TODO 3: Tentukan method navigasi pengganti rute pada Navigator
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) {
          // TODO 4: Kirimkan argumen variabel nama ke parameter namaPengguna
          return HalamanDashboard(namaPengguna: nama);
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Login Kasir Toko'), centerTitle: true),
      body: Center(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Icon(Icons.storefront, size: 80, color: Colors.indigo),
              SizedBox(height: 16),
              Text(
                'Selamat Datang',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 6),
              Text(
                'Sentra UMKM Kota Bandung',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.grey.shade600, fontSize: 14),
              ),
              SizedBox(height: 32),
              TextField(
                controller: namaController,
                decoration: InputDecoration(
                  labelText: 'Nama Kasir / Pengguna',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.person),
                ),
              ),
              SizedBox(height: 20),
              ElevatedButton.icon(
                onPressed: prosesLogin,
                icon: Icon(Icons.login),
                label: Text('Masuk ke Dashboard'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.indigo,
                  foregroundColor: Colors.white,
                  padding: EdgeInsets.symmetric(vertical: 14),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// KESIMPULAN KODE HALAMAN LOGIN:
// 1. HalamanLogin adalah StatefulWidget yang mengelola antarmuka dan state form login untuk aplikasi kasir toko.
// 2. _HalamanLoginState mendefinisikan TextEditingController bernama namaController dengan nilai awal default 'Budi'.
// 3. Metode prosesLogin bertugas mengambil teks dari controller, membersihkan spasi menggunakan trim(), dan memberikan nilai fallback 'Kasir Bandung' jika input dikosongkan.
// 4. Proses navigasi menggunakan Navigator.pushReplacement untuk mengarahkan pengguna ke HalamanDashboard sambil mengirimkan argumen namaPengguna, sekaligus menghapus rute login dari tumpukan (stack) navigasi.
// 5. Metode build menyusun tata letak halaman login yang responsif menggunakan Scaffold, Center, dan SingleChildScrollView, mencakup ikon toko, judul aplikasi, TextField input nama kasir, serta ElevatedButton untuk memproses masuk ke dashboard.