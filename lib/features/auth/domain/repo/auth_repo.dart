import '../entities/user_entity.dart';

abstract class AuthRepository {
  Future<UserEntity> signUp({
    required String email,
    required String password,
    required String name,
  });

  Future<UserEntity> login({
    required String email,
    required String password,
  });

  Future<void> logout();


  Future<void> changePassword({
    required String currentPassword,
    required String newPassword,
  });

  UserEntity? getCurrentUser();
}