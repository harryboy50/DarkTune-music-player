import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/animated_background.dart';
import '../../../../core/widgets/glass_container.dart';
import '../../../../core/widgets/neon_button.dart';
import '../../constants/auth_strings.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<Map<String, String>> _slides = [
    {
      'title': AuthStrings.onboarding1Title,
      'desc': AuthStrings.onboarding1Desc,
      'icon': 'headphones',
    },
    {
      'title': AuthStrings.onboarding2Title,
      'desc': AuthStrings.onboarding2Desc,
      'icon': 'graphic_eq',
    },
    {
      'title': AuthStrings.onboarding3Title,
      'desc': AuthStrings.onboarding3Desc,
      'icon': 'download_for_offline',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return AnimatedBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              children: [
                // Top Header Skip Button
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: () => context.go('/welcome'),
                    child: Text(
                      AuthStrings.skip,
                      style: AppTypography.labelSmall.copyWith(color: AppColors.textMuted),
                    ),
                  ),
                ),

                // Slide Tour View
                Expanded(
                  child: PageView.builder(
                    controller: _pageController,
                    onPageChanged: (idx) => setState(() => _currentPage = idx),
                    itemCount: _slides.length,
                    itemBuilder: (context, index) {
                      final slide = _slides[index];
                      return Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          GlassContainer(
                            padding: const EdgeInsets.all(32),
                            borderRadius: 36,
                            hasGlow: true,
                            child: Icon(
                              index == 0
                                  ? Icons.headphones_rounded
                                  : index == 1
                                      ? Icons.graphic_eq_rounded
                                      : Icons.download_for_offline_rounded,
                              size: 96,
                              color: AppColors.primary,
                            ),
                          ),
                          const SizedBox(height: 48),
                          Text(
                            slide['title']!,
                            textAlign: TextAlign.center,
                            style: AppTypography.headlineLarge.copyWith(fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(height: 16),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            child: Text(
                              slide['desc']!,
                              textAlign: TextAlign.center,
                              style: AppTypography.bodyLarge.copyWith(color: AppColors.textSecondary),
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                ),

                // Page Indicator Dots
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(_slides.length, (idx) {
                    final isActive = idx == _currentPage;
                    return AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      margin: const EdgeInsets.symmetric(horizontal: 4),
                      width: isActive ? 24 : 8,
                      height: 8,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(4),
                        color: isActive ? AppColors.primary : AppColors.glassBorderLight,
                      ),
                    );
                  }),
                ),
                const SizedBox(height: 32),

                // Primary Next / Get Started Action
                NeonButton(
                  label: _currentPage == _slides.length - 1 ? AuthStrings.getStarted : AuthStrings.next,
                  onPressed: () {
                    if (_currentPage < _slides.length - 1) {
                      _pageController.nextPage(
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.easeInOut,
                      );
                    } else {
                      context.go('/welcome');
                    }
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
