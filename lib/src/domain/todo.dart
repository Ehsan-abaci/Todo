import 'package:equatable/equatable.dart';
import 'package:todo/src/core/utils/utils.dart';

class TodoEntity extends Equatable {
  final String id;
  final String title;
  final DateTime dueDate;
  final bool isCompleted;

  TodoEntity({String? id, required this.title, required this.dueDate, this.isCompleted = false})
    : id = id ?? Utils.generateId();

  TodoEntity copyWith({String? id, String? title, bool? isCompleted, DateTime? dueDate}) {
    return TodoEntity(
      id: id ?? this.id,
      title: title ?? this.title,
      isCompleted: isCompleted ?? this.isCompleted,
      dueDate: dueDate ?? this.dueDate,
    );
  }

  static Map<String, dynamic> toMap(TodoEntity todo) {
    return {
      'id': todo.id,
      'title': todo.title,
      'is_completed': todo.isCompleted ? 1 : 0,
      'due_date': todo.dueDate.toIso8601String(),
    };
  }

  factory TodoEntity.fromMap(Map<String, dynamic> map) {
    return TodoEntity(
      id: map['id'],
      title: map['title'],
      isCompleted: map['is_completed'] == 1,
      dueDate: DateTime.parse(map['due_date']),
    );
  }

  static int sortByCompletionAndDate(TodoEntity a, TodoEntity b) {
    final completionOrder = (a.isCompleted ? 1 : 0).compareTo(b.isCompleted ? 1 : 0);

    if (completionOrder != 0) {
      return completionOrder;
    }

    return a.dueDate.compareTo(b.dueDate);
  }

  @override
  List<Object?> get props => [id, title, isCompleted, dueDate];
}
