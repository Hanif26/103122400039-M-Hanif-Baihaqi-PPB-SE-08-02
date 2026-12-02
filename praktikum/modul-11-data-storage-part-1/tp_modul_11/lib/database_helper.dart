import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();

  static Database? _database;

  DatabaseHelper._init();

  Future<Database> get database async {
    if (_database != null) return _database!;

    _database = await _initDB('tp_mod_11.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return await openDatabase(
      path,
      version: 2,
      onCreate: _createDB,
      onUpgrade: _upgradeDB,
    );
  }

  Future<void> _createDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE items (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        title TEXT NOT NULL,
        description TEXT NOT NULL,
        createdAt TEXT NOT NULL
      )
    ''');
  }

  Future<void> _upgradeDB(
    Database db,
    int oldVersion,
    int newVersion,
  ) async {
    if (oldVersion < 2) {
      await db.execute(
        "ALTER TABLE items ADD COLUMN createdAt TEXT NOT NULL DEFAULT ''",
      );
    }
  }

  // CREATE: Menambahkan data
  Future<int> insertItem(Map<String, dynamic> data) async {
    final db = await instance.database;

    return await db.insert(
      'items',
      data,
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  // READ: Mengambil seluruh data
  Future<List<Map<String, dynamic>>> getItems() async {
    final db = await instance.database;

    return await db.query(
      'items',
      orderBy: 'id DESC',
    );
  }

  Future<void> close() async {
    final db = await instance.database;
    db.close();
  }
}
