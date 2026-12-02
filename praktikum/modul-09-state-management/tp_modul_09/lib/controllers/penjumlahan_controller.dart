
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../models/penjumlahan.dart';

class PenjumlahanController extends GetxController {
  // Controller untuk input angka
  final angka1Controller = TextEditingController();
  final angka2Controller = TextEditingController();

  // GlobalKey Form
  final formKey = GlobalKey<FormState>();

  // Reactive state
  final hasilPenjumlahan = Rxn<Penjumlahan>();

  final jumlahPerhitungan = 0.obs;

  // Proses penjumlahan
  void hitungPenjumlahan() {
    final angka1 = double.tryParse(
      angka1Controller.text.trim(),
    );

    final angka2 = double.tryParse(
      angka2Controller.text.trim(),
    );

    if (angka1 == null || angka2 == null) {
      Get.snackbar(
        'Gagal',
        'Masukkan angka yang valid',
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return;
    }

    final hasil = angka1 + angka2;

    // Simpan hasil secara reaktif
    hasilPenjumlahan.value = Penjumlahan(
      angka1: angka1,
      angka2: angka2,
      hasil: hasil,
    );

    // Tambahkan jumlah perhitungan
    jumlahPerhitungan.value++;

    // Notifikasi berhasil
    Get.snackbar(
      'Berhasil',
      'Proses penjumlahan berhasil dilakukan '
          '(${Penjumlahan(
        angka1: angka1,
        angka2: angka2,
        hasil: hasil,
      ).angka1Text} + ${Penjumlahan(
        angka1: angka1,
        angka2: angka2,
        hasil: hasil,
      ).angka2Text} = ${Penjumlahan(
        angka1: angka1,
        angka2: angka2,
        hasil: hasil,
      ).hasilText})',
      backgroundColor: Colors.green,
      colorText: Colors.white,
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  @override
  void onClose() {
    angka1Controller.dispose();
    angka2Controller.dispose();
    super.onClose();
  }
}
