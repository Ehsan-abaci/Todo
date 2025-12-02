import 'package:bloc/bloc.dart';

part 'auth_mode_state.dart';

class AuthModeCubit extends Cubit<AuthMode> {
  AuthModeCubit() : super(AuthMode.signIn);

  void setSignIn() => emit(AuthMode.signIn);
  void setSignUp() => emit(AuthMode.signUp);
}
