class PegawaiRS {
  String nama;
  PegawaiRS(this.nama);

  void bekerja() => print("$nama melakukan tugas rumah sakit.");
}

class Dokter extends PegawaiRS {
  String spesialisasi;
  Dokter(super.nama, this.spesialisasi);

  @override
  void bekerja() {
    print("Dokter $nama sedang memeriksa pasien di Poli $spesialisasi.");
  }
}

class Perawat extends PegawaiRS {
  Perawat(super.nama);

  @override
  void bekerja() {
    print("Perawat $nama sedang berkeliling mengecek infus pasien.");
  }
}

void main() {
  var dokter1 = Dokter("Budi", "Saraf");
  dokter1.bekerja();

  var perawat1 = Perawat("Siti");
  perawat1.bekerja();

  // Kesimpulan pada soal ini adalah:
  // Polimorfisme memungkinkan method dengan nama yang sama (bekerja) menghasilkan
  // perilaku berbeda di tiap class turunan lewat overriding (@override).
}
