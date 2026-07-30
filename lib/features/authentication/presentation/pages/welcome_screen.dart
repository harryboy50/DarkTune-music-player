import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/animated_background.dart';
import '../../../../core/widgets/neon_button.dart';
import '../../constants/auth_strings.dart';
import '../widgets/social_auth_button.dart';
import '../providers/auth_provider.dart';

class WelcomeScreen extends ConsumerWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return AnimatedBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Spacer(),

                // Brand Icon
                Container(
                  width: 72,
                  height: 72,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: AppColors.primaryGradient,
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.primary.withValues(alpha: 0.5),
                        blurRadius: 32,
                        spreadRadius: 4,
                      )
                    ],
                  ),
                  child: const Icon(Icons.music_note_rounded, size: 40, color: Colors.white),
                ),
                const SizedBox(height: 20),

                Text(
                  AuthStrings.welcomeTitle,
                  textAlign: TextAlign.center,
                  style: AppTypography.headlineLarge.copyWith(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                Text(
                  AuthStrings.welcomeSubtitle,
                  textAlign: TextAlign.center,
                  style: AppTypography.bodyLarge.copyWith(color: AppColors.textSecondary),
                ),

                const Spacer(),

                // Social Logins
                SocialAuthButton(
                  label: AuthStrings.continueWithGoogle,
                  icon: Icons.g_mobiledata_rounded,
                  onTap: () async {
                    await ref.read(authProvider.notifier).loginWithGoogle();
                    if (context.mounted) context.go('/');
                  },
                ),
                const SizedBox(height: 12),

                SocialAuthButton(
                  label: AuthStrings.continueWithApple,
                  icon: Icons.apple,
                  iconColor: Colors.white,
                  onTap: () async {
                    await ref.read(authProvider.notifier).loginWithApple();
                    if (context.mounted) context.go('/');
                  },
                ),
                const SizedBox(height: 12),

                SocialAuthButton(
                  label: AuthStrings.continueWithPhone,
                  icon: Icons.phone_android_rounded,
                  onTap: () async {
                    await ref.read(authProvider.notifier).loginWithPhone('+1234567890');
                    if (context.mounted) context.go('/');
                  },
                ),
                const SizedBox(height: 20),

                // Email Sign In Trigger
                NeonButton(
                  label: AuthStrings.signInWithEmail,
                  onPressed: () => context.push('/login'),
                ),
                const SizedBox(height: 16),

                // Guest Login
                TextButton(
                  onPressed: () async {
                    await ref.read(authProvider.notifier).loginAsGuest();
                    if (context.mounted) context.go('/');
                  },
                  child: Text(
                    AuthStrings.continueAsGuest,
                    style: AppTypography.titleMedium.copyWith(color: AppColors.primaryNeon),
                  ),
                ),
                const SizedBox(height: 12),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
