
class Penjumlahan {
  final double angka1;
  final double angka2;
  final double hasil;

  Penjumlahan({
    required this.angka1,
    required this.angka2,
    required this.hasil,
  });

  String formatAngka(double angka) {
    if (angka == angka.roundToDouble()) {
      return angka.toInt().toString();
    }
    return angka.toString();
  }

  String get angka1Text => formatAngka(angka1);
  String get angka2Text => formatAngka(angka2);
  String get hasilText => formatAngka(hasil);
}
