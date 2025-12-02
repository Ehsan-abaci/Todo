import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo/src/config/cubit/theme_cubit.dart';
import 'package:todo/src/core/managers/managers.dart';
import 'package:todo/src/core/utils/utils.dart';
import 'package:todo/src/ui/auth/bloc/authentication_bloc.dart';
import 'package:todo/src/ui/home/bloc/todo_bloc.dart';
import 'package:todo/src/ui/home/cubit/date_selector/date_selector_cubit.dart';
import 'package:todo/src/ui/home/cubit/filtered_todos/filtered_todos_cubit.dart';
import 'package:todo/src/ui/home/cubit/todo_filter/todo_filter_cubit.dart';
import 'package:todo/src/ui/home/widgets/add_edit_todo_bottom_sheet.dart';
import 'package:todo/src/ui/home/widgets/day_selector.dart';
import 'package:todo/src/ui/home/widgets/todo_list_view.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late TodoBloc todoBloc;
  @override
  void initState() {
    super.initState();
    todoBloc = context.read<TodoBloc>();
    todoBloc.add(LoadTodos(date: context.read<DateCubit>().state));
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocListener(
      listeners: [
        BlocListener<DateCubit, DateTime>(
          listener: (_, selectedDate) {
            todoBloc.add(LoadTodos(date: selectedDate));
          },
        ),
        BlocListener<TodoBloc, TodoState>(
          listener: (context, state) {
            if (state is TodoLoaded) {
              context.read<FilteredTodosCubit>().setFilteredTodos(
                context.read<TodoFilterCubit>().state.isHideCompleted,
                state.todos,
              );
            } else if (state is TodoError) {
              Utils.showSnackBar(context: context, message: state.message);
            }
          },
        ),
        BlocListener<TodoFilterCubit, TodoFilterState>(
          listener: (context, state) {
            if (todoBloc.state is TodoLoaded) {
              context.read<FilteredTodosCubit>().setFilteredTodos(
                state.isHideCompleted,
                (todoBloc.state as TodoLoaded).todos,
              );
            }
          },
        ),
      ],
      child: Scaffold(
        appBar: _buildAppbar(),
        body: Column(
          children: [
            // Day selector section
            const DaySelector(),

            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Show & Hide button
                    Align(
                      alignment: AlignmentDirectional.centerEnd,
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: GestureDetector(
                          onTap: context.read<TodoFilterCubit>().toggleFilter,
                          child: BlocBuilder<TodoFilterCubit, TodoFilterState>(
                            builder: (_, state) {
                              return Text(
                                state.isHideCompleted
                                    ? AppStrings.showCompleted
                                    : AppStrings.hideCompleted,
                                style: getMediumStyle(
                                  color: ColorManager.iosBlue,
                                  fontSize: FontSize.s14,
                                ),
                              );
                            },
                          ),
                        ),
                      ),
                    ),
                    //  todo view section
                    Expanded(
                      child: BlocBuilder<TodoBloc, TodoState>(
                        buildWhen: (p, c) {
                          if (c is TodoLoading || c is TodoLoaded) {
                            return true;
                          }
                          return false;
                        },
                        builder:
                            (context, state) => switch (state) {
                              TodoLoading() => const Center(child: CircularProgressIndicator()),
                              TodoLoaded() => const _Loaded(),
                              TodoState() => const SizedBox.shrink(),
                            },
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
        floatingActionButton: FloatingActionButton(
          shape: const CircleBorder(),
          backgroundColor: Theme.of(context).colorScheme.primary,
          child: Icon(Icons.add, color: Theme.of(context).colorScheme.onPrimary),
          onPressed: () {
            AddEditTodoBottomSheet.show(
              context: context,
              onSaveTodo: (newtodo) => todoBloc.add(AddTodo(newtodo)),
              initialDateTime: context.read<DateCubit>().state,
            );
          },
        ),
      ),
    );
  }

  PreferredSizeWidget _buildAppbar() {
    return AppBar(
      surfaceTintColor: Colors.transparent,
      title: const Text(AppStrings.myTodos),
      centerTitle: true,
      actions: [
        BlocBuilder<ThemeCubit, ThemeMode>(
          builder: (context, state) {
            final isDarkMode = state == ThemeMode.dark;
            return IconButton(
              icon: Icon(isDarkMode ? Icons.light_mode : Icons.dark_mode),
              onPressed: context.read<ThemeCubit>().toggleTheme,
            );
          },
        ),
        IconButton(
          onPressed: () => context.read<AuthenticationBloc>().add(SignOut()),
          icon: const Icon(Icons.logout),
        ),
      ],
    );
  }
}

class _Loaded extends StatelessWidget {
  const _Loaded();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<FilteredTodosCubit, FilteredTodosState>(
      builder: (context, state) {
        final filteredTodos = state.filteredTodos;
        if (filteredTodos.isEmpty) {
          return const Center(child: Text(AppStrings.noTasksForThisDay));
        }
        return TodoListView(todos: filteredTodos);
      },
    );
  }
}
