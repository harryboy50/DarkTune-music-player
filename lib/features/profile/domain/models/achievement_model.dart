class AchievementModel {
  final String id;
  final String title;
  final String description;
  final String iconName;
  final bool isUnlocked;
  final double progress;

  const AchievementModel({
    required this.id,
    required this.title,
    required this.description,
    required this.iconName,
    this.isUnlocked = true,
    this.progress = 1.0,
  });
}
