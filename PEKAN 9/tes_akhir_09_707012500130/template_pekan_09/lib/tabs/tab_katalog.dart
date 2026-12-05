import 'package:flutter/material.dart';
import '../models/item_penjualan.dart';

class TabKatalog extends StatelessWidget {
  final List<ItemPenjualan> daftarItem;
  final Function(ItemPenjualan) onPilihItem;

  TabKatalog({
    required this.daftarItem,
    required this.onPilihItem,
  });

  Widget buildProductCard(ItemPenjualan item) {
    // TODO 5: Panggil fungsi callback onPilihItem dengan membawa parameter item
    // TODO 6: Tampilkan gambar produk dari properti item.foto
    // TODO 7: Tampilkan teks nama produk dari properti item.nama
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
