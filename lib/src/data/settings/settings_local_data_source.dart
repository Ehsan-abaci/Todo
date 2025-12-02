import 'package:sqflite/sqflite.dart';
import 'package:todo/src/database/app_database.dart';

class SettingsLocalDataSource {
  final AppDatabase appDatabase;

  SettingsLocalDataSource(this.appDatabase);

  Future<Map<String, dynamic>?> getSettingsByKey(String key) async {
    final db = await appDatabase.database;
    final settings = await db.query(
      AppDatabase.settingsTableName,
      where: 'setting_key = ?',
      whereArgs: [key],
    );
    return settings.firstOrNull;
  }

  Future<void> updateSettings(String key, String value) async {
    final db = await appDatabase.database;
    await db.insert(AppDatabase.settingsTableName, {
      'setting_key': key,
      'setting_value': value,
    }, conflictAlgorithm: ConflictAlgorithm.replace);
  }
}
