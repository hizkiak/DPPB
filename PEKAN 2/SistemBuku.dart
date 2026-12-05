void main() {
  String? namaMahasiswa;
  int? nimMahasiswa;

  String namaTampil = namaMahasiswa ?? "Anonim";
  int nimTampil = nimMahasiswa ?? 0;

  print("NIM: $nimTampil");
  print("Nama Mahasiswa: $namaTampil");
}