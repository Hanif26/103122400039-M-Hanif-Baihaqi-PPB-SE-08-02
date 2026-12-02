
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'controllers/penjumlahan_controller.dart';
import 'pages/home_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Kalkulator Penjumlahan',

      initialBinding: BindingsBuilder(() {
        Get.put(PenjumlahanController());
      }),

      home: const HomePage(),
    );
  }
}
