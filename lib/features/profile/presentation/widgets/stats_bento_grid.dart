import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/glass_container.dart';
import '../../domain/models/user_profile_model.dart';

class StatsBentoGrid extends StatelessWidget {
  final UserProfileModel profile;

  const StatsBentoGrid({
    super.key,
    required this.profile,
  });

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisSpacing: 12,
      mainAxisSpacing: 12,
      childAspectRatio: 1.5,
      children: [
        GlassContainer(
          padding: const EdgeInsets.all(16),
          borderRadius: 20,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Icon(Icons.schedule, color: AppColors.primary, size: 24),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('LISTENING TIME', style: AppTypography.labelSmall.copyWith(fontSize: 10, color: AppColors.textMuted)),
                  Text('${profile.listeningHours}h', style: AppTypography.headlineSmall.copyWith(fontWeight: FontWeight.bold, color: Colors.white)),
                ],
              ),
            ],
          ),
        ),
        GlassContainer(
          padding: const EdgeInsets.all(16),
          borderRadius: 20,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Icon(Icons.graphic_eq_rounded, color: AppColors.primary, size: 24),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('TOP GENRE', style: AppTypography.labelSmall.copyWith(fontSize: 10, color: AppColors.textMuted)),
                  Text(profile.topGenre, style: AppTypography.titleMedium.copyWith(fontWeight: FontWeight.bold, color: Colors.white)),
                ],
              ),
            ],
          ),
        ),
        GlassContainer(
          padding: const EdgeInsets.all(16),
          borderRadius: 20,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Icon(Icons.public_rounded, color: AppColors.primary, size: 24),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('GLOBAL RANK', style: AppTypography.labelSmall.copyWith(fontSize: 10, color: AppColors.textMuted)),
                  Text('#${profile.globalRank}', style: AppTypography.headlineSmall.copyWith(fontWeight: FontWeight.bold, color: Colors.white)),
                ],
              ),
            ],
          ),
        ),
        GlassContainer(
          padding: const EdgeInsets.all(16),
          borderRadius: 20,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Icon(Icons.library_music_rounded, color: AppColors.primary, size: 24),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('TRACKS PLAYED', style: AppTypography.labelSmall.copyWith(fontSize: 10, color: AppColors.textMuted)),
                  Text('${profile.totalTracksPlayed}', style: AppTypography.headlineSmall.copyWith(fontWeight: FontWeight.bold, color: Colors.white)),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}
