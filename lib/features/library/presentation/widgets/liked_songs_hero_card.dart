import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';

class LikedSongsHeroCard extends StatefulWidget {
  final int count;
  final VoidCallback onPlayPressed;

  const LikedSongsHeroCard({
    super.key,
    required this.count,
    required this.onPlayPressed,
  });

  @override
  State<LikedSongsHeroCard> createState() => _LikedSongsHeroCardState();
}

class _LikedSongsHeroCardState extends State<LikedSongsHeroCard> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: Container(
        width: double.infinity,
        height: 180,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          gradient: AppColors.primaryGradient,
          boxShadow: [
            BoxShadow(
              color: AppColors.primary.withValues(alpha: 0.4),
              blurRadius: 32,
              spreadRadius: 2,
              offset: const Offset(0, 4),
            )
          ],
        ),
        child: Stack(
          children: [
            Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.favorite_rounded, color: Colors.white, size: 28),
                      const SizedBox(width: 8),
                      Text(
                        'PLAYLIST',
                        style: AppTypography.labelSmall.copyWith(
                          color: Colors.white70,
                          letterSpacing: 2.0,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Liked Songs',
                    style: AppTypography.headlineLarge.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${widget.count} tracks saved',
                    style: AppTypography.titleMedium.copyWith(color: Colors.white70),
                  ),
                ],
              ),
            ),
            Positioned(
              bottom: 20,
              right: 20,
              child: AnimatedScale(
                scale: _isHovered ? 1.1 : 1.0,
                duration: const Duration(milliseconds: 200),
                child: Container(
                  width: 56,
                  height: 56,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black38,
                        blurRadius: 16,
                      )
                    ],
                  ),
                  child: IconButton(
                    icon: const Icon(Icons.play_arrow_rounded, color: AppColors.primary, size: 36),
                    onPressed: widget.onPlayPressed,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
