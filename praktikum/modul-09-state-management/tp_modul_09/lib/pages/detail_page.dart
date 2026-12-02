
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/penjumlahan_controller.dart';

class DetailPage extends GetView<PenjumlahanController> {
  const DetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FC),

      appBar: AppBar(
        title: const Text('Detail Penjumlahan'),
        backgroundColor: const Color(0xFF2196F3),
        foregroundColor: Colors.white,
      ),

      body: Center(
        child: Obx(() {
          final data = controller.hasilPenjumlahan.value;

          if (data == null) {
            return const Text(
              'Belum ada data',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
            );
          }

          return Padding(
            padding: const EdgeInsets.all(20),
            child: Card(
              color: Colors.white,
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    Text(
                      'Angka Pertama : ${data.angka1Text}',
                      style: const TextStyle(fontSize: 16),
                    ),

                    const SizedBox(height: 12),

                    Text(
                      'Angka Kedua : ${data.angka2Text}',
                      style: const TextStyle(fontSize: 16),
                    ),

                    const Divider(height: 25),

                    Text(
                      'Hasil Penjumlahan : ${data.hasilText}',
                      style: const TextStyle(
                        color: Color(0xFF2196F3),
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        }),
      ),

      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(20),
        child: ElevatedButton(
          onPressed: () {
            Get.back();
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF2196F3),
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(vertical: 14),
          ),
          child: const Text('Kembali'),
        ),
      ),
    );
  }
}
