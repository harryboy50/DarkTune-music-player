import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/glass_container.dart';
import '../../domain/models/equalizer_preset.dart';
import '../providers/settings_provider.dart';

class EqualizerWidget extends ConsumerWidget {
  const EqualizerWidget({super.key});

  static const _frequencies = ['31Hz', '63Hz', '125Hz', '250Hz', '500Hz', '1kHz', '2kHz', '4kHz', '8kHz', '16kHz'];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(settingsProvider);

    return GlassContainer(
      padding: const EdgeInsets.all(20),
      borderRadius: 24,
      hasGlow: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  const Icon(Icons.graphic_eq_rounded, color: AppColors.primary, size: 24),
                  const SizedBox(width: 8),
                  Text(
                    '10-Band Audio Equalizer',
                    style: AppTypography.titleMedium.copyWith(fontWeight: FontWeight.bold),
                  ),
                ],
              ),
              GlassContainer(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                borderRadius: 12,
                child: Text(
                  settings.eqPreset.label.toUpperCase(),
                  style: AppTypography.labelSmall.copyWith(color: AppColors.primaryNeon, fontSize: 10),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Preset Chips Horizontal List
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: EqualizerPreset.values.map((preset) {
                final isSelected = settings.eqPreset == preset;
                return Padding(
                  padding: const EdgeInsets.only(right: 6),
                  child: ChoiceChip(
                    selected: isSelected,
                    label: Text(
                      preset.label,
                      style: AppTypography.labelSmall.copyWith(
                        fontSize: 10,
                        color: isSelected ? Colors.white : AppColors.textSecondary,
                        fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                      ),
                    ),
                    selectedColor: AppColors.primary,
                    backgroundColor: AppColors.glassSurface,
                    onSelected: (_) {
                      ref.read(settingsProvider.notifier).setEqPreset(preset);
                    },
                  ),
                );
              }).toList(),
            ),
          ),
          const SizedBox(height: 24),

          // 10 Frequency Sliders Row
          SizedBox(
            height: 180,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: List.generate(10, (index) {
                final gain = settings.eqBands[index];
                return Column(
                  children: [
                    Expanded(
                      child: RotatedBox(
                        quarterTurns: 3,
                        child: SliderTheme(
                          data: SliderThemeData(
                            trackHeight: 3,
                            activeTrackColor: AppColors.primary,
                            inactiveTrackColor: AppColors.glassBorderLight,
                            thumbColor: Colors.white,
                            thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 5),
                          ),
                          child: Slider(
                            min: -12.0,
                            max: 12.0,
                            value: gain.clamp(-12.0, 12.0),
                            onChanged: (val) {
                              ref.read(settingsProvider.notifier).updateBandGain(index, val);
                            },
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      _frequencies[index],
                      style: AppTypography.labelSmall.copyWith(fontSize: 8, color: AppColors.textMuted),
                    ),
                  ],
                );
              }),
            ),
          ),
        ],
      ),
    );
  }
}
