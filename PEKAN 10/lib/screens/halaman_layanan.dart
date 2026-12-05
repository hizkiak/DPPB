// ignore_for_file: unused_element
import 'package:flutter/material.dart';

import '../models/tiket_antrean.dart';
import '../widgets/tab_beranda.dart';
import '../widgets/tab_riwayat.dart';

class HalamanLayanan extends StatefulWidget {
  @override
  _HalamanLayananState createState() {
    return _HalamanLayananState();
  }
}

class _HalamanLayananState extends State<HalamanLayanan> {
  int _currentIndex = 0;
  String? _poliDipilih;
  DateTime? _tanggalKunjungan;
  final List<TiketAntrean> _daftarRiwayat = [];

  String _buatNomorAntrean(String poli) {
    String prefix = 'A';
    if (poli.contains('Gigi')) {
      prefix = 'B';
    } else if (poli.contains('KIA')) {
      prefix = 'C';
    } else if (poli.contains('Lansia')) {
      prefix = 'D';
    }
    int urutan = _daftarRiwayat.length + 1;
    String nomorUrut = urutan.toString().padLeft(3, '0');
    return '$prefix-$nomorUrut';
  }

  Future<void> _bukaPilihanPoli() async {
    final pilihan = await showModalBottomSheet<String>(
      context: context,
      //Todo 1
      showDragHandle: true,
      builder: (context) {
        return Container(
          padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Column(
            //Todo 2
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Pilih Poli Medis',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              ListTile(
                leading: Icon(Icons.medical_services, color: Color(0xFF0F766E)),
                title: Text('Poli Umum'),
                onTap: () {
                  //Todo 3
                  Navigator.pop(context, 'Poli Umum');
                },
              ),
              ListTile(
                leading: Icon(
                  Icons.sentiment_satisfied_alt,
                  color: Colors.blue,
                ),
                title: Text('Poli Gigi & Mulut'),
                onTap: () {
                  Navigator.pop(context, 'Poli Gigi & Mulut');
                },
              ),
              ListTile(
                leading: Icon(Icons.family_restroom, color: Colors.pink),
                title: Text('Poli KIA & Imunisasi'),
                onTap: () {
                  Navigator.pop(context, 'Poli KIA & Imunisasi');
                },
              ),
              ListTile(
                leading: Icon(Icons.elderly, color: Colors.amber),
                title: Text('Poli Lansia & PTM'),
                onTap: () {
                  Navigator.pop(context, 'Poli Lansia & PTM');
                },
              ),
            ],
          ),
        );
      },
    );
    //Todo 4
    if (pilihan != null) {
      setState(() {
        _poliDipilih = pilihan;
      });
    }
  }

  // Membuka bottom sheet pilihan poli dengan tinggi menyesuaikan konten (`MainAxisSize.min`);
  // tap item akan menutup modal sambil mengirim nilai String ke `_poliDipilih`.

  Future<void> _pilihTanggalKunjungan() async {
    final sekarang = DateTime.now();
    final awalHariIni = DateTime(sekarang.year, sekarang.month, sekarang.day);

    final hasilPilihan = await showDatePicker(
      context: context,
      // TODO 5: Tanggal awal terpilih (1 hari ke depan)
      initialDate: awalHariIni.add(Duration(days: 1)),
      // TODO 6: Batas paling awal tanggal (hari ini)
      firstDate: awalHariIni,
      // TODO 7: Batas paling akhir tanggal (14 hari ke depan)
      lastDate: awalHariIni.add(Duration(days: 14)),
      helpText: 'Pilih Tanggal Kunjungan Berobat',
      confirmText: 'Pilih',
      cancelText: 'Batal',
    );

    // TODO 8: Simpan tanggal ke state
    if (hasilPilihan != null) {
      setState(() {
        _tanggalKunjungan = hasilPilihan;
      });
    }
  }

  // Menampilkan dialog pemilihan tanggal (`DateTime`) dengan rentang `awalHariIni` s.d. +14 hari;
  // hasil valid disimpan ke state `_tanggalKunjungan` untuk keperluan pendaftaran.

  Future<bool?> _tampilkanDialogKonfirmasi(String tanggalStr) {
    return showDialog<bool>(
      context: context,
      //TODO 9: Kunci Modal agar tidak bisa ditutup di luar tombol
      barrierDismissible: false,
      builder: (context) {
        return AlertDialog(
          icon: Icon(
            Icons.medical_information,
            size: 48,
            color: Color(0xFF0F766E),
          ),
          title: Text('Konfirmasi Pendaftaran Antrean'),
          content: Text('Poli: $_poliDipilih\nJadwal: $tanggalStr'),
          actions: [
            TextButton(
              child: Text('Periksa Kembali'),
              onPressed: () {
                // TODO 10: Kembalikan false saat membatalkan
                Navigator.pop(context, false);
              },
            ),
            ElevatedButton(
              child: Text('Ya, Daftar Antrean'),
              onPressed: () {
                // TODO 11: Kembalikan true saat menyetujui
                Navigator.pop(context, true);
              },
            ),
          ],
        );
      },
    );
    return Future.value(false);
  }

  // Memunculkan `AlertDialog` modal (`barrierDismissible: false`) sebagai validasi akhir pendaftaran;
  // aksi tombol mengembalikan nilai `bool` via `Navigator.pop` sebelum tiket antrean diterbitkan.

  void _tampilkanSnackBarSukses(TiketAntrean tiket) {
    // TODO 12: Bersihkan antrean SnackBar sebelumnya
    ScaffoldMessenger.of(context).hideCurrentSnackBar();

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Nomor antrean ${tiket.nomor} berhasil terbit!'),
        // TODO 13: Pasang gaya floating
        behavior: SnackBarBehavior.floating,
        // TODO 14: Atur durasi tayang 5 detik
        duration: Duration(seconds: 5),
        // TODO 15: Nonaktifkan persist agar auto-dismiss
        persist: false,
        action: SnackBarAction(
          label: 'BATALKAN',
          textColor: Colors.amberAccent,
          onPressed: () {
            setState(() {
              tiket.isAktif = false;
            });

            ScaffoldMessenger.of(context).hideCurrentSnackBar();
          },
        ),
      ),
    );
  }

  // Memunculkan `SnackBar` melayang (`floating`, `persist: false`, durasi 5 detik) sebagai info
  // terbitnya nomor antrean serta menyediakan `SnackBarAction` untuk membatalkan status tiket.

  Future<void> _prosesPendaftaran() async {
    if (_poliDipilih == null || _tanggalKunjungan == null) return;
    final tanggalStr =
        '${_tanggalKunjungan!.day}/${_tanggalKunjungan!.month}/${_tanggalKunjungan!.year}';
    // TODO 16: Tunggu hasil dialog konfirmasi
    final disetujui = await _tampilkanDialogKonfirmasi(tanggalStr);

    if (disetujui == true) {
      final nomorBaru = _buatNomorAntrean(_poliDipilih!);

      final tiketBaru = TiketAntrean(
        nomor: nomorBaru,
        poli: _poliDipilih!,
        tanggal: _tanggalKunjungan!,
      );

      setState(() {
        // TODO 17: Tambahkan tiket baru ke posisi awal list
        _daftarRiwayat.insert(0, tiketBaru);
        _poliDipilih = null;
        _tanggalKunjungan = null;
        // TODO 18: Alihkan menu aktif ke tab Riwayat (indeks 1)
        _currentIndex = 1;
      });

      _tampilkanSnackBarSukses(tiketBaru);
    }
  }

  // Menjalankan alur pendaftaran setelah `disetujui == true`: membuat `TiketAntrean`, menyisipkannya
  // ke indeks `0` pada `_daftarRiwayat`, mengosongkan state input, dan mengarahkan ke tab indeks `1`.

  Future<void> _konfirmasiBatalTiket(TiketAntrean tiket) async {
    final disetujui = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return AlertDialog(
          icon: Icon(Icons.warning_amber_rounded, size: 48, color: Colors.red),
          title: Text('Batalkan Nomor Antrean?'),
          content: Text('Batalkan antrean ${tiket.nomor}?'),
          actions: [
            TextButton(
              child: Text('Tidak'),
              onPressed: () {
                // TODO 19: Kembalikan false saat memilih Tidak
                Navigator.pop(context, false);
              },
            ),
            ElevatedButton(
              child: Text('Ya, Batalkan'),
              onPressed: () {
                // TODO 20: Kembalikan true saat memilih Ya
                Navigator.pop(context, true);
              },
            ),
          ],
        );
      },
    );

    // TODO 21: Set status aktif tiket menjadi false
    if (disetujui == true) {
      setState(() {
        tiket.isAktif = false;
      });
    }
  }

  // Memunculkan `AlertDialog` konfirmasi pembatalan (`barrierDismissible: false`); jika hasil
  // dialog bernilai `true`, status `isAktif` pada `tiket` diperbarui menjadi `false` via `setState`.
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('E-Puskesmas Kota Bandung'),
        backgroundColor: Color(0xFF0F766E),
        foregroundColor: Colors.white,
      ),
      body: [
        TabBeranda(
          poliDipilih: _poliDipilih,
          tanggalKunjungan: _tanggalKunjungan,
          onPilihPoli: () {
            _bukaPilihanPoli();
          },
          onPilihTanggal: () {
            _pilihTanggalKunjungan();
          },
          onSubmit: () {
            _prosesPendaftaran();
          },
        ),
        TabRiwayat(
          daftarRiwayat: _daftarRiwayat,
          onBatalTiket: (tiket) {
            _konfirmasiBatalTiket(tiket);
          },
        ),
      ][_currentIndex],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,
        onDestinationSelected: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        destinations: [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Beranda',
          ),
          NavigationDestination(
            icon: Icon(Icons.history_outlined),
            selectedIcon: Icon(Icons.history),
            label: 'Riwayat',
          ),
        ],
      ),
    );
  }
}
