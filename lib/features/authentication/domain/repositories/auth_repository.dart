import '../models/user_entity.dart';

abstract class AuthRepository {
  Future<UserEntity?> getCurrentUser();
  Future<UserEntity> loginWithEmail(String email, String password);
  Future<UserEntity> registerWithEmail(String name, String email, String password);
  Future<UserEntity> loginWithGoogle();
  Future<UserEntity> loginWithApple();
  Future<UserEntity> loginWithPhone(String phoneNumber);
  Future<UserEntity> loginAsGuest();
  Future<void> sendPasswordResetEmail(String email);
  Future<void> logout();
}
