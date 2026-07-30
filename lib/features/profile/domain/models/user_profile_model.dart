class UserProfileModel {
  final String id;
  final String name;
  final String handle;
  final String avatarUrl;
  final bool isPremium;
  final int listeningHours;
  final String topGenre;
  final int globalRank;
  final int totalTracksPlayed;

  const UserProfileModel({
    required this.id,
    required this.name,
    required this.handle,
    required this.avatarUrl,
    this.isPremium = true,
    required this.listeningHours,
    required this.topGenre,
    required this.globalRank,
    required this.totalTracksPlayed,
  });
}
