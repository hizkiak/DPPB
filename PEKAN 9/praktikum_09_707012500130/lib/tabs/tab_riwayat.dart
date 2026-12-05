import 'package:flutter/material.dart';

class TabRiwayat extends StatelessWidget {
  final List<String> riwayatTransaksi;

  TabRiwayat({required this.riwayatTransaksi});

  Widget buildRiwayatItem(String dataTransaksi, int noUrut) {
    return Card(
      margin: EdgeInsets.symmetric(vertical: 4, horizontal: 8),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: Colors.green.shade100,
          foregroundColor: Colors.green.shade800,
          // TODO 21: Tampilkan ikon centang check pada CircleAvatar
          child: Icon(Icons.check),
        ),
        // TODO 22: Tampilkan string dataTransaksi pada title ListTile
        title: Text(dataTransaksi),
        // TODO 23: Tampilkan nomor urut noUrut pada subtitle ListTile
        subtitle: Text('Transaksi $noUrut'),
      ),
    );

    return SizedBox();
  }

  @override
  Widget build(BuildContext context) {
    if (riwayatTransaksi.isEmpty) {
      return Center(
        child: Padding(
          padding: EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.receipt_long_outlined,
                size: 72,
                color: Colors.grey.shade400,
              ),
              SizedBox(height: 16),
              Text(
                'Belum Ada Riwayat Transaksi',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.grey.shade700,
                ),
              ),
              SizedBox(height: 8),
              Text(
                'Pilih produk dari tab Katalog untuk mencatat penjualan.',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.grey.shade600),
              ),
            ],
          ),
        ),
      );
    }

    return ListView.builder(
      padding: EdgeInsets.all(12),
      itemCount: riwayatTransaksi.length,
      itemBuilder: (context, index) {
        // TODO 24: Kirim nomor urut transaksi ke buildRiwayatItem
        return buildRiwayatItem(
          riwayatTransaksi[index],
          riwayatTransaksi.length - index,
        );
      },
    );
  }
}

// KESIMPULAN KODE TAB RIWAYAT:
// 1. TabRiwayat adalah StatelessWidget yang menerima parameter daftar riwayat transaksi (riwayatTransaksi) melalui constructor.
// 2. Metode build memeriksa apakah data riwayat transaksi kosong; jika ya, maka akan menampilkan tampilan kosong (empty state) berupa ikon tanda terima, teks informasi, dan petunjuk untuk memilih produk dari tab Katalog.
// 3. Jika riwayat transaksi tersedia, komponen akan merender daftar menggunakan ListView.builder secara dinamis berdasarkan jumlah item dalam riwayatTransaksi.
// 4. Di dalam itemBuilder, ListView.builder memanggil fungsi buildRiwayatItem dengan melewatkan data teks transaksi dan nomor urut transaksi (dihitung secara mundur: riwayatTransaksi.length - index).
// 5. Fungsi buildRiwayatItem bertugas merender kartu (Card) berisi ListTile yang dilengkapi dengan ikon centang hijau (Icons.check) pada CircleAvatar, detail teks transaksi pada title, serta nomor urut transaksi pada subtitle.