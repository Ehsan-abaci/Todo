import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:todo/src/core/exception/error_handler.dart';
import 'package:todo/src/core/exception/result.dart';

class AuthService {
  final SupabaseClient _supabase;

  const AuthService(this._supabase);

  Stream<AuthState> get onAuthStateChange {
    return _supabase.auth.onAuthStateChange;
  }

  // Sign in with email and password
  Future<Result<AuthResponse>> signInWithEmailPassword(String email, String password) async {
    try {
      final response = await _supabase.auth.signInWithPassword(email: email, password: password);
      return Result.success(response);
    } on AuthApiException catch (e) {
      return Result.error(AppException(message: e.message));
    }
  }

  // Sign up with email and password
  Future<Result<AuthResponse>> signUpWithEmailPassword(String email, String password) async {
    try {
      final response = await _supabase.auth.signUp(email: email, password: password);
      return Result.success(response);
    } on AuthApiException catch (e) {
      return Result.error(AppException(message: e.message));
    }
  }

  Future<void> signOut() => _supabase.auth.signOut();
}
