
import 'package:flutter/material.dart';
import 'comic_detail_page.dart';

class ComicEditPage extends StatefulWidget {
  final Comic comic;

  const ComicEditPage({
    super.key,
    required this.comic,
  });

  @override
  State<ComicEditPage> createState() => _ComicEditPageState();
}

class _ComicEditPageState extends State<ComicEditPage> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _titleController;
  late final TextEditingController _descriptionController;

  final List<String> categories = [
    'Manga',
    'Action',
    'Fantasy',
  ];

  late String selectedCategory;

  @override
  void initState() {
    super.initState();

    _titleController = TextEditingController(
      text: widget.comic.title,
    );

    _descriptionController = TextEditingController(
      text: widget.comic.description,
    );

    selectedCategory = widget.comic.category;
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  void _updateComic() {
    if (!_formKey.currentState!.validate()) return;

    final updatedComic = Comic(
      title: _titleController.text.trim(),
      description: _descriptionController.text.trim(),
      category: selectedCategory,
    );

    Navigator.pop(context, updatedComic);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF7FF),
      appBar: AppBar(
        backgroundColor: const Color(0xFF2196F3),
        foregroundColor: Colors.white,
        title: const Text('Edit Komik'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _titleController,
                decoration: const InputDecoration(
                  labelText: 'Judul',
                  border: UnderlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Judul harus diisi';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _descriptionController,
                maxLines: 2,
                decoration: const InputDecoration(
                  labelText: 'Deskripsi',
                  border: UnderlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Deskripsi harus diisi';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(
                initialValue: selectedCategory,
                decoration: const InputDecoration(
                  labelText: 'Kategori',
                  border: UnderlineInputBorder(),
                ),
                items: categories.map((category) {
                  return DropdownMenuItem<String>(
                    value: category,
                    child: Text(category),
                  );
                }).toList(),
                onChanged: (value) {
                  if (value != null) {
                    setState(() {
                      selectedCategory = value;
                    });
                  }
                },
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _updateComic,
                style: ElevatedButton.styleFrom(
                  foregroundColor: const Color(0xFF673AB7),
                  backgroundColor: const Color(0xFFE9D5FF),
                ),
                child: const Text('Perbaharui'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
