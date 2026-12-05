void main(){
  Set<String> pengurusHimpunan = {"Andi", "Budi", "Citra", "Dina"};
  Set<String> pesertaLomba = {"Citra", "Eko", "Andi", "Fajar"};
  Set<String> beasiswa = pengurusHimpunan.intersection(pesertaLomba);
  Set<String> seluruhMahasiswaAktif = pengurusHimpunan.union(pesertaLomba);

  print("Mahasiswa yang di ajukan beasiswa: $beasiswa");
  print("Total mahasiswa: ${seluruhMahasiswaAktif.length}");
}