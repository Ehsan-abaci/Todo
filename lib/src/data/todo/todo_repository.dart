import 'package:todo/src/data/todo/todo_local_data_source.dart';
import 'package:todo/src/domain/todo.dart';
import 'package:todo/src/core/exception/error_handler.dart';
import 'package:todo/src/core/exception/result.dart';

class TodoRepository {
  final TodoLocalDataSource _localDataSource;

  TodoRepository(this._localDataSource);

  Future<Result<List<TodoEntity>>> getTodosByDate(DateTime date) async {
    try {
      final List<Map<String, dynamic>> maps = await _localDataSource.getTodosByDate(date);
      final todos = maps.map(TodoEntity.fromMap).toList();
      return Result.success(todos);
    } catch (e) {
      return Result.error(AppException(message: 'Error getting todos: $e'));
    }
  }

  Future<Result<void>> addTodo(TodoEntity todo) async {
    try {
      await _localDataSource.addTodo(todo);
      return const Result.success(null);
    } catch (e) {
      return Result.error(AppException(message: 'Error adding todo: $e'));
    }
  }

  Future<Result<void>> updateTodo(TodoEntity todo) async {
    try {
      await _localDataSource.updateTodo(todo);
      return const Result.success(null);
    } catch (e) {
      return Result.error(AppException(message: 'Error updating todo: $e'));
    }
  }

  Future<Result<void>> deleteTodo(String id) async {
    try {
      await _localDataSource.deleteTodo(id);
      return const Result.success(null);
    } catch (e) {
      return Result.error(AppException(message: 'Error deleting todo: $e'));
    }
  }
}
