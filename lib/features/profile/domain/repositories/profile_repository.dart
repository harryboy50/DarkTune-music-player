import '../models/user_profile_model.dart';
import '../models/achievement_model.dart';

abstract class ProfileRepository {
  Future<UserProfileModel> getUserProfile();
  Future<List<AchievementModel>> getAchievements();
}
