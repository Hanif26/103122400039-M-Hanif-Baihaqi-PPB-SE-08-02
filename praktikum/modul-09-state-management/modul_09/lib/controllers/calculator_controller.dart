
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../models/calculation_model.dart';

class CalculatorController extends GetxController {
  final firstNumberController = TextEditingController();
  final secondNumberController = TextEditingController();

  final history = <CalculationModel>[].obs;

  void calculate(String operation) {
    final firstText = firstNumberController.text.trim();
    final secondText = secondNumberController.text.trim();

    final firstNumber = double.tryParse(firstText);
    final secondNumber = double.tryParse(secondText);

    if (firstText.isEmpty || secondText.isEmpty ||
        firstNumber == null || secondNumber == null) {
      Get.snackbar(
        'Gagal',
        'Masukkan kedua angka dengan benar',
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return;
    }

    if (operation == '÷' && secondNumber == 0) {
      Get.snackbar(
        'Gagal',
        'Tidak dapat melakukan pembagian dengan nol',
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return;
    }

    double result;

    switch (operation) {
      case '+':
        result = firstNumber + secondNumber;
        break;
      case '-':
        result = firstNumber - secondNumber;
        break;
      case '×':
        result = firstNumber * secondNumber;
        break;
      case '÷':
        result = firstNumber / secondNumber;
        break;
      default:
        return;
    }

    final calculation = CalculationModel(
      firstNumber: firstNumber,
      secondNumber: secondNumber,
      operation: operation,
      result: result,
    );

    history.insert(0, calculation);

    Get.snackbar(
      'Berhasil',
      'Perhitungan berhasil dilakukan',
      backgroundColor: Colors.green,
      colorText: Colors.white,
    );
  }

  void deleteHistory(CalculationModel calculation) {
    history.remove(calculation);

    Get.snackbar(
      'Berhasil',
      'Riwayat berhasil dihapus',
    );
  }

  void clearHistory() {
    if (history.isEmpty) {
      Get.snackbar(
        'Informasi',
        'Belum ada riwayat untuk dihapus',
      );
      return;
    }

    history.clear();

    Get.snackbar(
      'Berhasil',
      'Seluruh riwayat berhasil dihapus',
    );
  }

  @override
  void onClose() {
    firstNumberController.dispose();
    secondNumberController.dispose();
    super.onClose();
  }
}
