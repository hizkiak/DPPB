class Pasien {
  String nama;
  Pasien(this.nama);
}

class RuangTunggu {
  String namaRuangan;

  List<Pasien> daftarAntrean = [];

  RuangTunggu(this.namaRuangan);

  void tambahPasien(Pasien pasienBaru) {
    daftarAntrean.add(pasienBaru);
    print("Pasien ${pasienBaru.nama} masuk ke antrean $namaRuangan.");
  }
}

void main() {
  var pasien1 = Pasien("Caca");
  var pasien2 = Pasien("Doni");

  var poliGigi = RuangTunggu("Poli Gigi");

  poliGigi.tambahPasien(pasien1);
  poliGigi.tambahPasien(pasien2);

  // Kesimpulan pada soal ini adalah:
  // Agregasi adalah relasi "has-a" di mana RuangTunggu menampung objek Pasien yang dibuat
  // secara independen, sehingga Pasien tetap ada meskipun RuangTunggu tidak ada.
}
