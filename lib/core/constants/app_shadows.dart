import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

abstract class AppShadows {
  // Neon Purple Bloom Halos
  static final List<BoxShadow> neonGlowSoft = [
    BoxShadow(
      color: AppColors.primary.withValues(alpha: 0.3),
      blurRadius: 20,
      spreadRadius: 2,
      offset: const Offset(0, 4),
    ),
  ];

  static final List<BoxShadow> neonGlowIntense = [
    BoxShadow(
      color: AppColors.primary.withValues(alpha: 0.6),
      blurRadius: 36,
      spreadRadius: 4,
      offset: const Offset(0, 4),
    ),
  ];

  // Glassmorphic Layer Elevations
  static final List<BoxShadow> glassSubtle = [
    BoxShadow(
      color: Colors.black.withValues(alpha: 0.4),
      blurRadius: 16,
      offset: const Offset(0, 4),
    ),
  ];
}
