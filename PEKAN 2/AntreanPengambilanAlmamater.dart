import 'dart:collection';

void main() {
  Queue<String> antreanAlmamater = Queue<String>();

  antreanAlmamater.add("Andi");
  antreanAlmamater.add("Budi");
  antreanAlmamater.add("Citra");

  print("Antrean awal: $antreanAlmamater");

  antreanAlmamater.removeFirst();
  print("Andi selesai dilayani. Antrean saat ini: $antreanAlmamater");

  antreanAlmamater.add("Dina");
  print("Dina ikut mengantre. Antrean akhir: $antreanAlmamater");
}
