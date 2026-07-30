import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/glass_container.dart';

class CollaborativeInviteSheet extends StatelessWidget {
  final String playlistTitle;

  const CollaborativeInviteSheet({
    super.key,
    required this.playlistTitle,
  });

  @override
  Widget build(BuildContext context) {
    return GlassContainer(
      padding: const EdgeInsets.all(24),
      borderRadius: 28,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.primary.withValues(alpha: 0.2),
            ),
            child: const Icon(Icons.group_add_rounded, color: AppColors.primaryNeon, size: 36),
          ),
          const SizedBox(height: 16),
          Text(
            'Collaborative Playlist',
            style: AppTypography.headlineSmall.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Text(
            'Invite friends to add and reorder tracks in "$playlistTitle".',
            textAlign: TextAlign.center,
            style: AppTypography.bodySmall,
          ),
          const SizedBox(height: 24),
          GlassContainer(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            borderRadius: 16,
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    'https://darktune.app/playlist/invite/collab_98324',
                    overflow: TextOverflow.ellipsis,
                    style: AppTypography.labelSmall.copyWith(color: AppColors.primaryNeon),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.copy_rounded, color: Colors.white, size: 20),
                  onPressed: () => Navigator.of(context).pop(),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }
}
