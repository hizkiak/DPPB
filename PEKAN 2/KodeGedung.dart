void main() {
  Map<String, String> kamusGedung = {
    "TULT": "Telkom University Landmark Tower",
    "FIT": "Fakultas Ilmu Terapan",
    "GSG": "Gedung Serba Guna"
  };

  kamusGedung["GKU"] = "Gedung Kuliah Umum";
  kamusGedung["TULT"] = "Telkom University Landmark Tower";
  kamusGedung.remove("FIT");

  print("Lokasi ujian anda: ${kamusGedung['TULT']}");
  print("Daftar gedung yang aktif: ${kamusGedung.keys}");
}
