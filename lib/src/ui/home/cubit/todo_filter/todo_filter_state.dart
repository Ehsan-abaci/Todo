part of 'todo_filter_cubit.dart';

class TodoFilterState extends Equatable {
  final bool isHideCompleted;
  const TodoFilterState({required this.isHideCompleted});

  factory TodoFilterState.initial() {
    return const TodoFilterState(isHideCompleted: false);
  }

  @override
  List<Object> get props => [isHideCompleted];

  TodoFilterState copyWith({bool? isHideCompleted}) {
    return TodoFilterState(isHideCompleted: isHideCompleted ?? this.isHideCompleted);
  }
}
