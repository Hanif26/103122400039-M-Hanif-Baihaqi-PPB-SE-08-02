
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();

  static Database? _database;

  DatabaseHelper._init();

  Future<Database> get database async {
    if (_database != null) return _database!;

    _database = await _initDB('journal.db');
    return _database!;
  }

  Future<Database> _initDB(String fileName) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, fileName);

    return await openDatabase(
      path,
      version: 2,
      onCreate: _createDB,
      onUpgrade: (db, oldVersion, newVersion) async {
        if (oldVersion < 2) {
          await db.execute(
            'ALTER TABLE journal ADD COLUMN createdAt TEXT',
          );
        }
      },
    );
  }

  Future<void> _createDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE journal (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        title TEXT NOT NULL,
        description TEXT NOT NULL,
        createdAt TEXT
      )
    ''');
  }

  // Mengambil seluruh data
  Future<List<Map<String, dynamic>>> getItems() async {
    final db = await database;

    return await db.query(
      'journal',
      orderBy: 'id DESC',
    );
  }

  // Menambahkan data
  Future<int> insertItem(Map<String, dynamic> data) async {
    final db = await database;

    return await db.insert('journal', data);
  }

  // Mengubah data berdasarkan ID
  Future<int> updateItem(
    int id,
    Map<String, dynamic> data,
  ) async {
    final db = await database;

    return await db.update(
      'journal',
      data,
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // Menghapus data berdasarkan ID
  Future<int> deleteItem(int id) async {
    final db = await database;

    return await db.delete(
      'journal',
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}
