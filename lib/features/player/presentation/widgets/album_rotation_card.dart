import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../../../core/widgets/glass_container.dart';
import 'audio_visualizer_widget.dart';

class AlbumRotationCard extends StatefulWidget {
  final String imageUrl;
  final bool isPlaying;

  const AlbumRotationCard({
    super.key,
    required this.imageUrl,
    required this.isPlaying,
  });

  @override
  State<AlbumRotationCard> createState() => _AlbumRotationCardState();
}

class _AlbumRotationCardState extends State<AlbumRotationCard> with SingleTickerProviderStateMixin {
  late AnimationController _rotationController;
  bool _isHovered = false;

  @override
  void initState() {
    super.initState();
    _rotationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 20),
    );

    if (widget.isPlaying) {
      _rotationController.repeat();
    }
  }

  @override
  void didUpdateWidget(covariant AlbumRotationCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isPlaying != oldWidget.isPlaying) {
      if (widget.isPlaying) {
        _rotationController.repeat();
      } else {
        _rotationController.stop();
      }
    }
  }

  @override
  void dispose() {
    _rotationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: Center(
        child: AnimatedBuilder(
          animation: _rotationController,
          builder: (context, child) {
            return Transform.rotate(
              angle: _rotationController.value * 2 * math.pi,
              child: child,
            );
          },
          child: GlassContainer(
            padding: const EdgeInsets.all(8),
            borderRadius: 32,
            hasGlow: true,
            width: 280,
            height: 280,
            child: Stack(
              alignment: Alignment.center,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(24),
                  child: CachedNetworkImage(
                    imageUrl: widget.imageUrl,
                    width: 264,
                    height: 264,
                    fit: BoxFit.cover,
                  ),
                ),
                if (_isHovered)
                  Container(
                    width: 264,
                    height: 264,
                    decoration: BoxDecoration(
                      color: Colors.black.withValues(alpha: 0.4),
                      borderRadius: BorderRadius.circular(24),
                    ),
                    child: AudioVisualizerWidget(isPlaying: widget.isPlaying),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
