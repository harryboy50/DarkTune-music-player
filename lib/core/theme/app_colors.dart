import 'package:flutter/material.dart';

abstract class AppColors {
  // Base Void & Surface Colors
  static const Color voidBlack = Color(0xFF000000);
  static const Color surface = Color(0xFF121414);
  static const Color surfaceDim = Color(0xFF121414);
  static const Color surfaceBright = Color(0xFF37393A);
  
  static const Color surfaceContainerLowest = Color(0xFF0C0F0F);
  static const Color surfaceContainerLow = Color(0xFF1A1C1C);
  static const Color surfaceContainer = Color(0xFF1E2020);
  static const Color surfaceContainerHigh = Color(0xFF282A2B);
  static const Color surfaceContainerHighest = Color(0xFF333535);

  // Primary Neon Brand Colors
  static const Color primary = Color(0xFFA855F7); // Energetic Purple Core
  static const Color primaryNeon = Color(0xFFDDB7FF); // Bright Purple Tint
  static const Color onPrimary = Color(0xFF490080);
  static const Color primaryContainer = Color(0xFFB76DFF);
  static const Color onPrimaryContainer = Color(0xFF400071);

  // Secondary Lavender & Accents
  static const Color secondary = Color(0xFFD8B4FE);
  static const Color onSecondary = Color(0xFF3F2160);
  static const Color secondaryContainer = Color(0xFF573878);
  static const Color onSecondaryContainer = Color(0xFFCAA6EF);

  // Tertiary Studio Grey
  static const Color tertiary = Color(0xFFC8C6C5);
  static const Color onTertiary = Color(0xFF313030);
  static const Color tertiaryContainer = Color(0xFF929090);

  // Status & Notifications
  static const Color error = Color(0xFFFFB4AB);
  static const Color onError = Color(0xFF690005);
  static const Color success = Color(0xFF22C55E);

  // Typography Text Colors
  static const Color textPrimary = Color(0xFFFFFFFF);
  static const Color textSecondary = Color(0xB3FFFFFF); // 70% opacity white
  static const Color textMuted = Color(0x66FFFFFF); // 40% opacity white
  static const Color textPurple = Color(0xFFCFC2D6);
  static const Color onSurface = Color(0xFFE2E2E2);

  // Glassmorphism Effects & Borders
  static const Color glassSurface = Color(0x99121212); // 60% opacity dark glass
  static const Color glassBorderLight = Color(0x33FFFFFF); // 20% opacity white border
  static const Color glassBorderDark = Color(0x0DFFFFFF); // 5% opacity white border
  static const Color neonGlow = Color(0x4DA855F7); // Neon purple glow halo

  // Gradients
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [Color(0xFFA855F7), Color(0xFFD8B4FE)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient glassBorderGradient = LinearGradient(
    colors: [Color(0x33FFFFFF), Color(0x0DFFFFFF)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient darkOverlayGradient = LinearGradient(
    colors: [Colors.transparent, Color(0xCC000000), Color(0xFF000000)],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );
}
