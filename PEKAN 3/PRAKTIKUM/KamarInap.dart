class LogRekamMedis {
  void catat() => print("Menulis log perkembangan detak jantung pasien...");
}

class KamarInap {
  String nomorKamar;

  late LogRekamMedis logHarian;

  KamarInap(this.nomorKamar) {

    logHarian = LogRekamMedis();

    print("Kamar $nomorKamar diaktifkan. Buku rekam medis otomatis dibuat.");
  }

  void kunjunganDokter() {
    print("\nDokter mengunjungi Kamar $nomorKamar.");
    logHarian.catat();
  }
}

void main() {

  var kamar202 = KamarInap("202");

  kamar202.kunjunganDokter();

  // Kesimpulan pada soal ini adalah:
  // Komposisi adalah relasi "has-a" yang kuat: objek LogRekamMedis dibuat di dalam
  // KamarInap, sehingga jika KamarInap dihapus, LogRekamMedis ikut hilang.
}
