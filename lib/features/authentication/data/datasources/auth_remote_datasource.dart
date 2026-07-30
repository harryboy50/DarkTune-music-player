import '../../domain/models/user_entity.dart';

abstract class AuthRemoteDataSource {
  Future<UserEntity> loginWithEmail(String email, String password);
  Future<UserEntity> registerWithEmail(String name, String email, String password);
  Future<UserEntity> loginWithGoogle();
  Future<UserEntity> loginWithApple();
  Future<UserEntity> loginWithPhone(String phoneNumber);
  Future<void> sendPasswordResetEmail(String email);
}

class MockAuthRemoteDataSource implements AuthRemoteDataSource {
  @override
  Future<UserEntity> loginWithEmail(String email, String password) async {
    await Future.delayed(const Duration(milliseconds: 600));
    return UserEntity(
      id: 'usr_101',
      email: email,
      displayName: 'Elena Vance',
      avatarUrl: 'https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=300&q=80',
    );
  }

  @override
  Future<UserEntity> registerWithEmail(String name, String email, String password) async {
    await Future.delayed(const Duration(milliseconds: 800));
    return UserEntity(
      id: 'usr_102',
      email: email,
      displayName: name,
    );
  }

  @override
  Future<UserEntity> loginWithGoogle() async {
    await Future.delayed(const Duration(milliseconds: 700));
    return const UserEntity(
      id: 'usr_google_1',
      email: 'google.user@darktune.app',
      displayName: 'Google User',
    );
  }

  @override
  Future<UserEntity> loginWithApple() async {
    await Future.delayed(const Duration(milliseconds: 700));
    return const UserEntity(
      id: 'usr_apple_1',
      email: 'apple.user@darktune.app',
      displayName: 'Apple User',
    );
  }

  @override
  Future<UserEntity> loginWithPhone(String phoneNumber) async {
    await Future.delayed(const Duration(milliseconds: 700));
    return UserEntity(
      id: 'usr_phone_1',
      email: '$phoneNumber@darktune.app',
      displayName: 'Phone Member',
    );
  }

  @override
  Future<void> sendPasswordResetEmail(String email) async {
    await Future.delayed(const Duration(milliseconds: 500));
  }
}
