import '../../domain/models/user_entity.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_remote_datasource.dart';
import '../datasources/auth_local_datasource.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;
  final AuthLocalDataSource localDataSource;

  AuthRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
  });

  @override
  Future<UserEntity?> getCurrentUser() async {
    return await localDataSource.getCachedUser();
  }

  @override
  Future<UserEntity> loginWithEmail(String email, String password) async {
    final user = await remoteDataSource.loginWithEmail(email, password);
    await localDataSource.cacheUser(user);
    return user;
  }

  @override
  Future<UserEntity> registerWithEmail(String name, String email, String password) async {
    final user = await remoteDataSource.registerWithEmail(name, email, password);
    await localDataSource.cacheUser(user);
    return user;
  }

  @override
  Future<UserEntity> loginWithGoogle() async {
    final user = await remoteDataSource.loginWithGoogle();
    await localDataSource.cacheUser(user);
    return user;
  }

  @override
  Future<UserEntity> loginWithApple() async {
    final user = await remoteDataSource.loginWithApple();
    await localDataSource.cacheUser(user);
    return user;
  }

  @override
  Future<UserEntity> loginWithPhone(String phoneNumber) async {
    final user = await remoteDataSource.loginWithPhone(phoneNumber);
    await localDataSource.cacheUser(user);
    return user;
  }

  @override
  Future<UserEntity> loginAsGuest() async {
    final guest = UserEntity.guest();
    await localDataSource.cacheUser(guest);
    return guest;
  }

  @override
  Future<void> sendPasswordResetEmail(String email) async {
    await remoteDataSource.sendPasswordResetEmail(email);
  }

  @override
  Future<void> logout() async {
    await localDataSource.clearCache();
  }
}
