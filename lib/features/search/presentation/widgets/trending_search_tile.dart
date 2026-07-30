import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/glass_container.dart';
import '../../domain/models/trending_search_model.dart';

class TrendingSearchTile extends StatelessWidget {
  final TrendingSearchModel item;
  final VoidCallback onTap;

  const TrendingSearchTile({
    super.key,
    required this.item,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GlassContainer(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
      borderRadius: 16,
      onTap: onTap,
      child: Row(
        children: [
          // Rank Badge Number
          SizedBox(
            width: 32,
            child: Text(
              '${item.rank}',
              style: AppTypography.headlineSmall.copyWith(
                color: AppColors.primaryNeon,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
          const SizedBox(width: 16),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.title,
                  style: AppTypography.titleMedium.copyWith(fontWeight: FontWeight.bold),
                ),
                Text(
                  item.category,
                  style: AppTypography.labelSmall.copyWith(color: AppColors.textMuted),
                ),
              ],
            ),
          ),

          const Icon(Icons.arrow_forward_ios_rounded, size: 16, color: AppColors.textMuted),
        ],
      ),
    );
  }
}
