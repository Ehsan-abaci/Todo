import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:todo/src/domain/todo.dart';
import 'package:todo/src/ui/home/bloc/todo_bloc.dart';
import 'package:todo/src/ui/home/widgets/add_edit_todo_bottom_sheet.dart';
import 'package:todo/src/ui/home/widgets/todo_tile.dart';

class TodoListView extends StatelessWidget {
  const TodoListView({super.key, required this.todos});

  final List<TodoEntity> todos;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: todos.length,
      itemBuilder: (context, i) {
        final todo = todos[i];
        return TodoTile(
          key: ValueKey(todo.id),
          title: todo.title,
          isCompleted: todo.isCompleted,
          time: DateFormat('HH:mm').format(todo.dueDate),
          onDeleteTodoTap: () => context.read<TodoBloc>().add(DeleteTodo(id: todo.id)),
          onEditTodoTap:
              () => AddEditTodoBottomSheet.show(
                context: context,
                initialTodo: todo,
                onSaveTodo: (newTodo) => context.read<TodoBloc>().add(UpdateTodo(newTodo)),
              ),
          onToggleTodo:
              (value) => context.read<TodoBloc>().add(ToggleTodo(id: todo.id, isCompleted: value)),
        );
      },
    );
  }
}
