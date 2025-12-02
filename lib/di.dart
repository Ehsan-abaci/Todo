import 'package:get_it/get_it.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:todo/src/config/cubit/theme_cubit.dart';
import 'package:todo/src/data/auth/auth_service.dart';
import 'package:todo/src/data/settings/settings_local_data_source.dart';
import 'package:todo/src/data/settings/settings_repository.dart';
import 'package:todo/src/data/todo/todo_local_data_source.dart';
import 'package:todo/src/data/todo/todo_repository.dart';
import 'package:todo/src/database/app_database.dart';
import 'package:todo/src/ui/home/cubit/todo_filter/todo_filter_cubit.dart';

var di = GetIt.instance;

Future<void> initAppModule() async {
  di.registerLazySingleton<SupabaseClient>(() => Supabase.instance.client);
  di.registerSingleton<AppDatabase>(AppDatabase());

  // Services
  di.registerLazySingleton<AuthService>(() => AuthService(di()));

  // Local data sources
  di.registerLazySingleton<SettingsLocalDataSource>(() => SettingsLocalDataSource(di()));
  di.registerLazySingleton<TodoLocalDataSource>(() => TodoLocalDataSource(di()));

  // Repositories
  di.registerLazySingleton<SettingsRepository>(() => SettingsRepository(di()));
  di.registerLazySingleton<TodoRepository>(() => TodoRepository(di()));

  // Cubits and Bloc Providers
  final themeCubit = ThemeCubit(di());
  await themeCubit.init();
  di.registerLazySingleton<ThemeCubit>(() => themeCubit);

  final todoFilterCubit = TodoFilterCubit(di());
  await todoFilterCubit.init();
  di.registerLazySingleton<TodoFilterCubit>(() => todoFilterCubit);
}
