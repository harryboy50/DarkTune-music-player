import '../../domain/models/user_profile_model.dart';
import '../../domain/models/achievement_model.dart';

abstract class ProfileRemoteDataSource {
  Future<UserProfileModel> fetchUserProfile();
  Future<List<AchievementModel>> fetchAchievements();
}

class FakeProfileRemoteDataSource implements ProfileRemoteDataSource {
  @override
  Future<UserProfileModel> fetchUserProfile() async {
    await Future.delayed(const Duration(milliseconds: 200));
    return const UserProfileModel(
      id: 'u1',
      name: "Alex 'Nocturnal' Reed",
      handle: '@nocturnal_beats',
      avatarUrl: 'https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=500&q=80',
      isPremium: true,
      listeningHours: 42,
      topGenre: 'Synthwave',
      globalRank: 124,
      totalTracksPlayed: 1420,
    );
  }

  @override
  Future<List<AchievementModel>> fetchAchievements() async {
    await Future.delayed(const Duration(milliseconds: 200));
    return const [
      AchievementModel(
        id: 'a1',
        title: 'Night Owl',
        description: 'Streamed music past 2 AM for 7 consecutive days',
        iconName: 'nightlight_round',
        isUnlocked: true,
      ),
      AchievementModel(
        id: 'a2',
        title: 'FLAC Audiophile',
        description: 'Streamed 100+ hours in 24-bit Lossless quality',
        iconName: 'high_quality',
        isUnlocked: true,
      ),
      AchievementModel(
        id: 'a3',
        title: 'Synthwave Pioneer',
        description: 'Explored 50+ synthwave playlists',
        iconName: 'album',
        isUnlocked: true,
      ),
    ];
  }
}
