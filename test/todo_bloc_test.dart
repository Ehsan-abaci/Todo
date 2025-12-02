import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:todo/src/core/exception/error_handler.dart';
import 'package:todo/src/core/exception/result.dart';
import 'package:todo/src/data/todo/todo_repository.dart';
import 'package:todo/src/domain/todo.dart';
import 'package:todo/src/ui/home/bloc/todo_bloc.dart';

class MockTodoRepository extends Mock implements TodoRepository {}

// --- Test Data ---
final testDate = DateTime(2025, 12, 1);

final testTodo1 = TodoEntity(
  id: '1',
  title: 'Buy groceries',
  dueDate: testDate,
  isCompleted: false,
);
final testTodo2 = TodoEntity(id: '2', title: 'Walk the dog', dueDate: testDate, isCompleted: true);
final testTodos = [testTodo1, testTodo2];
final updatedTodo1 = testTodo1.copyWith(isCompleted: true);
final differentDate = DateTime(2025, 12, 2);
final todoForDifferentDay = testTodo1.copyWith(dueDate: differentDate);

void registerFallbackValues() {
  registerFallbackValue(testTodo1);
  registerFallbackValue(testDate);
}

void main() {
  late MockTodoRepository mockTodoRepository;
  late TodoBloc todoBloc;

  setUpAll(() {
    registerFallbackValues();
  });

  setUp(() {
    mockTodoRepository = MockTodoRepository();
    todoBloc = TodoBloc(mockTodoRepository);
  });

  tearDown(() {
    todoBloc.close();
  });

  group('TodoBloc', () {
    // --- Test 1: LoadTodos - Success ---
    blocTest<TodoBloc, TodoState>(
      'emits [TodoLoading, TodoLoaded] when LoadTodos is successful',
      setUp: () {
        when(
          () => mockTodoRepository.getTodosByDate(testDate),
        ).thenAnswer((_) async => Result.success(testTodos));
      },
      build: () => todoBloc,
      act: (bloc) => bloc.add(LoadTodos(date: testDate)),
      expect: () => [isA<TodoLoading>(), TodoLoaded(todos: testTodos)],
      verify: (_) {
        verify(() => mockTodoRepository.getTodosByDate(testDate)).called(1);
      },
    );

    // --- Test 2: LoadTodos - Failure ---
    blocTest<TodoBloc, TodoState>(
      'emits [TodoLoading, TodoError] when LoadTodos fails',
      setUp: () {
        when(
          () => mockTodoRepository.getTodosByDate(any()),
        ).thenAnswer((_) async => Result.error(AppException(message: 'Fetch failed')));
      },
      build: () => todoBloc,
      act: (bloc) => bloc.add(LoadTodos(date: testDate)),
      expect: () => [isA<TodoLoading>(), const TodoError(message: 'Fetch failed')],
      verify: (_) {
        verify(() => mockTodoRepository.getTodosByDate(testDate)).called(1);
      },
    );

    // --- Test 3: AddTodo - Success (Same Day) ---
    blocTest<TodoBloc, TodoState>(
      'adds todo and emits TodoLoaded if due date matches current BLoC date',
      setUp: () {
        when(
          () => mockTodoRepository.addTodo(testTodo1),
        ).thenAnswer((_) async => const Result.success(null));

        when(
          () => mockTodoRepository.getTodosByDate(testDate),
        ).thenAnswer((_) async => const Result.success([]));
      },
      build: () => todoBloc,
      seed: () => const TodoLoaded(todos: []),
      act: (bloc) {
        bloc.add(LoadTodos(date: testDate));
        bloc.add(AddTodo(testTodo1));
      },
      expect:
          () => [
            isA<TodoLoading>(),
            const TodoLoaded(todos: []),
            TodoLoaded(todos: [testTodo1]),
          ],
      verify: (_) {
        verify(() => mockTodoRepository.addTodo(testTodo1)).called(1);
      },
    );

    // --- Test 4: ToggleTodo - Success ---
    blocTest<TodoBloc, TodoState>(
      'toggles todo and emits updated TodoLoaded state',
      setUp: () {
        when(
          () => mockTodoRepository.updateTodo(updatedTodo1),
        ).thenAnswer((_) async => const Result.success(null));
      },
      build: () => todoBloc,
      seed: () => TodoLoaded(todos: testTodos), // Initial state with todos
      act: (bloc) => bloc.add(const ToggleTodo(id: '1', isCompleted: true)),
      expect:
          () => [
            TodoLoaded(todos: [updatedTodo1, testTodo2]),
          ],
      verify: (_) {
        verify(() => mockTodoRepository.updateTodo(updatedTodo1)).called(1);
      },
    );

    // --- Test 5: UpdateTodo - Date Changed (Removal) ---
    blocTest<TodoBloc, TodoState>(
      'updates todo and REMOVES it from list if due date is different',
      setUp: () {
        when(
          () => mockTodoRepository.updateTodo(todoForDifferentDay),
        ).thenAnswer((_) async => const Result.success(null));
        when(
          () => mockTodoRepository.getTodosByDate(testDate),
        ).thenAnswer((_) async => Result.success(testTodos));
      },
      build: () => todoBloc,
      act: (bloc) {
        bloc.add(LoadTodos(date: testDate));
        bloc.add(UpdateTodo(todoForDifferentDay));
      },
      expect:
          () => [
            isA<TodoLoading>(),
            isA<TodoLoaded>(),
            TodoLoaded(todos: [testTodo2]),
          ],
      verify: (_) {
        verify(() => mockTodoRepository.updateTodo(todoForDifferentDay)).called(1);
      },
    );

    // --- Test 6: DeleteTodo - Success ---
    blocTest<TodoBloc, TodoState>(
      'deletes todo and emits updated TodoLoaded state',
      setUp: () {
        when(
          () => mockTodoRepository.deleteTodo('1'),
        ).thenAnswer((_) async => const Result.success(null));
      },
      build: () => todoBloc,
      seed: () => TodoLoaded(todos: testTodos),
      act: (bloc) => bloc.add(const DeleteTodo(id: '1')),
      expect:
          () => [
            TodoLoaded(todos: [testTodo2]),
          ],
      verify: (_) {
        verify(() => mockTodoRepository.deleteTodo('1')).called(1);
      },
    );
  });
}
