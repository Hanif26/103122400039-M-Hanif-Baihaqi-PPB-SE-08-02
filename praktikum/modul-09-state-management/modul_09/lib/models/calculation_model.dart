
class CalculationModel {
  final double firstNumber;
  final double secondNumber;
  final String operation;
  final double result;

  CalculationModel({
    required this.firstNumber,
    required this.secondNumber,
    required this.operation,
    required this.result,
  });

  String get formattedFirst => formatNumber(firstNumber);
  String get formattedSecond => formatNumber(secondNumber);
  String get formattedResult => formatNumber(result);

  String get expression {
    return '$formattedFirst $operation $formattedSecond = $formattedResult';
  }

  String get description {
    switch (operation) {
      case '+':
        return 'Hasil penjumlahan antara $formattedFirst dan $formattedSecond adalah $formattedResult.';
      case '-':
        return 'Hasil pengurangan antara $formattedFirst dan $formattedSecond adalah $formattedResult.';
      case '×':
        return 'Hasil perkalian antara $formattedFirst dan $formattedSecond adalah $formattedResult.';
      case '÷':
        return 'Hasil pembagian antara $formattedFirst dan $formattedSecond adalah $formattedResult.';
      default:
        return 'Hasil perhitungan adalah $formattedResult.';
    }
  }

  static String formatNumber(double number) {
    if (number == number.roundToDouble()) {
      return number.toInt().toString();
    }

    return number.toStringAsFixed(2);
  }
}
