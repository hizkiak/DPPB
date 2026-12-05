void main() {
  String inputAngkatan = "Dua puluh tiga";

  try {
    int angkatan = int.parse(inputAngkatan);
    print("Tahun angkatan berhasil disimpan: \$angkatanValid");
  } on FormatException catch (e) {
    print("Input angkatan harus berupa angka!");
    print("Pesan sistem: $e");
  } finally {
    print("Sistem selesai melakukan pengecekan form pendaftaran.");
  }
}
