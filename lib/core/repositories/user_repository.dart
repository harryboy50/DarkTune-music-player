import '../../features/authentication/domain/models/user_entity.dart';

abstract class UserRepository {
  Future<UserEntity?> getCurrentUser();
  Future<void> updateProfile(UserEntity user);
  Future<void> logout();
}
