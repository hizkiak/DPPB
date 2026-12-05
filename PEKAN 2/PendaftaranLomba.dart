void main(){
  List<String>pendaftarKasar = ["Andi", "Budi", "Citra", "Andi", "Budi"];
  print("Total pendaftar awal: $pendaftarKasar");

  Set<String>pendaftarBersih = pendaftarKasar.toSet();
  print("Total pendaftar bersih: $pendaftarBersih");
}