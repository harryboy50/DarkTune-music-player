import '../../domain/models/user_entity.dart';

abstract class AuthLocalDataSource {
  Future<void> cacheUser(UserEntity user);
  Future<UserEntity?> getCachedUser();
  Future<void> clearCache();
}

class MemoryAuthLocalDataSource implements AuthLocalDataSource {
  UserEntity? _cachedUser;

  @override
  Future<void> cacheUser(UserEntity user) async {
    _cachedUser = user;
  }

  @override
  Future<UserEntity?> getCachedUser() async {
    return _cachedUser;
  }

  @override
  Future<void> clearCache() async {
    _cachedUser = null;
  }
}
