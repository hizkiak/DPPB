class Pengajuan {
  final String jenis;
  final String nama;
  final String nik;
  final String alamat;
  final String keperluan;
  final String tanggal;
  final String status;

  Pengajuan({
    required this.jenis,
    required this.nama,
    required this.nik,
    required this.alamat,
    required this.keperluan,
    required this.tanggal,
    this.status = 'Menunggu',
  });
}