import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/glass_container.dart';

class SleepTimerBottomSheet extends StatelessWidget {
  final int? currentMinutes;
  final Function(int?) onSelect;

  const SleepTimerBottomSheet({
    super.key,
    required this.currentMinutes,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    final options = [
      {'label': '15 minutes', 'val': 15},
      {'label': '30 minutes', 'val': 30},
      {'label': '45 minutes', 'val': 45},
      {'label': '60 minutes', 'val': 60},
      {'label': 'Turn Off Timer', 'val': null},
    ];

    return GlassContainer(
      padding: const EdgeInsets.all(24),
      borderRadius: 28,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Sleep Timer',
                style: AppTypography.headlineSmall.copyWith(fontWeight: FontWeight.bold),
              ),
              const Icon(Icons.timer_outlined, color: AppColors.primary),
            ],
          ),
          const SizedBox(height: 16),
          ...options.map((opt) {
            final isSelected = currentMinutes == opt['val'];
            return ListTile(
              title: Text(
                opt['label'] as String,
                style: AppTypography.titleMedium.copyWith(
                  color: isSelected ? AppColors.primaryNeon : AppColors.textPrimary,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                ),
              ),
              trailing: isSelected ? const Icon(Icons.check_rounded, color: AppColors.primary) : null,
              onTap: () {
                onSelect(opt['val'] as int?);
                Navigator.of(context).pop();
              },
            );
          }),
        ],
      ),
    );
  }
}
