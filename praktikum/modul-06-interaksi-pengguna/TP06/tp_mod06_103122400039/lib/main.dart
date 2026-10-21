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
      title: 'ListView dengan Dialog',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blue,
        ),
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}

// DATA APLIKASI
class AppItem {
  final String title;
  final String subtitle;
  final String description;
  final String information;
  final Color color;

  const AppItem({
    required this.title,
    required this.subtitle,
    required this.description,
    required this.information,
    required this.color,
  });
}

// HALAMAN UTAMA
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  static const List<AppItem> items = [
    AppItem(
      title: 'Native App',
      subtitle: 'Android, iOS',
      description:
          'Aplikasi yang dikembangkan khusus untuk sistem operasi tertentu.',
      information: 'Java, Kotlin, Swift, C#',
      color: Colors.redAccent,
    ),
    AppItem(
      title: 'Hybrid App',
      subtitle: 'Android, iOS, Web',
      description:
          'Aplikasi yang menggabungkan teknologi web dengan aplikasi mobile.',
      information: 'JavaScript, Dart',
      color: Colors.grey,
    ),
    AppItem(
      title: 'Web App',
      subtitle: 'Browser, Internet',
      description:
          'Aplikasi yang diakses melalui browser tanpa perlu instalasi khusus.',
      information: 'HTML, CSS, JavaScript',
      color: Colors.orange,
    ),
    AppItem(
      title: 'Desktop App',
      subtitle: 'Windows, macOS, Linux',
      description:
          'Aplikasi yang dijalankan langsung pada komputer atau laptop.',
      information: 'C++, Java, Dart',
      color: Colors.green,
    ),
  ];

  // MENAMPILKAN DIALOG DETAIL
  void showDetail(BuildContext context, AppItem item) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Detail'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                item.title,
                style: TextStyle(
                  color: Colors.blue,
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                item.subtitle,
                style: const TextStyle(fontSize: 12),
              ),
              const SizedBox(height: 5),
              Text(
                item.description,
                style: const TextStyle(fontSize: 12),
              ),
              const SizedBox(height: 8),
              Text(
                item.information,
                style: const TextStyle(
                  fontSize: 12,
                  color: Colors.black54,
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text(
                'Close',
                style: TextStyle(color: Colors.green),
              ),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'ListView dengan Dialog',
          style: TextStyle(fontSize: 16),
        ),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(8),
        itemCount: items.length,
        itemBuilder: (context, index) {
          final item = items[index];

          return Card(
            margin: const EdgeInsets.only(bottom: 5),
            elevation: 1,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: ListTile(
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 5,
              ),
              leading: CircleAvatar(
                radius: 17,
                backgroundColor: item.color,
              ),
              title: Text(
                item.title,
                style: const TextStyle(
                  color: Colors.blue,
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
              subtitle: Text(
                item.subtitle,
                style: const TextStyle(
                  fontSize: 10,
                  color: Colors.black54,
                ),
              ),
              onTap: () => showDetail(context, item),
            ),
          );
        },
      ),
    );
  }
}
