import 'package:intl/intl.dart';
import 'package:sqflite/sqflite.dart';
import 'package:todo/src/database/app_database.dart';
import 'package:todo/src/domain/todo.dart';

class TodoLocalDataSource {
  final AppDatabase appDatabase;

  TodoLocalDataSource(this.appDatabase);

  /// Add a new todo
  Future<void> addTodo(TodoEntity todo) async {
    final db = await appDatabase.database;
    await db.insert(
      AppDatabase.todosTableName,
      TodoEntity.toMap(todo),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  /// Get all todos scheduled for a specific [date], comparing only the day.
  Future<List<Map<String, dynamic>>> getTodosByDate(DateTime date) async {
    final db = await appDatabase.database;

    final String dateString = DateFormat('yyyy-MM-dd').format(date);

    final List<Map<String, dynamic>> maps = await db.query(
      AppDatabase.todosTableName,
      where: 'DATE(due_date) = ?',
      whereArgs: [dateString],
    );

    return maps;
  }

  /// Update the todo
  Future<void> updateTodo(TodoEntity todo) async {
    final db = await appDatabase.database;
    await db.update(
      AppDatabase.todosTableName,
      TodoEntity.toMap(todo),
      where: 'id = ?',
      whereArgs: [todo.id],
    );
  }

  /// Delete the todo by `id`
  Future<void> deleteTodo(String id) async {
    final db = await appDatabase.database;
    await db.delete(AppDatabase.todosTableName, where: 'id = ?', whereArgs: [id]);
  }
}
