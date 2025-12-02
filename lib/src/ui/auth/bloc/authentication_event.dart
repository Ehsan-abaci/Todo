part of 'authentication_bloc.dart';

sealed class AuthenticationEvent extends Equatable {
  const AuthenticationEvent();

  @override
  List<Object> get props => [];
}

class SignUpWithEmailPassword extends AuthenticationEvent {
  final String email;
  final String password;

  const SignUpWithEmailPassword({required this.email, required this.password});
}

class SignInWithEmailPassword extends AuthenticationEvent {
  final String email;
  final String password;

  const SignInWithEmailPassword({required this.email, required this.password});
}

class SignOut extends AuthenticationEvent {}

class AuthStatusChanged extends AuthenticationEvent {
  final Session? session;

  const AuthStatusChanged(this.session);
}
