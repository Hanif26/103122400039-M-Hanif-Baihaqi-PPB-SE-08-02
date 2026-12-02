
import 'package:flutter/material.dart';
import 'comic_model.dart';
import 'comic_detail_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Comic Books',
      theme: ThemeData(
        useMaterial3: true,
      ),
      home: const ComicListPage(),
    );
  }
}

class ComicListPage extends StatelessWidget {
  const ComicListPage({super.key});

  // Data komik
  static const List<Comic> comics = [
    Comic(
      title: 'Boku no Hero Academia',
      category: 'Manga',
      description:
          'Boku no Hero Academia adalah manga shonen Jepang karya Kohei Horikoshi yang mengisahkan tentang Izuku Midoriya, seorang anak tanpa kekuatan Quirk di dunia hampir semua orang memilikinya. Ia kemudian bertemu All Might dan mulai menjalani perjalanan menjadi pahlawan.',
      color: Color(0xFFFFEB3B),
    ),
    Comic(
      title: 'Jujutsu Kaisen',
      category: 'Manga',
      description:
          'Jujutsu Kaisen adalah manga shonen Jepang karya Gege Akutami. Bercerita tentang Yuji Itadori yang terlibat dalam dunia kutukan setelah menelan sebuah jari Ryomen Sukuna. Manga ini terbit di Weekly Shonen Jump sejak 2018 dan telah diadaptasi menjadi anime populer.',
      color: Color(0xFF2196F3),
    ),
  ];

  // Navigasi ke halaman detail
  void openDetail(BuildContext context, Comic comic) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) {
          return ComicDetailPage(comic: comic);
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF7FF),

      // AppBar utama
      appBar: AppBar(
        backgroundColor: const Color(0xFF2196F3),
        foregroundColor: Colors.white,
        title: const Text(
          "Hanif's Comic Books",
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),

      // Daftar komik menggunakan ListView
      body: ListView.builder(
        itemCount: comics.length,
        itemBuilder: (context, index) {
          final comic = comics[index];

          return Card(
            color: const Color(0xFFF8F0FA),
            margin: const EdgeInsets.symmetric(
              horizontal: 5,
              vertical: 2,
            ),
            elevation: 1,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(4),
            ),

            child: ListTile(
              // Lingkaran warna
              leading: CircleAvatar(
                radius: 12,
                backgroundColor: comic.color,
              ),

              // Judul komik
              title: Text(
                comic.title,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: comic.color,
                ),
              ),

              // Navigasi ketika item diklik
              onTap: () {
                openDetail(context, comic);
              },
            ),
          );
        },
      ),
    );
  }
}
