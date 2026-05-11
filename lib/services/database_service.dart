import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class DatabaseService {
  static Database? _db;

  static Future<Database> get database async {
    if (_db != null) return _db!;

    _db = await initDatabase();
    return _db!;
  }

  static Future<Database> initDatabase() async {
    final dbPath = await getDatabasesPath();

    return openDatabase(
      join(dbPath, 'audiobooks.db'),
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
        CREATE TABLE audiobooks(
          id INTEGER PRIMARY KEY AUTOINCREMENT,
          path TEXT UNIQUE
        )
        ''');

        await db.execute('''
        CREATE TABLE progress(
          path TEXT PRIMARY KEY,
          position INTEGER
        )
        ''');
      },
    );
  }

  static Future<void> saveAudiobook(String path) async {
    final db = await database;

    await db.insert(
      'audiobooks',
      {'path': path},
      conflictAlgorithm: ConflictAlgorithm.ignore,
    );
  }

  static Future<List<String>> getAudiobooks() async {
    final db = await database;

    final result = await db.query('audiobooks');

    return result.map((e) => e['path'] as String).toList();
  }

  static Future<void> savePosition(
    String path,
    int position,
  ) async {
    final db = await database;

    await db.insert(
      'progress',
      {
        'path': path,
        'position': position,
      },
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  static Future<int> getPosition(String path) async {
    final db = await database;

    final result = await db.query(
      'progress',
      where: 'path = ?',
      whereArgs: [path],
    );

    if (result.isNotEmpty) {
      return result.first['position'] as int;
    }

    return 0;
  }
}