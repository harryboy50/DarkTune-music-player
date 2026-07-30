import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/models/user_profile_model.dart';
import '../../domain/models/achievement_model.dart';
import '../../domain/repositories/profile_repository.dart';
import '../../data/datasources/profile_remote_datasource.dart';
import '../../data/repositories/profile_repository_impl.dart';

class ProfileState {
  final UserProfileModel? profile;
  final List<AchievementModel> achievements;
  final bool isLoading;

  const ProfileState({
    this.profile,
    this.achievements = const [],
    this.isLoading = false,
  });

  ProfileState copyWith({
    UserProfileModel? profile,
    List<AchievementModel>? achievements,
    bool? isLoading,
  }) {
    return ProfileState(
      profile: profile ?? this.profile,
      achievements: achievements ?? this.achievements,
      isLoading: isLoading ?? this.isLoading,
    );
  }
}

class ProfileNotifier extends StateNotifier<ProfileState> {
  final ProfileRepository _repository;

  ProfileNotifier(this._repository) : super(const ProfileState()) {
    loadProfile();
  }

  Future<void> loadProfile() async {
    state = state.copyWith(isLoading: true);
    final user = await _repository.getUserProfile();
    final achievements = await _repository.getAchievements();

    state = state.copyWith(
      profile: user,
      achievements: achievements,
      isLoading: false,
    );
  }
}

final profileRepositoryProvider = Provider<ProfileRepository>((ref) {
  return ProfileRepositoryImpl(remoteDataSource: FakeProfileRemoteDataSource());
});

final profileProvider = StateNotifierProvider<ProfileNotifier, ProfileState>((ref) {
  final repo = ref.watch(profileRepositoryProvider);
  return ProfileNotifier(repo);
});
