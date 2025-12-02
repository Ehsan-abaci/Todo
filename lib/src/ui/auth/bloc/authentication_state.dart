part of 'authentication_bloc.dart';

sealed class AuthenticationState {
  const AuthenticationState();
}

final class AuthLoading extends AuthenticationState {}

final class UnAuthenticated extends AuthenticationState {}

final class Authenticated extends AuthenticationState {}

final class AuthenticationError extends AuthenticationState {
  final String message;

  const AuthenticationError({required this.message});
}
