import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/glass_container.dart';

class AIMixHeroCard extends StatefulWidget {
  final VoidCallback onPlayPressed;

  const AIMixHeroCard({
    super.key,
    required this.onPlayPressed,
  });

  @override
  State<AIMixHeroCard> createState() => _AIMixHeroCardState();
}

class _AIMixHeroCardState extends State<AIMixHeroCard> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: GlassContainer(
        padding: const EdgeInsets.all(24),
        borderRadius: 24,
        hasGlow: true,
        child: Stack(
          children: [
            // Decorative background ambient glow circle
            Positioned(
              top: -40,
              right: -40,
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 500),
                width: 180,
                height: 180,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.primary.withValues(alpha: _isHovered ? 0.4 : 0.2),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.primary.withValues(alpha: _isHovered ? 0.5 : 0.25),
                      blurRadius: 80,
                      spreadRadius: 20,
                    )
                  ],
                ),
              ),
            ),

            LayoutBuilder(
              builder: (context, constraints) {
                final isWide = constraints.maxWidth > 600;
                return Flex(
                  direction: isWide ? Axis.horizontal : Axis.vertical,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    // Generative AI Mix Artwork Card
                    Stack(
                      alignment: Alignment.center,
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(16),
                          child: CachedNetworkImage(
                            imageUrl: 'https://images.unsplash.com/photo-1614613535308-eb5fbd3d2c17?w=600&q=80',
                            width: isWide ? 160 : double.infinity,
                            height: 160,
                            fit: BoxFit.cover,
                          ),
                        ),
                        // Play Button Overlay on Hover/Touch
                        Container(
                          width: 56,
                          height: 56,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            gradient: AppColors.primaryGradient,
                            boxShadow: [
                              BoxShadow(
                                color: AppColors.primary.withValues(alpha: 0.6),
                                blurRadius: 30,
                                spreadRadius: 2,
                              ),
                            ],
                          ),
                          child: IconButton(
                            icon: const Icon(Icons.play_arrow_rounded, color: Colors.white, size: 32),
                            onPressed: widget.onPlayPressed,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(width: isWide ? 24 : 0, height: isWide ? 0 : 20),

                    // AI Mix Descriptions
                    Expanded(
                      flex: isWide ? 1 : 0,
                      child: Column(
                        crossAxisAlignment: isWide ? CrossAxisAlignment.start : CrossAxisAlignment.center,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                            decoration: BoxDecoration(
                              color: AppColors.primary.withValues(alpha: 0.2),
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(color: AppColors.primary.withValues(alpha: 0.3)),
                            ),
                            child: Text(
                              'Curated For You',
                              style: AppTypography.labelSmall.copyWith(
                                color: AppColors.primaryNeon,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          const SizedBox(height: 12),
                          Text(
                            'AI Daily Mix',
                            textAlign: isWide ? TextAlign.left : TextAlign.center,
                            style: AppTypography.displayLarge.copyWith(
                              fontSize: 32,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'A seamlessly blended journey of synthwave, dark techno, and ambient beats, tailored precisely to your nocturnal rhythm.',
                            textAlign: isWide ? TextAlign.left : TextAlign.center,
                            style: AppTypography.bodyLarge.copyWith(color: AppColors.textSecondary),
                          ),
                        ],
                      ),
                    ),
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
