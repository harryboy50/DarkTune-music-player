import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../domain/models/lyrics_mode.dart';
import '../providers/lyrics_provider.dart';

class LyricsControlsBar extends ConsumerWidget {
  const LyricsControlsBar({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final lyricsState = ref.watch(lyricsProvider);

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          // Mode Chips
          ...LyricsMode.values.map((mode) {
            final isSelected = lyricsState.mode == mode;
            return Padding(
              padding: const EdgeInsets.only(right: 8),
              child: ChoiceChip(
                selected: isSelected,
                label: Text(
                  mode.label,
                  style: AppTypography.labelSmall.copyWith(
                    color: isSelected ? Colors.white : AppColors.textSecondary,
                    fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                  ),
                ),
                selectedColor: AppColors.primary,
                backgroundColor: AppColors.glassSurface,
                side: BorderSide(
                  color: isSelected ? AppColors.primary : AppColors.glassBorderLight,
                ),
                onSelected: (_) {
                  ref.read(lyricsProvider.notifier).setMode(mode);
                },
              ),
            );
          }),

          // Font Size Adjuster Trigger
          const SizedBox(width: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            decoration: BoxDecoration(
              color: AppColors.glassSurface,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppColors.glassBorderLight),
            ),
            child: Row(
              children: [
                IconButton(
                  icon: const Icon(Icons.format_size, size: 16, color: AppColors.textMuted),
                  onPressed: () {
                    ref.read(lyricsProvider.notifier).setFontSize(18.0);
                  },
                ),
                IconButton(
                  icon: const Icon(Icons.format_size, size: 22, color: AppColors.primary),
                  onPressed: () {
                    ref.read(lyricsProvider.notifier).setFontSize(26.0);
                  },
                ),
                IconButton(
                  icon: const Icon(Icons.format_size, size: 28, color: Colors.white),
                  onPressed: () {
                    ref.read(lyricsProvider.notifier).setFontSize(34.0);
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
