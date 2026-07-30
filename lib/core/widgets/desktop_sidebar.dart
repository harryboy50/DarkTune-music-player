import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_typography.dart';
import 'glass_container.dart';

class DesktopSidebar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onSelectTab;

  const DesktopSidebar({
    super.key,
    required this.currentIndex,
    required this.onSelectTab,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 260,
      decoration: const BoxDecoration(
        color: AppColors.surfaceContainerLowest,
        border: Border(
          right: BorderSide(color: AppColors.glassBorderDark, width: 1),
        ),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Logo & Branding
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  gradient: AppColors.primaryGradient,
                ),
                child: const Icon(Icons.music_note_rounded, color: Colors.white, size: 24),
              ),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('DarkTune', style: AppTypography.titleLarge.copyWith(fontWeight: FontWeight.bold)),
                  Text('Feel Every Beat.', style: AppTypography.labelSmall.copyWith(color: AppColors.textMuted, fontSize: 10)),
                ],
              ),
            ],
          ),
          const SizedBox(height: 36),

          // Navigation Links List
          _NavItem(
            icon: Icons.home_filled,
            label: 'Home',
            isSelected: currentIndex == 0,
            onTap: () => onSelectTab(0),
          ),
          _NavItem(
            icon: Icons.search_rounded,
            label: 'Search',
            isSelected: currentIndex == 1,
            onTap: () => onSelectTab(1),
          ),
          _NavItem(
            icon: Icons.library_music_rounded,
            label: 'Your Library',
            isSelected: currentIndex == 2,
            onTap: () => onSelectTab(2),
          ),
          _NavItem(
            icon: Icons.download_done_rounded,
            label: 'Downloads',
            isSelected: currentIndex == 3,
            onTap: () => onSelectTab(3),
          ),
          _NavItem(
            icon: Icons.person_rounded,
            label: 'Profile',
            isSelected: currentIndex == 4,
            onTap: () => onSelectTab(4),
          ),

          const Spacer(),

          // Desktop Hi-Fi Banner
          GlassContainer(
            padding: const EdgeInsets.all(16),
            borderRadius: 16,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(Icons.workspace_premium, color: AppColors.primaryNeon, size: 18),
                    const SizedBox(width: 6),
                    Text('VIP HI-FI', style: AppTypography.labelSmall.copyWith(color: AppColors.primaryNeon, fontWeight: FontWeight.bold)),
                  ],
                ),
                const SizedBox(height: 6),
                Text('24-bit / 192kHz Studio Master Stream Active', style: AppTypography.bodySmall.copyWith(fontSize: 11)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _NavItem({
    required this.icon,
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(12),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              color: isSelected ? AppColors.primary.withValues(alpha: 0.15) : Colors.transparent,
            ),
            child: Row(
              children: [
                Icon(icon, color: isSelected ? AppColors.primary : AppColors.textMuted, size: 22),
                const SizedBox(width: 14),
                Text(
                  label,
                  style: AppTypography.titleMedium.copyWith(
                    color: isSelected ? Colors.white : AppColors.textSecondary,
                    fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
