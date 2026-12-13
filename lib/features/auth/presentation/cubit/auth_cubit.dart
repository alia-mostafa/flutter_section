import 'auth_state.dart';
import 'package:injectable/injectable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:graduation_project/features/auth/domain/usecases/login_usecase.dart';
import 'package:graduation_project/features/auth/domain/usecases/logout_usecase.dart';
import 'package:graduation_project/features/auth/domain/usecases/sign_up_use_case.dart';
import 'package:graduation_project/features/auth/domain/usecases/change_password_usecase.dart';






@injectable
class AuthCubit extends Cubit<AuthState> {
  final LoginUseCase loginUseCase;
  final SignUpUseCase signUpUseCase;
  final LogoutUseCase logoutUseCase;
  final ChangePasswordUseCase changePasswordUseCase;

  AuthCubit(
    this.loginUseCase,
    this.signUpUseCase,
    this.logoutUseCase,
    this.changePasswordUseCase,
  ) : super(const AuthState.initial());

  Future<void> login({
    required String email,
    required String password,
  }) async {
    emit(const AuthState.loading());

    try {
      final user = await loginUseCase(
        email: email,
        password: password,
      );

      emit(AuthState.authenticated(user));
    } catch (e) {
      emit(AuthState.error(e.toString()));
    }
  }

  Future<void> signUp({
    required String email,
    required String password,
  }) async {
    emit(const AuthState.loading());

    try {
      final user = await signUpUseCase(
        email: email,
        password: password,
      );

      emit(AuthState.authenticated(user));
    } catch (e) {
      emit(AuthState.error(e.toString()));
    }
  }

  Future<void> logout() async {
    emit(const AuthState.loading());

    try {
      await logoutUseCase();

      emit(const AuthState.unauthenticated());
    } catch (e) {
      emit(AuthState.error(e.toString()));
    }
  }
  Future<void> changePassword({
  required String currentPassword,
  required String newPassword,
}) async {
  emit(const AuthState.loading());

  try {
    await changePasswordUseCase(
      currentPassword: currentPassword,
      newPassword: newPassword,
    );

    emit(const AuthState.passwordChanged());
  } on FirebaseAuthException catch (e) {
    String message;

    switch (e.code) {
      case 'wrong-password':
      case 'invalid-credential':
        message = 'Current password is incorrect';
        break;

      case 'weak-password':
        message = 'New password is too weak';
        break;

      case 'requires-recent-login':
        message = 'Please login again and try again';
        break;

      default:
        message = e.message ?? 'Failed to change password';
    }

    emit(AuthState.error(message));
  } catch (e) {
    emit(
      const AuthState.error(
        'Something went wrong. Please try again.',
      ),
    );
  }
}
}