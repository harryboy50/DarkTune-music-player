import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/glass_container.dart';
import '../../domain/models/achievement_model.dart';

class AchievementsList extends StatelessWidget {
  final List<AchievementModel> achievements;

  const AchievementsList({
    super.key,
    required this.achievements,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: achievements.map((achievement) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: GlassContainer(
            padding: const EdgeInsets.all(16),
            borderRadius: 18,
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.primary.withValues(alpha: 0.2),
                    border: Border.all(color: AppColors.primary),
                  ),
                  child: const Icon(Icons.workspace_premium_rounded, color: AppColors.primaryNeon, size: 24),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        achievement.title,
                        style: AppTypography.titleMedium.copyWith(fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        achievement.description,
                        style: AppTypography.bodySmall,
                      ),
                    ],
                  ),
                ),
                const Icon(Icons.check_circle_rounded, color: Colors.greenAccent, size: 22),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }
}
