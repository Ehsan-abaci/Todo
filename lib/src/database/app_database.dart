import 'package:path/path.dart' as path;
import 'package:sqflite/sqflite.dart';

class AppDatabase {
  Database? _database;

  static const String _dbName = 'todo.db';
  static const String settingsTableName = 'settings';
  static const String todosTableName = 'todos';

  Future<Database> get database async {
    if (_database != null) {
      return _database!;
    }
    _database = await _initDB();
    return _database!;
  }

  Future<Database> _initDB() async {
    final dbPath = await getDatabasesPath();
    final fullPath = path.join(dbPath, _dbName);
    return await openDatabase(fullPath, version: 1, onCreate: _createDB);
  }

  Future<void> _createDB(Database db, int version) async {
    final batch = db.batch();
    batch
      ..execute('''
      CREATE TABLE IF NOT EXISTS $settingsTableName (
        setting_key TEXT PRIMARY KEY,
        setting_value TEXT
      )
    ''')
      ..execute('''
      CREATE TABLE IF NOT EXISTS $todosTableName(
        id TEXT PRIMARY KEY,
        title TEXT NOT NULL,
        is_completed INTEGER NOT NULL,
        due_date TEXT NOT NULL
      )
    ''');
    await batch.commit();
  }
}
