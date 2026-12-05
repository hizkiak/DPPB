import 'package:flutter/material.dart';

class TabRiwayat extends StatelessWidget {
  final List<String> riwayatTransaksi;

  TabRiwayat({required this.riwayatTransaksi});

  Widget buildRiwayatItem(String dataTransaksi, int noUrut) {
    // TODO 21: Tampilkan ikon centang check pada CircleAvatar
    // TODO 22: Tampilkan string dataTransaksi pada title ListTile
    // TODO 23: Tampilkan nomor urut noUrut pada subtitle ListTile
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
