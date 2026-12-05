// ignore_for_file: unused_import
import 'package:flutter/material.dart';

import 'data/hospital_data.dart';
import 'models/hospital_model.dart';

class HalamanUtama extends StatelessWidget {
  const HalamanUtama({super.key});

  // TODO 1: Lengkapi Bagian 1 - Bilah Pencarian & Kategori Horizontal
  Widget buildSearchAndCategoryBar() {
    final List<String> kategoriList = [
      'Semua',
      'RSUD Siaga',
      'Puskesmas',
      'Klinik 24 Jam',
      'Apotek',
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: EdgeInsets.symmetric(horizontal: 14),
          decoration: BoxDecoration(
            color: Colors.grey.shade100,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.grey.shade300),
          ),
          child: Row(
            children: [
              Icon(Icons.search, color: Colors.grey.shade600),
              SizedBox(width: 10),
              Expanded(
                child: TextField(
                  decoration: InputDecoration(
                    hintText: 'Cari fasilitas kesehatan di Kota Bandung...',
                    border: InputBorder.none,
                  ),
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: 12),
        SizedBox(
          height: 38,
          child: ListView.builder(
            // TODO 1: Tentukan arah gri secara horizontal
            scrollDirection: Axis.horizontal,
            // TODO 2: Tentukan jumlah item sesuai panjang data kategoriList
            itemCount: kategoriList.length,
            // TODO 3: Tuliskan parameter index pada callback pembangun item
            itemBuilder: (BuildContext context, int index) {
              // TODO 4: Cek apakah item pertama sedang terpilih (index bernilai 0)
              final bool isSelected = index == 0;

              return Container(
                margin: EdgeInsets.only(right: 8),
                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  // TODO 5: Terapkan warna biru jika terpilih dan putih jika tidak terpilih
                  color: isSelected ? Colors.blue : Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: isSelected ? Colors.blue : Colors.grey.shade300,
                  ),
                ),
                child: Center(
                  child: Text(
                    // TODO 6: Tampilkan teks kategori berdasarkan indeks saat ini
                    kategoriList[index],
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: isSelected
                          ? FontWeight.bold
                          : FontWeight.normal,
                      // TODO 7: Terapkan warna teks putih jika terpilih dan hitam jika tidak terpilih
                      color: isSelected ? Colors.white : Colors.black,
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  // TODO 2: Lengkapi Bagian 2 - GridView Menu Aksi Cepat Darurat (2 Kolom)
  Widget buildQuickActionGrid() {
    final List<Map<String, dynamic>> menuAksi = [
      {
        'title': 'Ambulans 119',
        'icon': Icons.medical_services,
        'color': Colors.red,
      },
      {
        'title': 'IGD 24 Jam',
        'icon': Icons.local_hospital,
        'color': Colors.orange,
      },
      {
        'title': 'Donor Darah PMI',
        'icon': Icons.bloodtype,
        'color': Colors.red.shade700,
      },
      {
        'title': 'Halo Dinkes',
        'icon': Icons.phone_in_talk,
        'color': Colors.green,
      },
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Layanan Tanggap Darurat Kota Bandung',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 10),
        GridView.builder(
          physics: NeverScrollableScrollPhysics(),
          // TODO 1: Aktifkan shrinkWrap agar ukuran tinggi menyesuaikan total isi anak
          shrinkWrap: true,
          // TODO 2: Tentukan jumlah item dari panjang list menuAksi
          itemCount: menuAksi.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            // TODO 3: Tentukan jumlah kolom sebanyak 2
            crossAxisCount: 2,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
            // TODO 4: Tentukan rasio aspek kartu sebesar 1.25
            childAspectRatio: 1.25,
          ),
          itemBuilder: (BuildContext context, int index) {
            // TODO 5: Ambil data map berdasarkan indeks perulangan
            final item = menuAksi[index];

            return Card(
              elevation: 1.5,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Padding(
                padding: EdgeInsets.all(12),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CircleAvatar(
                      // TODO 6: Gunakan transparansi warna 0.12 dari item color
                      backgroundColor: item['color'].withOpacity(0.12),
                      radius: 22,
                      // TODO 7: Tampilkan ikon dari key 'icon' pada map item
                      child: Icon(item['icon'], color: item['color'], size: 24),
                    ),
                    SizedBox(height: 8),
                    // TODO 8: Tampilkan judul layanan dari key 'title' pada map item
                    Text(
                      item['title'],
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 13,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ],
    );
  }

  // TODO 3: Lengkapi Bagian 3 - ListView Direktori Faskes Siaga Kota Bandung
  Widget buildHospitalDirectory() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Fasilitas Kesehatan Rujukan Siaga',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 10),
        ListView.builder(
          physics: NeverScrollableScrollPhysics(),
          // TODO 1: Aktifkan shrinkWrap agar batas tinggi terdefinisi di dalam Column
          shrinkWrap: true,
          // TODO 2: Tentukan jumlah item sesuai panjang data mockHospitals
          itemCount: mockHospitals.length,
          itemBuilder: (BuildContext context, int index) {
            // TODO 3: Ambil objek model RumahSakit berdasarkan indeks perulangan
            final hospital = mockHospitals[index];

            return Card(
              elevation: 2,
              margin: EdgeInsets.only(bottom: 10),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: ListTile(
                contentPadding: EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 6,
                ),
                leading: CircleAvatar(
                  backgroundColor: hospital.isIgdOpen
                      ? Colors.blue.shade50
                      : Colors.red.shade50,
                  // TODO 4: Tampilkan ikon rumah sakit (local_hospital)
                  child: Icon(
                    Icons.local_hospital,
                    color: hospital.isIgdOpen ? Colors.blue : Colors.red,
                  ),
                ),
                // TODO 5: Tampilkan nama rumah sakit dari properti objek hospital
                title: Text(
                  hospital.name,
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                ),
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 4),
                    // TODO 6: Tampilkan alamat fasilitas kesehatan dari properti objek hospital
                    Text(hospital.address, style: TextStyle(fontSize: 12)),
                    SizedBox(height: 2),
                    // TODO 7: Tampilkan sisa tempat tidur dari properti availableBeds
                    Text(
                      'Sisa Tempat Tidur: ${hospital.availableBeds}',
                      style: TextStyle(
                        fontSize: 11,
                        color: Colors.grey.shade700,
                      ),
                    ),
                  ],
                ),
                // TODO 8: Tampilkan teks badge status operasional (IGD BUKA jika true, IGD TUTUP jika false)
                trailing: Container(
                  padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(
                    color: hospital.isIgdOpen
                        ? Colors.green.shade100
                        : Colors.red.shade100,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    hospital.isIgdOpen ? 'IGD BUKA' : 'IGD TUTUP',
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                      color: hospital.isIgdOpen
                          ? Colors.green.shade800
                          : Colors.red.shade800,
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ],
    );
  }

  // TODO 4: Lengkapi Bagian 4 - ListView.separated Kontak Darurat Penting
  Widget buildEmergencySeparated() {
    final List<Map<String, String>> kontakDarurat = [
      {'nama': 'PSC 119 Kota Bandung', 'nomor': '119 / 022-119'},
      {'nama': 'Command Center Bandung', 'nomor': '112'},
      {'nama': 'Posko PMI Kota Bandung', 'nomor': '08224070719'},
      {'nama': 'Dinas Kesehatan Siaga', 'nomor': '022-4203752'},
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Nomor Penting Kedaruratan Kota Bandung',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 10),
        Card(
          elevation: 2,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          child: ListView.separated(
            physics: NeverScrollableScrollPhysics(),
            // TODO 1: Aktifkan shrinkWrap agar widget menyesuaikan ukuran konten
            shrinkWrap: true,
            // TODO 2: Tentukan jumlah item dari panjang list kontakDarurat
            itemCount: kontakDarurat.length,
            // TODO 3: Kembalikan widget garis pemisah Divider
            separatorBuilder: (BuildContext context, int index) {
              return Divider(height: 1, color: Colors.grey.shade300);
            },
            itemBuilder: (BuildContext context, int index) {
              // TODO 4: Ambil map data kontak berdasarkan indeks perulangan
              final item = kontakDarurat[index];

              return ListTile(
                // TODO 5: Tampilkan icon emergency dengan warna merah
                leading: Icon(Icons.emergency, color: Colors.red, size: 24),
                // TODO 6: Tampilkan nama kontak darurat dari key 'nama'
                title: Text(
                  item['nama']!,
                  style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold),
                ),
                // TODO 7: Tampilkan nomor telepon darurat dari key 'nomor'
                subtitle: Text(
                  item['nomor']!,
                  style: TextStyle(fontSize: 12, color: Colors.blue.shade800),
                ),
                trailing: IconButton(
                  // TODO 8: Tampilkan ikon telepon dengan warna hijau
                  icon: Icon(Icons.phone, color: Colors.green),
                  onPressed: () {
                    print('Menghubungi ${item['nama']}');
                  },
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Kesehatan Siaga Kota Bandung'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            buildSearchAndCategoryBar(),
            buildQuickActionGrid(),
            buildHospitalDirectory(),
            buildEmergencySeparated(),
          ],
        ),
      ),
    );
  }
}
