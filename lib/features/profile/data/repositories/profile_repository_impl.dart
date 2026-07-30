import '../../domain/models/user_profile_model.dart';
import '../../domain/models/achievement_model.dart';
import '../../domain/repositories/profile_repository.dart';
import '../datasources/profile_remote_datasource.dart';

class ProfileRepositoryImpl implements ProfileRepository {
  final ProfileRemoteDataSource remoteDataSource;

  ProfileRepositoryImpl({required this.remoteDataSource});

  @override
  Future<UserProfileModel> getUserProfile() async {
    return await remoteDataSource.fetchUserProfile();
  }

  @override
  Future<List<AchievementModel>> getAchievements() async {
    return await remoteDataSource.fetchAchievements();
  }
}
