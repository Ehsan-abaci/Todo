import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:todo/app_bootstrap.dart';
import 'package:todo/di.dart';
import 'package:todo/src/config/cubit/theme_cubit.dart';
import 'package:todo/src/config/theme_config.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo/src/ui/auth/auth_screen.dart';
import 'package:todo/src/ui/auth/bloc/authentication_bloc.dart';
import 'package:todo/src/ui/home/bloc/todo_bloc.dart';
import 'package:todo/src/ui/home/cubit/date_selector/date_selector_cubit.dart';
import 'package:todo/src/ui/home/cubit/filtered_todos/filtered_todos_cubit.dart';
import 'package:todo/src/ui/home/cubit/todo_filter/todo_filter_cubit.dart';
import 'package:todo/src/ui/home/home_screen.dart';
import 'package:todo/src/ui/splash/splash_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initilise Supabase
  await Supabase.initialize(
    url: 'https://vhtvyfunwzazqkxyuhzu.supabase.co',
    anonKey:
        'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InZodHZ5ZnVud3phenFreHl1aHp1Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3NjQ2NTEwMTMsImV4cCI6MjA4MDIyNzAxM30.PjBRycoCMiXjmUq2SXC1Z0tsv-oSELia3G-QifPVHBo',
  );
  // Initialise DI
  await initAppModule();

  final appBootstrap = AppBootstrap();
  final root = appBootstrap.createRootWidget();

  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => di<ThemeCubit>()),
        BlocProvider(create: (context) => di<TodoFilterCubit>()),
        BlocProvider(create: (context) => AuthenticationBloc(di())),
      ],
      child: root,
    ),
  );
}

class App extends StatelessWidget {
  const App({super.key});

  static final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();
  static bool _hasInitialDelayPassed = false;
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => DateCubit()),
        BlocProvider(create: (context) => TodoBloc(di())),
        BlocProvider(create: (context) => FilteredTodosCubit()),
      ],
      child: BlocBuilder<ThemeCubit, ThemeMode>(
        buildWhen: (p, c) => p != c,
        builder: (_, themeMode) {
          return MaterialApp(
            title: 'Flutter Todo App',
            navigatorKey: navigatorKey,
            debugShowCheckedModeBanner: false,
            theme: ThemeConfig.lightTheme(),
            darkTheme: ThemeConfig.darkTheme(),
            themeMode: themeMode,
            home: const SplashScreen(),
            builder: (_, child) {
              return BlocListener<AuthenticationBloc, AuthenticationState>(
                listenWhen: (p, c) => c is Authenticated || c is UnAuthenticated,
                listener: (context, state) async {
                  // Apply the delay logic for splash screen
                  if (!_hasInitialDelayPassed) {
                    await Future.delayed(Durations.medium4);
                    _hasInitialDelayPassed = true;
                  }

                  if (!navigatorKey.currentContext!.mounted) return;

                  if (state is Authenticated) {
                    navigatorKey.currentState?.pushAndRemoveUntil(
                      MaterialPageRoute(builder: (_) => const HomeScreen()),
                      (route) => false,
                    );
                  } else if (state is UnAuthenticated) {
                    navigatorKey.currentState?.pushAndRemoveUntil(
                      MaterialPageRoute(builder: (_) => const AuthScreen()),
                      (route) => false,
                    );
                  }
                },
                child: child!,
              );
            },
          );
        },
      ),
    );
  }
}
