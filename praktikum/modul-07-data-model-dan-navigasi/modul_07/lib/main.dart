
import 'package:flutter/material.dart';
import 'comic_detail_page.dart';
import 'comic_edit_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Daftar Komik',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF2196F3),
        ),
      ),
      home: const ComicListPage(),
    );
  }
}

class ComicListPage extends StatefulWidget {
  const ComicListPage({super.key});

  @override
  State<ComicListPage> createState() => _ComicListPageState();
}

class _ComicListPageState extends State<ComicListPage> {
  final List<Comic> comics = [
    const Comic(
      title: 'Boku no Hero Academia',
      description:
          'Bercerita tentang Izuku Midoriya yang bercita-cita menjadi pahlawan.',
      category: 'Manga',
    ),
    const Comic(
      title: 'Jujutsu Kaisen',
      description:
          'Kisah Yuji Itadori dalam dunia penyihir dan kutukan.',
      category: 'Action',
    ),
  ];

  // Kategori komik
  final List<String> categories = [
    'Manga',
    'Action',
    'Fantasy',
  ];

  // Menampilkan dialog tambah komik
  Future<void> _showAddDialog() async {
    final newComic = await showDialog<Comic>(
      context: context,
      builder: (context) {
        return AddComicDialog(categories: categories);
      },
    );

    if (!mounted) return;

    if (newComic != null) {
      setState(() {
        comics.add(newComic);
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Komik berhasil ditambahkan'),
        ),
      );
    }
  }

  // Membuka halaman detail
  void _openDetail(Comic comic) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) {
          return ComicDetailPage(comic: comic);
        },
      ),
    );
  }

  // Membuka halaman edit
  Future<void> _editComic(Comic comic) async {
    final updatedComic = await Navigator.push<Comic>(
      context,
      MaterialPageRoute(
        builder: (context) {
          return ComicEditPage(comic: comic);
        },
      ),
    );

    if (!mounted || updatedComic == null) return;

    final index = comics.indexOf(comic);

    if (index != -1) {
      setState(() {
        comics[index] = updatedComic;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Data komik berhasil diperbarui'),
        ),
      );
    }
  }

  // Menghapus komik
  void _deleteComic(Comic comic) {
    setState(() {
      comics.remove(comic);
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Data Komik ${comic.title} sudah dihapus',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF7FF),

      // AppBar
      appBar: AppBar(
        backgroundColor: const Color(0xFF2196F3),
        foregroundColor: Colors.white,
        title: const Text('Daftar Komik'),
      ),

      // Daftar komik
      body: comics.isEmpty
          ? const Center(
              child: Text('Belum ada data komik'),
            )
          : ListView.builder(
              itemCount: comics.length,
              itemBuilder: (context, index) {
                final comic = comics[index];

                return GestureDetector(
                  // Ketuk satu kali: Detail
                  onTap: () {
                    _openDetail(comic);
                  },

                  // Tekan lama: Edit
                  onLongPress: () {
                    _editComic(comic);
                  },

                  // Ketuk dua kali: Hapus
                  onDoubleTap: () {
                    _deleteComic(comic);
                  },

                  child: Card(
                    color: const Color(0xFFF8F0FA),
                    margin: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 5,
                    ),
                    child: ListTile(
                      leading: const Icon(
                        Icons.book,
                        color: Color(0xFF2196F3),
                      ),
                      title: Text(
                        comic.title,
                        style: const TextStyle(
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      subtitle: Text(comic.category),
                    ),
                  ),
                );
              },
            ),

      // Floating Action Button
      floatingActionButton: FloatingActionButton(
        onPressed: _showAddDialog,
        backgroundColor: const Color(0xFFE9D5FF),
        foregroundColor: const Color(0xFF673AB7),
        child: const Icon(Icons.add),
      ),
    );
  }
}

// Widget dialog tambah komik
class AddComicDialog extends StatefulWidget {
  final List<String> categories;

  const AddComicDialog({
    super.key,
    required this.categories,
  });

  @override
  State<AddComicDialog> createState() => _AddComicDialogState();
}

class _AddComicDialogState extends State<AddComicDialog> {
  final _formKey = GlobalKey<FormState>();

  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();

  String selectedCategory = 'Manga';

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  void _saveComic() {
    if (!_formKey.currentState!.validate()) return;

    final newComic = Comic(
      title: _titleController.text.trim(),
      description: _descriptionController.text.trim(),
      category: selectedCategory,
    );

    Navigator.pop(context, newComic);
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: const Color(0xFFFFF7FF),
      title: const Text('Tambah Komik Baru'),
      content: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Input judul
              TextFormField(
                controller: _titleController,
                decoration: const InputDecoration(
                  labelText: 'Judul',
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Judul harus diisi';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 12),

              // Input deskripsi
              TextFormField(
                controller: _descriptionController,
                maxLines: 2,
                decoration: const InputDecoration(
                  labelText: 'Deskripsi',
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Deskripsi harus diisi';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 12),

              // Dropdown kategori
              DropdownButtonFormField<String>(
                initialValue: selectedCategory,
                decoration: const InputDecoration(
                  labelText: 'Kategori',
                ),
                items: widget.categories.map((category) {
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
            ],
          ),
        ),
      ),
      actions: [
        // Tombol batal
        TextButton(
          onPressed: () {
            Navigator.pop(context);
          },
          child: const Text('Cancel'),
        ),

        // Tombol simpan
        ElevatedButton(
          onPressed: _saveComic,
          child: const Text('Save'),
        ),
      ],
    );
  }
}
