import 'dart:async';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:supabase_flutter/supabase_flutter.dart' show AuthState, Session;
import 'package:todo/src/data/auth/auth_service.dart';

part 'authentication_event.dart';
part 'authentication_state.dart';

class AuthenticationBloc extends Bloc<AuthenticationEvent, AuthenticationState> {
  final AuthService authService;

  StreamSubscription<AuthState>? _authSubscription;

  AuthenticationBloc(this.authService) : super(UnAuthenticated()) {
    _authSubscription?.cancel();
    // Listen to stream and add event
    _authSubscription = authService.onAuthStateChange.listen((state) {
      add(AuthStatusChanged(state.session));
    });

    // Handle auth change event
    on<AuthStatusChanged>(_onAuthStatusChanged);
    on<SignInWithEmailPassword>(_onSignInWithEmailPassword);
    on<SignUpWithEmailPassword>(_onSignUpWithEmailPassword);
    on<SignOut>(_onSignOut);
  }

  FutureOr<void> _onAuthStatusChanged(AuthStatusChanged event, Emitter<AuthenticationState> emit) {
    if (event.session != null) {
      emit(Authenticated());
    } else {
      emit(UnAuthenticated());
    }
  }

  FutureOr<void> _onSignInWithEmailPassword(
    SignInWithEmailPassword event,
    Emitter<AuthenticationState> emit,
  ) async {
    emit(AuthLoading());
    final result = await authService.signInWithEmailPassword(event.email, event.password);
    result.fold((_) {}, (error) => emit(AuthenticationError(message: error.message)));
  }

  FutureOr<void> _onSignUpWithEmailPassword(
    SignUpWithEmailPassword event,
    Emitter<AuthenticationState> emit,
  ) async {
    emit(AuthLoading());
    final result = await authService.signUpWithEmailPassword(event.email, event.password);
    result.fold((_) {}, (error) => emit(AuthenticationError(message: error.message)));
  }

  @override
  Future<void> close() {
    _authSubscription?.cancel();
    return super.close();
  }

  FutureOr<void> _onSignOut(SignOut event, Emitter<AuthenticationState> emit) =>
      authService.signOut();
}
