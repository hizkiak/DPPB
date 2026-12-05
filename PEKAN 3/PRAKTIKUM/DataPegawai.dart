class PegawaiRS {
  String nama;
  String idPegawai;
  PegawaiRS(this.nama, this.idPegawai);

  void info() => print("Pegawai: $nama (ID: $idPegawai)");
}

class Dokter extends PegawaiRS {
  String spesialisasi;

  Dokter(super.nama, super.idPegawai, this.spesialisasi);
}

class Perawat extends PegawaiRS {
  String shiftJaga;

  Perawat(super.nama, super.idPegawai, this.shiftJaga);
}

void main() {
  var dokter1 = Dokter("Dr. Andi", "D-001", "Penyakit Dalam");
  dokter1.info();

  var perawat1 = Perawat("Siti", "P-001", "Pagi");
  perawat1.info();

  // Kesimpulan pada soal ini adalah:
  // Inheritance memungkinkan class turunan (Dokter, Perawat) mewarisi atribut dan method
  // dari class induk (PegawaiRS) sehingga kode tidak perlu ditulis ulang.
}
