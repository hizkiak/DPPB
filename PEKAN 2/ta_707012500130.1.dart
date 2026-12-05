import 'dart:collection';

// Library untuk menggunakan struktur data Queue (antrean)

String cekPrioritas(String jenisKerusakan) {
  // Jika jenis kerusakan adalah Listrik Mati
  if (jenisKerusakan == "Listrik Mati") {
    // Mengembalikan prioritas tinggi dengan waktu 1 hari
    return "Prioritas Tinggi (1 Hari)";
  } else {
    // Jika bukan Listrik Mati, prioritas normal
    return "Prioritas Normal (3 Hari)";
  }
}

// Fungsi untuk menentukan prioritas kerusakan
// Parameter jenisKerusakan menerima teks jenis kerusakan
// Return String berarti fungsi mengembalikan nilai berupa teks

void validasiLaporan(String deskripsi) {
  // Memeriksa apakah panjang deskripsi kurang dari 10 karakter
  if (deskripsi.length < 10) {
    // Melempar exception jika deskripsi terlalu singkat
    throw Exception("Deskripsi terlalu singkat!");
  }
}

// Fungsi untuk memvalidasi deskripsi laporan
// Parameter deskripsi berisi teks laporan
// void berarti fungsi tidak mengembalikan nilai
void main() {
  String? namaPelapor = null;

  // String? berarti variabel boleh bernilai teks atau null
  // null berarti nama pelapor belum tersedia

  String nama = namaPelapor ?? "Mahasiswa Anonim";
  // Operator ?? memberikan nilai pengganti jika null
  // Jika namaPelapor null, gunakan Mahasiswa Anonim

  print("Nama Pelapor: $nama");
  // Menampilkan nama pelapor

  Queue<String> antreanPelapor = Queue<String>();
  // Membuat Queue untuk menyimpan antrean nama pelapor
  // Queue menggunakan prinsip FIFO
  // FIFO = First In, First Out

  antreanPelapor.add("Andi");
  antreanPelapor.add("Budi");
  antreanPelapor.add("Citra");
  // Menambahkan nama pelapor ke belakang antrean

  print("\nAntrean Pelapor: $antreanPelapor");
  // Menampilkan seluruh antrean pelapor

  String pelaporSelesai = antreanPelapor.removeFirst();
  // Menghapus pelapor pertama dari antrean
  // Karena FIFO, Andi yang masuk pertama akan dihapus
  // Nama yang dihapus disimpan dalam variabel pelaporSelesai

  print("Pelapor selesai diproses: $pelaporSelesai");
  // Menampilkan nama pelapor yang selesai diproses

  print("Sisa Antrean: $antreanPelapor");
  // Menampilkan antrean setelah Andi dihapus

  String jenisKerusakan = "Listrik Mati";
  // Menentukan jenis kerusakan yang dilaporkan

  print("Jenis Kerusakan: $jenisKerusakan");
  // Menampilkan jenis kerusakan

  print("Prioritas: ${cekPrioritas(jenisKerusakan)}");
  // Memanggil fungsi cekPrioritas
  // Hasil fungsi ditampilkan menggunakan interpolasi $

  String deskripsi = "AC mati";
  // Membuat contoh deskripsi laporan
  // Teks AC mati hanya memiliki 7 karakter

  try {
    // Memanggil fungsi untuk memvalidasi laporan
    validasiLaporan(deskripsi);

    // Dijalankan jika validasi berhasil
    print("Laporan berhasil divalidasi.");
  } catch (e) {
    // Menangkap exception yang dilempar oleh fungsi
    // Menampilkan pesan error agar program tidak crash
    print("Error: $e");
  }
}
