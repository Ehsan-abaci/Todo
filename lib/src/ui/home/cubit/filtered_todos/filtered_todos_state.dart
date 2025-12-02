part of 'filtered_todos_cubit.dart';

class FilteredTodosState extends Equatable {
  final List<TodoEntity> filteredTodos;
  const FilteredTodosState({required this.filteredTodos});

  factory FilteredTodosState.initial() {
    return const FilteredTodosState(filteredTodos: []);
  }

  FilteredTodosState copyWith({List<TodoEntity>? filteredTodos}) {
    return FilteredTodosState(filteredTodos: filteredTodos ?? this.filteredTodos);
  }

  @override
  List<Object> get props => [filteredTodos];
}
