
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Riwayat Tes TOEFL',
      theme: ThemeData(
        useMaterial3: false,
        scaffoldBackgroundColor: const Color(0xFFFFF8FF),
        fontFamily: 'Roboto',
      ),
      home: const HalamanUtama(),
    );
  }
}

class HalamanUtama extends StatelessWidget {
  const HalamanUtama({super.key});

  final String nama = 'M Hanif Baihaqi';
  final String nim = '103122400039';

  // tanggal dan nilai.
  static const List<Map<String, dynamic>> riwayatTes = [
    {'tanggal': '02/03/2026', 'nilai': 150},
    {'tanggal': '01/02/2026', 'nilai': 140},
    {'tanggal': '12/01/2026', 'nilai': 170},
    {'tanggal': '11/12/2025', 'nilai': 110},
    {'tanggal': '10/11/2025', 'nilai': 180},
    {'tanggal': '09/10/2025', 'nilai': 130},
    {'tanggal': '02/03/2025', 'nilai': 150},
    {'tanggal': '01/02/2025', 'nilai': 140},
    {'tanggal': '12/01/2025', 'nilai': 170},
    {'tanggal': '11/12/2024', 'nilai': 110},
    {'tanggal': '10/11/2024', 'nilai': 160},
    {'tanggal': '09/10/2024', 'nilai': 160},
    {'tanggal': '02/03/2024', 'nilai': 150},
    {'tanggal': '01/02/2024', 'nilai': 160},
    {'tanggal': '12/01/2024', 'nilai': 165},
    {'tanggal': '11/12/2023', 'nilai': 170},
    {'tanggal': '10/11/2023', 'nilai': 160},
    {'tanggal': '09/10/2023', 'nilai': 160},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header avatar, sapaan, nama, dan NIM.
              Row(
                children: [
                  const CircleAvatar(
                    radius: 17,
                    backgroundColor: Color(0xFF2196F3),
                  ),
                  const Spacer(),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      const Text(
                        'Welcome,',
                        style: TextStyle(
                          color: Color(0xFF7546D8),
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        '$nim - $nama',
                        style: const TextStyle(
                          color: Colors.grey,
                          fontSize: 10,
                        ),
                      ),
                    ],
                  ),
                ],
              ),

              const SizedBox(height: 16),

              // TOEFL.
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [
                      Color(0xFF2196F3),
                      Color(0xFF448AFF),
                      Color(0xFFD82BFA),
                    ],
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                  ),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Column(
                  children: [
                    const Text(
                      'Status tes TOEFL Anda:',
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 12,
                      ),
                    ),
                    const SizedBox(height: 5),
                    const Text(
                      'LULUS',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 12),
                    const Row(
                      children: [
                        Expanded(
                          child: KolomNilai(
                            judul: 'Listening',
                            nilai: '80',
                          ),
                        ),
                        Expanded(
                          child: KolomNilai(
                            judul: 'Structure',
                            nilai: '80',
                          ),
                        ),
                        Expanded(
                          child: KolomNilai(
                            judul: 'Reading',
                            nilai: '90',
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 16),

              const Text(
                'Riwayat Tes',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),

              const SizedBox(height: 6),

              // ListView untuk dapat di-scroll.
              Expanded(
                child: ListView.builder(
                  padding: EdgeInsets.zero,
                  itemCount: riwayatTes.length,
                  itemBuilder: (context, index) {
                    final data = riwayatTes[index];

                    return Container(
                      padding: const EdgeInsets.symmetric(vertical: 9),
                      decoration: const BoxDecoration(
                        border: Border(
                          bottom: BorderSide(
                            color: Color(0xFFE5DDE8),
                            width: 1,
                          ),
                        ),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Tanggal tes: ${data['tanggal']}',
                                  style: const TextStyle(
                                    color: Color(0xFF64A8ED),
                                    fontSize: 12,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  'Nilai: ${data['nilai']}',
                                  style: const TextStyle(
                                    color: Color(0xFF64A8ED),
                                    fontSize: 12,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Text(
                            '${data['nilai']}',
                            style: const TextStyle(
                              color: Color(0xFF64A8ED),
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class KolomNilai extends StatelessWidget {
  final String judul;
  final String nilai;

  const KolomNilai({
    super.key,
    required this.judul,
    required this.nilai,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          judul,
          style: const TextStyle(
            color: Colors.white70,
            fontSize: 10,
          ),
        ),
        const SizedBox(height: 3),
        Text(
          nilai,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 12,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}
