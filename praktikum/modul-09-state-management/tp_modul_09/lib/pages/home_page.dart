
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/penjumlahan_controller.dart';
import 'detail_page.dart';

class HomePage extends GetView<PenjumlahanController> {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FC),

      appBar: AppBar(
        title: const Text(
          'Kalkulator Penjumlahan',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: const Color(0xFF2196F3),
        foregroundColor: Colors.white,
        centerTitle: false,
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: controller.formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [

              // INPUT ANGKA PERTAMA
              TextFormField(
                controller: controller.angka1Controller,
                keyboardType:
                    const TextInputType.numberWithOptions(
                  decimal: true,
                  signed: true,
                ),
                decoration: const InputDecoration(
                  labelText: 'Masukkan Angka Pertama',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Angka pertama wajib diisi';
                  }

                  if (double.tryParse(value.trim()) == null) {
                    return 'Masukkan angka yang valid';
                  }

                  return null;
                },
              ),

              const SizedBox(height: 15),

              // INPUT ANGKA KEDUA
              TextFormField(
                controller: controller.angka2Controller,
                keyboardType:
                    const TextInputType.numberWithOptions(
                  decimal: true,
                  signed: true,
                ),
                decoration: const InputDecoration(
                  labelText: 'Masukkan Angka Kedua',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Angka kedua wajib diisi';
                  }

                  if (double.tryParse(value.trim()) == null) {
                    return 'Masukkan angka yang valid';
                  }

                  return null;
                },
              ),

              const SizedBox(height: 15),

              // TOMBOL PENJUMLAHAN
              ElevatedButton(
                onPressed: () {
                  if (controller.formKey.currentState!.validate()) {
                    controller.hitungPenjumlahan();
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF2196F3),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    vertical: 14,
                  ),
                ),
                child: const Text(
                  'Jumlahkan',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // JUMLAH PERHITUNGAN
              Obx(
                () => Center(
                  child: Text(
                    'Jumlah Perhitungan: '
                    '${controller.jumlahPerhitungan.value}',
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 12),

              // HASIL PENJUMLAHAN
              Obx(() {
                final data = controller.hasilPenjumlahan.value;

                if (data == null) {
                  return const Center(
                    child: Text(
                      'Belum ada data',
                      style: TextStyle(
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  );
                }

                return Center(
                  child: InkWell(
                    onTap: () {
                      Get.to(
                        () => const DetailPage(),
                      );
                    },
                    child: Text(
                      'Hasil: ${data.hasilText} (Tekan untuk detail)',
                      style: const TextStyle(
                        color: Color(0xFF2196F3),
                        fontWeight: FontWeight.bold,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ),
                );
              }),
            ],
          ),
        ),
      ),
    );
  }
}
