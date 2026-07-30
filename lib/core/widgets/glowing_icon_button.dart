import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class GlowingIconButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  final double size;
  final double iconSize;
  final Color? iconColor;
  final Color? backgroundColor;
  final bool hasGlow;

  const GlowingIconButton({
    super.key,
    required this.icon,
    required this.onTap,
    this.size = 48.0,
    this.iconSize = 24.0,
    this.iconColor,
    this.backgroundColor,
    this.hasGlow = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: backgroundColor ?? AppColors.glassSurface,
        border: Border.all(
          color: AppColors.glassBorderLight,
          width: 1,
        ),
        boxShadow: hasGlow
            ? [
                BoxShadow(
                  color: AppColors.primary.withValues(alpha: 0.4),
                  blurRadius: 20,
                  spreadRadius: 2,
                ),
              ]
            : null,
      ),
      child: Material(
        color: Colors.transparent,
        shape: const CircleBorder(),
        child: IconButton(
          icon: Icon(
            icon,
            size: iconSize,
            color: iconColor ?? AppColors.textPrimary,
          ),
          onPressed: onTap,
          splashRadius: size / 2,
        ),
      ),
    );
  }
}
