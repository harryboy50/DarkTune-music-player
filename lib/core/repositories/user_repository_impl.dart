import '../../features/authentication/domain/models/user_entity.dart';
import 'user_repository.dart';

class UserRepositoryImpl implements UserRepository {
  UserEntity? _currentUser = const UserEntity(
    id: 'usr_1',
    email: 'nocturnal@darktune.app',
    displayName: "Alex 'Nocturnal' Reed",
    avatarUrl: 'https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=500&q=80',
    isPremium: true,
  );

  @override
  Future<UserEntity?> getCurrentUser() async {
    await Future.delayed(const Duration(milliseconds: 150));
    return _currentUser;
  }

  @override
  Future<void> updateProfile(UserEntity user) async {
    await Future.delayed(const Duration(milliseconds: 150));
    _currentUser = user;
  }

  @override
  Future<void> logout() async {
    await Future.delayed(const Duration(milliseconds: 150));
    _currentUser = null;
  }
}
