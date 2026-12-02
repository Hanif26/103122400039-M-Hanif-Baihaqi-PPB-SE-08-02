
import 'package:flutter/material.dart';

class Comic {
  final String title;
  final String description;
  final String category;

  const Comic({
    required this.title,
    required this.description,
    required this.category,
  });
}

class ComicDetailPage extends StatelessWidget {
  final Comic comic;

  const ComicDetailPage({
    super.key,
    required this.comic,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF7FF),
      appBar: AppBar(
        backgroundColor: const Color(0xFF2196F3),
        foregroundColor: Colors.white,
        title: Text(comic.title),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 12),
            Text(
              comic.title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Color(0xFF2196F3),
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              comic.category,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                comic.description,
                style: const TextStyle(fontSize: 14),
              ),
            ),
            const Spacer(),
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('KEMBALI'),
            ),
          ],
        ),
      ),
    );
  }
}
