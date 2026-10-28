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
      title: 'Journal ListView + FAB',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blue,
        ),
        scaffoldBackgroundColor: const Color(0xFFFFF7FF),
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}

// MODEL DATA
class TechItem {
  final String name;
  final String platform;
  final String language;
  final DateTime date;
  final String colorName;
  final Color color;

  const TechItem({
    required this.name,
    required this.platform,
    required this.language,
    required this.date,
    required this.colorName,
    required this.color,
  });
}

// HALAMAN UTAMA
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final List<TechItem> _items = [];

  String _formatDate(DateTime date) {
    return '${date.day.toString().padLeft(2, '0')}/'
        '${date.month.toString().padLeft(2, '0')}/'
        '${date.year}';
  }

  // SNACKBAR DENGAN ACTION ADD
  void _showSnackBar() {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('FAB Clicked'),
        action: SnackBarAction(
          label: 'Add',
          onPressed: _showAddDialog,
        ),
      ),
    );
  }

  // FORM DIALOG UNTUK MENAMBAHKAN DATA
  void _showAddDialog() {
    final nameController = TextEditingController();
    final platformController = TextEditingController();
    final languageController = TextEditingController();

    DateTime? selectedDate;
    String? selectedColor;

    final Map<String, Color> colors = {
      'Blue': Colors.blue,
      'Red': Colors.red,
      'Green': Colors.green,
      'Orange': Colors.orange,
      'Purple': Colors.purple,
    };

    showDialog(
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              title: const Text(
                'Add New Tech',
                style: TextStyle(fontSize: 18),
              ),
              content: SingleChildScrollView(
                child: SizedBox(
                  width: 300,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      TextField(
                        controller: nameController,
                        decoration: const InputDecoration(
                          labelText: 'Tech Name',
                        ),
                      ),
                      TextField(
                        controller: platformController,
                        decoration: const InputDecoration(
                          labelText: 'Platform',
                        ),
                      ),
                      TextField(
                        controller: languageController,
                        decoration: const InputDecoration(
                          labelText: 'Lang',
                        ),
                      ),
                      const SizedBox(height: 12),

                      // DATE PICKER
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              selectedDate == null
                                  ? 'No date selected'
                                  : _formatDate(selectedDate!),
                              style: const TextStyle(fontSize: 12),
                            ),
                          ),
                          TextButton(
                            onPressed: () async {
                              final date = await showDatePicker(
                                context: dialogContext,
                                initialDate: DateTime.now(),
                                firstDate: DateTime(2020),
                                lastDate: DateTime(2100),
                              );

                              if (date != null) {
                                setDialogState(() {
                                  selectedDate = date;
                                });
                              }
                            },
                            child: const Text('Select Date'),
                          ),
                        ],
                      ),

                      const SizedBox(height: 8),

                      // DROPDOWN WARNA
                      DropdownButtonFormField<String>(
                        value: selectedColor,
                        isExpanded: true,
                        decoration: const InputDecoration(
                          labelText: 'Choose Color',
                        ),
                        items: colors.keys.map((colorName) {
                          return DropdownMenuItem<String>(
                            value: colorName,
                            child: Row(
                              children: [
                                CircleAvatar(
                                  radius: 8,
                                  backgroundColor: colors[colorName],
                                ),
                                const SizedBox(width: 10),
                                Text(colorName),
                              ],
                            ),
                          );
                        }).toList(),
                        onChanged: (value) {
                          setDialogState(() {
                            selectedColor = value;
                          });
                        },
                      ),
                    ],
                  ),
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () {
                    Navigator.pop(dialogContext);
                  },
                  child: const Text('Cancel'),
                ),
                FilledButton(
                  onPressed: () {
                    if (nameController.text.trim().isEmpty ||
                        platformController.text.trim().isEmpty ||
                        languageController.text.trim().isEmpty ||
                        selectedDate == null ||
                        selectedColor == null) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Lengkapi semua data terlebih dahulu'),
                        ),
                      );
                      return;
                    }

                    final newItem = TechItem(
                      name: nameController.text.trim(),
                      platform: platformController.text.trim(),
                      language: languageController.text.trim(),
                      date: selectedDate!,
                      colorName: selectedColor!,
                      color: colors[selectedColor]!,
                    );

                    setState(() {
                      _items.add(newItem);
                    });

                    Navigator.pop(dialogContext);

                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Data berhasil ditambahkan'),
                      ),
                    );
                  },
                  child: const Text('Save'),
                ),
              ],
            );
          },
        );
      },
    ).then((_) {
      nameController.dispose();
      platformController.dispose();
      languageController.dispose();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Jurnal ListView + FAB',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.black,
        centerTitle: false,
      ),

      // LISTVIEW
      body: ListView.builder(
        padding: const EdgeInsets.all(8),
        itemCount: _items.length,
        itemBuilder: (context, index) {
          final item = _items[index];

          return Card(
            elevation: 1,
            margin: const EdgeInsets.only(bottom: 5),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: item.color,
              ),
              title: Text(
                item.name,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
              subtitle: Text(
                '${item.platform} - ${item.language}\n'
                'Date: ${_formatDate(item.date)}',
                style: const TextStyle(fontSize: 10),
              ),
              isThreeLine: true,
            ),
          );
        },
      ),

      // FLOATING ACTION BUTTON
      floatingActionButton: FloatingActionButton(
        onPressed: _showSnackBar,
        child: const Icon(Icons.add),
      ),
    );
  }
}