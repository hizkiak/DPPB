// File: lib/models/tiket_aduan.dart

class TiketAduan {
  final String nomor;
  final String alamat;
  final String kecamatan;
  final DateTime tanggal;

  TiketAduan({
    required this.nomor,
    required this.alamat,
    required this.kecamatan,
    required this.tanggal,
  });
}

const _bulan = [
  'Januari',
  'Februari',
  'Maret',
  'April',
  'Mei',
  'Juni',
  'Juli',
  'Agustus',
  'September',
  'Oktober',
  'November',
  'Desember',
];

String formatTanggal(DateTime d) => '${d.day} ${_bulan[d.month - 1]} ${d.year}';
