import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:todo/src/domain/todo.dart';

part 'filtered_todos_state.dart';

class FilteredTodosCubit extends Cubit<FilteredTodosState> {
  FilteredTodosCubit() : super(FilteredTodosState.initial());

  void setFilteredTodos(bool isHideCompleted, List<TodoEntity> todos) {
    List<TodoEntity> filteredTodos =
        isHideCompleted ? todos.where((todo) => !todo.isCompleted).toList() : todos;
    filteredTodos.sort(TodoEntity.sortByCompletionAndDate);

    emit(state.copyWith(filteredTodos: filteredTodos));
  }
}
