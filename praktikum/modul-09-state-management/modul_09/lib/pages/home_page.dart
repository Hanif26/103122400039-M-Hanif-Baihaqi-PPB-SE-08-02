
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/calculator_controller.dart';
import 'detail_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  static final GlobalKey<FormState> _formKey =
      GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    // Mengambil controller yang sudah didaftarkan menggunakan Get.put()
    final CalculatorController controller =
        Get.find<CalculatorController>();

    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FC),

      // APP BAR
      appBar: AppBar(
        title: const Text(
          'Kalkulator',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: const Color(0xFF2196F3),
        foregroundColor: Colors.white,
        centerTitle: false,
      ),

      // BODY
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              // FORM INPUT ANGKA
              Form(
                key: _formKey,
                child: Column(
                  children: [

                    // ANGKA PERTAMA
                    TextFormField(
                      controller:
                          controller.firstNumberController,
                      keyboardType:
                          const TextInputType.numberWithOptions(
                        decimal: true,
                        signed: true,
                      ),
                      decoration: const InputDecoration(
                        labelText: 'Angka Pertama',
                        hintText: 'Masukkan angka pertama',
                        border: OutlineInputBorder(),
                        prefixIcon: Icon(Icons.looks_one),
                      ),
                      validator: (value) {
                        if (value == null ||
                            value.trim().isEmpty) {
                          return 'Angka pertama wajib diisi';
                        }

                        if (double.tryParse(value.trim()) ==
                            null) {
                          return 'Masukkan angka yang valid';
                        }

                        return null;
                      },
                    ),

                    const SizedBox(height: 12),

                    // ANGKA KEDUA
                    TextFormField(
                      controller:
                          controller.secondNumberController,
                      keyboardType:
                          const TextInputType.numberWithOptions(
                        decimal: true,
                        signed: true,
                      ),
                      decoration: const InputDecoration(
                        labelText: 'Angka Kedua',
                        hintText: 'Masukkan angka kedua',
                        border: OutlineInputBorder(),
                        prefixIcon: Icon(Icons.looks_two),
                      ),
                      validator: (value) {
                        if (value == null ||
                            value.trim().isEmpty) {
                          return 'Angka kedua wajib diisi';
                        }

                        if (double.tryParse(value.trim()) ==
                            null) {
                          return 'Masukkan angka yang valid';
                        }

                        return null;
                      },
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 16),

              // TOMBOL OPERASI
              Row(
                children: [
                  _operationButton(
                    '+',
                    controller,
                  ),
                  _operationButton(
                    '-',
                    controller,
                  ),
                  _operationButton(
                    '×',
                    controller,
                  ),
                  _operationButton(
                    '÷',
                    controller,
                  ),
                ],
              ),

              const SizedBox(height: 20),

              // HEADER RIWAYAT
              Row(
                mainAxisAlignment:
                    MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Riwayat Perhitungan',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  IconButton(
                    onPressed: controller.clearHistory,
                    icon: const Icon(
                      Icons.delete,
                      color: Colors.black54,
                    ),
                    tooltip: 'Hapus semua riwayat',
                  ),
                ],
              ),

              const SizedBox(height: 8),

              // DAFTAR RIWAYAT
              Expanded(
                child: Obx(() {
                  if (controller.history.isEmpty) {
                    return const Center(
                      child: Column(
                        mainAxisAlignment:
                            MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.history,
                            size: 55,
                            color: Colors.grey,
                          ),
                          SizedBox(height: 10),
                          Text(
                            'Belum ada data',
                            style: TextStyle(
                              color: Colors.grey,
                            ),
                          ),
                        ],
                      ),
                    );
                  }

                  return ListView.builder(
                    itemCount: controller.history.length,

                    itemBuilder: (context, index) {
                      final item =
                          controller.history[index];

                      return Card(
                        color: Colors.white,
                        elevation: 1,
                        margin: const EdgeInsets.symmetric(
                          vertical: 5,
                        ),

                        child: ListTile(
                          leading: const CircleAvatar(
                            backgroundColor:
                                Color(0xFFE3F2FD),
                            child: Icon(
                              Icons.calculate,
                              color: Color(0xFF2196F3),
                            ),
                          ),

                          // HASIL PERHITUNGAN
                          title: Text(
                            item.expression,
                            style: const TextStyle(
                              fontWeight: FontWeight.w500,
                              fontSize: 14,
                            ),
                          ),

                          subtitle: const Text(
                            'Ketuk untuk melihat detail',
                            style: TextStyle(
                              fontSize: 12,
                            ),
                          ),

                          // NAVIGASI KE DETAIL
                          onTap: () {
                            Get.to(
                              () => DetailPage(
                                calculation: item,
                              ),
                            );
                          },

                          // HAPUS SATU RIWAYAT
                          trailing: IconButton(
                            icon: const Icon(
                              Icons.delete_outline,
                              color: Colors.red,
                            ),
                            onPressed: () {
                              controller.deleteHistory(item);
                            },
                          ),
                        ),
                      );
                    },
                  );
                }),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // WIDGET TOMBOL OPERASI MATEMATIKA
  Widget _operationButton(
    String operation,
    CalculatorController controller,
  ) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: 3,
        ),
        child: ElevatedButton(
          onPressed: () {
            // Validasi kedua input sebelum perhitungan
            if (_formKey.currentState!.validate()) {
              controller.calculate(operation);
            }
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.white,
            foregroundColor: const Color(0xFF2196F3),
            elevation: 1,
            padding: const EdgeInsets.symmetric(
              vertical: 13,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
          child: Text(
            operation,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}
