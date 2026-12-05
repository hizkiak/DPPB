import 'package:flutter/material.dart';

import '../models/item_penjualan.dart';

class TabKatalog extends StatelessWidget {
  final List<ItemPenjualan> daftarItem;
  final Function(ItemPenjualan) onPilihItem;

  TabKatalog({required this.daftarItem, required this.onPilihItem});

  Widget buildProductCard(ItemPenjualan item) {
    return Card(
      clipBehavior: Clip.antiAlias,
      elevation: 2,
      child: InkWell(
        onTap: () {
          // TODO 5: Panggil fungsi callback onPilihItem dengan membawa parameter item
          onPilihItem(item);
        },
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Container(
                padding: EdgeInsets.all(8),
                color: Colors.indigo.shade50,
                width: double.infinity,

                // TODO 6: Tampilkan gambar produk dari properti item.foto
                child: Image.asset(item.foto, fit: BoxFit.contain),
              ),
            ),
            // TODO 7: Tampilkan teks nama produk dari properti item.nama
            Padding(
              padding: EdgeInsets.all(8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.nama,
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
    return SizedBox();
  }

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: EdgeInsets.all(12),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 0.72,
      ),
      itemCount: daftarItem.length,
      itemBuilder: (context, index) {
        return buildProductCard(daftarItem[index]);
      },
    );
  }
}

// KESIMPULAN KODE TAB KATALOG:
// 1. TabKatalog adalah StatelessWidget yang menerima daftar item penjualan (daftarItem) 
//    dan fungsi callback (onPilihItem) melalui constructor.
// 2. Metode build menggunakan GridView.builder untuk menampilkan daftar produk secara grid 
//    dengan konfigurasi 2 kolom (crossAxisCount: 2) dan rasio aspek 0.72.
// 3. Metode buildProductCard berfungsi untuk merender komponen kartu (Card) tiap produk 
//    yang dilengkapi dengan efek sentuh (InkWell) untuk menangkap aksi klik (onTap).
// 4. Di dalam kartu produk, terdapat wadah (Container) untuk menampilkan gambar produk dari 
//    properti item.foto secara proporsional menggunakan Image.asset.
// 5. Informasi detail seperti nama produk (item.nama) ditampilkan di dalam blok Padding 
//    di bawah gambar dengan gaya teks tebal (fontWeight: FontWeight.bold).