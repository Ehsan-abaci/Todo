part of 'todo_bloc.dart';

sealed class TodoEvent extends Equatable {
  const TodoEvent();

  @override
  List<Object> get props => [];
}

class LoadTodos extends TodoEvent {
  final DateTime date;

  LoadTodos({DateTime? date}) : date = date ?? DateTime.now();
}

class AddTodo extends TodoEvent {
  final TodoEntity todo;

  const AddTodo(this.todo);
}

class UpdateTodo extends TodoEvent {
  final TodoEntity todo;

  const UpdateTodo(this.todo);
}

class ToggleTodo extends TodoEvent {
  final String id;
  final bool isCompleted;

  const ToggleTodo({required this.id, required this.isCompleted});
}

class DeleteTodo extends TodoEvent {
  final String id;

  const DeleteTodo({required this.id});
}
