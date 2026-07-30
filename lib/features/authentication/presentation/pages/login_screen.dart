import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/animated_background.dart';
import '../../../../core/widgets/neon_button.dart';
import '../../constants/auth_strings.dart';
import '../widgets/auth_text_field.dart';
import '../providers/auth_provider.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  void _handleLogin() async {
    final email = _emailController.text.trim();
    final password = _passwordController.text.trim();

    if (email.isEmpty || password.isEmpty) return;

    await ref.read(authProvider.notifier).loginWithEmail(email, password);
    if (mounted) {
      context.go('/');
    }
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authProvider);

    return AnimatedBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          leading: IconButton(
            icon: const Icon(Icons.arrow_back_ios_new_rounded),
            onPressed: () => context.pop(),
          ),
          title: Text(
            AuthStrings.loginTitle,
            style: AppTypography.titleMedium.copyWith(fontWeight: FontWeight.bold),
          ),
          centerTitle: true,
        ),
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Header Logo Icon Glow
                Container(
                  width: 72,
                  height: 72,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: AppColors.primaryGradient,
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.primary.withValues(alpha: 0.6),
                        blurRadius: 36,
                        spreadRadius: 4,
                      )
                    ],
                  ),
                  child: const Icon(Icons.music_note_rounded, size: 40, color: Colors.white),
                ),
                const SizedBox(height: 16),

                Text(
                  AuthStrings.appTitle,
                  style: AppTypography.displayLarge.copyWith(fontSize: 32),
                ),
                Text(
                  AuthStrings.appTagline,
                  style: AppTypography.labelSmall.copyWith(
                    letterSpacing: 2.0,
                    color: AppColors.primaryNeon,
                  ),
                ),
                const SizedBox(height: 32),

                // Form Inputs
                AuthTextField(
                  controller: _emailController,
                  hintText: AuthStrings.emailHint,
                  icon: Icons.email_outlined,
                  keyboardType: TextInputType.emailAddress,
                ),
                const SizedBox(height: 16),

                AuthTextField(
                  controller: _passwordController,
                  hintText: AuthStrings.passwordHint,
                  icon: Icons.lock_outline,
                  isPassword: true,
                ),
                const SizedBox(height: 12),

                // Forgot Password Trigger
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: () => context.push('/forgot-password'),
                    child: Text(
                      AuthStrings.forgotPasswordQuestion,
                      style: AppTypography.labelSmall.copyWith(color: AppColors.primaryNeon),
                    ),
                  ),
                ),
                const SizedBox(height: 24),

                NeonButton(
                  label: AuthStrings.signIn,
                  isLoading: authState.isLoading,
                  onPressed: _handleLogin,
                ),
                const SizedBox(height: 24),

                // Navigate to Sign Up
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      AuthStrings.dontHaveAccount,
                      style: AppTypography.bodyMedium,
                    ),
                    GestureDetector(
                      onTap: () => context.push('/signup'),
                      child: Text(
                        AuthStrings.signUp,
                        style: AppTypography.titleMedium.copyWith(
                          color: AppColors.primary,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
