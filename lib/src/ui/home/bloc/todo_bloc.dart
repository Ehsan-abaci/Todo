import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:todo/src/core/utils/utils.dart';
import 'package:todo/src/data/todo/todo_repository.dart';
import 'package:todo/src/domain/todo.dart';

part 'todo_event.dart';
part 'todo_state.dart';

class TodoBloc extends Bloc<TodoEvent, TodoState> {
  final TodoRepository todoRepository;

  DateTime _currentDateTime = DateTime.now();

  TodoBloc(this.todoRepository) : super(TodoInitial()) {
    on<LoadTodos>(_onLoadTodos);
    on<AddTodo>(_onAddTodo);
    on<UpdateTodo>(_onUpdateTodo);
    on<DeleteTodo>(_onDeleteTodo);
    on<ToggleTodo>(_onToggleTodo);
  }

  List<TodoEntity> get _currentTodos => switch (state) {
    TodoLoaded() => (state as TodoLoaded).todos,
    TodoState() => <TodoEntity>[],
  };

  FutureOr<void> _onLoadTodos(LoadTodos event, Emitter<TodoState> emit) async {
    emit(TodoLoading());
    _currentDateTime = event.date;
    final result = await todoRepository.getTodosByDate(event.date);
    result.fold(
      (todos) => emit(TodoLoaded(todos: todos)),
      (error) => emit(TodoError(message: error.message)),
    );
  }

  FutureOr<void> _onAddTodo(AddTodo event, Emitter<TodoState> emit) async {
    final currentTodos = _currentTodos;
    final result = await todoRepository.addTodo(event.todo);

    result.fold(
      (_) {
        if (Utils.isSameDay(event.todo.dueDate, _currentDateTime)) {
          final updatedTodos = [..._currentTodos, event.todo];
          emit(TodoLoaded(todos: updatedTodos));
        }
      },
      (error) {
        emit(TodoError(message: error.message));
        emit(TodoLoaded(todos: currentTodos));
      },
    );
  }

  FutureOr<void> _onToggleTodo(ToggleTodo event, Emitter<TodoState> emit) async {
    final currentTodos = _currentTodos;

    // Find the todo we need to toggle.
    final todoToToggle = currentTodos.where((todo) => todo.id == event.id).firstOrNull;
    if (todoToToggle == null) return;
    final updatedTodo = todoToToggle.copyWith(isCompleted: event.isCompleted);

    final result = await todoRepository.updateTodo(updatedTodo);
    result.fold(
      (_) {
        final updatedTodos =
            currentTodos.map((todo) => todo.id == event.id ? updatedTodo : todo).toList();
        emit(TodoLoaded(todos: updatedTodos));
      },
      (error) {
        emit(TodoError(message: error.message));
        emit(TodoLoaded(todos: currentTodos));
      },
    );
  }

  FutureOr<void> _onDeleteTodo(DeleteTodo event, Emitter<TodoState> emit) async {
    final currentTodos = _currentTodos;
    final result = await todoRepository.deleteTodo(event.id);

    result.fold(
      (_) {
        final updatedTodos = currentTodos.where((todo) => todo.id != event.id).toList();
        emit(TodoLoaded(todos: updatedTodos));
      },
      (error) {
        emit(TodoError(message: error.message));
        emit(TodoLoaded(todos: currentTodos));
      },
    );
  }

  FutureOr<void> _onUpdateTodo(UpdateTodo event, Emitter<TodoState> emit) async {
    final currentTodos = _currentTodos;
    final result = await todoRepository.updateTodo(event.todo);

    result.fold(
      (_) {
        List<TodoEntity> updatedTodos;
        if (Utils.isSameDay(event.todo.dueDate, _currentDateTime)) {
          updatedTodos =
              currentTodos.map((todo) => todo.id == event.todo.id ? event.todo : todo).toList();
        } else {
          updatedTodos = currentTodos.where((todo) => todo.id != event.todo.id).toList();
        }
        emit(TodoLoaded(todos: updatedTodos));
      },
      (error) {
        emit(TodoError(message: error.message));
        emit(TodoLoaded(todos: currentTodos));
      },
    );
  }
}
