import 'package:flutter/material.dart';

import '../models/dokumen.dart';
import '../HalamanFormPengajuan.dart';

class TabBeranda extends StatelessWidget {
  final void Function(String) onPengajuanSelesai;

  const TabBeranda({super.key, required this.onPengajuanSelesai});

  static const List<Dokumen> daftarDokumen = [
    Dokumen(
      nama: 'Surat Pengantar Domisili',
      deskripsi: 'Bukti tempat tinggal untuk keperluan administrasi.',
      ikon: Icons.home_work,
    ),
    Dokumen(
      nama: 'Surat Keterangan Usaha UMKM',
      deskripsi: 'Keterangan usaha mikro untuk izin dan permodalan.',
      ikon: Icons.storefront,
    ),
    Dokumen(
      nama: 'Rekomendasi Jamkesda',
      deskripsi: 'Rekomendasi jaminan kesehatan daerah Kota Bandung.',
      ikon: Icons.health_and_safety,
    ),
    Dokumen(
      nama: 'Surat Keterangan Tidak Mampu',
      deskripsi: 'Keterangan kondisi ekonomi untuk bantuan sosial.',
      ikon: Icons.volunteer_activism,
    ),
  ];

  // Navigator.push + kirim data lewat constructor + tunggu hasil (await)
  Future<void> _bukaForm(BuildContext context, Dokumen dok) async {
    final hasil = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => HalamanFormPengajuan(dokumen: dok),
      ),
    );

    // hasil null berarti pengguna batal / menekan tombol back
    if (hasil != null) {
      onPengajuanSelesai(hasil.toString());
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Pengajuan berhasil dikirim')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text(
          'Pilih dokumen yang ingin diajukan',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        for (final dok in daftarDokumen)
          Card(
            clipBehavior: Clip.antiAlias,
            elevation: 2,
            margin: const EdgeInsets.only(bottom: 12),
            child: InkWell(
              onTap: () => _bukaForm(context, dok),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    Icon(dok.ikon, size: 36, color: Colors.indigo),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            dok.nama,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(dok.deskripsi),
                        ],
                      ),
                    ),
                    const Icon(Icons.chevron_right),
                  ],
                ),
              ),
            ),
          ),
      ],
    );
  }
}
