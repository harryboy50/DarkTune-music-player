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

class ForgotPasswordScreen extends ConsumerStatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  ConsumerState<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends ConsumerState<ForgotPasswordScreen> {
  final TextEditingController _emailController = TextEditingController();
  bool _emailSent = false;

  void _handleReset() async {
    final email = _emailController.text.trim();
    if (email.isEmpty) return;

    await ref.read(authProvider.notifier).sendPasswordResetEmail(email);
    setState(() => _emailSent = true);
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
            AuthStrings.forgotPasswordTitle,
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
                Container(
                  width: 72,
                  height: 72,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.primary.withValues(alpha: 0.15),
                    border: Border.all(color: AppColors.primary, width: 1.5),
                  ),
                  child: const Icon(Icons.mark_email_unread_outlined, size: 36, color: AppColors.primary),
                ),
                const SizedBox(height: 24),

                Text(
                  AuthStrings.forgotPasswordTitle,
                  style: AppTypography.headlineMedium.copyWith(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 12),
                Text(
                  AuthStrings.resetInstructions,
                  textAlign: TextAlign.center,
                  style: AppTypography.bodyMedium,
                ),
                const SizedBox(height: 32),

                if (_emailSent) ...[
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppColors.success.withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: AppColors.success),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.check_circle_outline, color: AppColors.success),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            'Password reset instructions sent to ${_emailController.text.trim()}',
                            style: AppTypography.bodySmall.copyWith(color: Colors.white),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                ] else ...[
                  AuthTextField(
                    controller: _emailController,
                    hintText: AuthStrings.emailHint,
                    icon: Icons.email_outlined,
                    keyboardType: TextInputType.emailAddress,
                  ),
                  const SizedBox(height: 24),
                  NeonButton(
                    label: AuthStrings.sendResetLink,
                    isLoading: authState.isLoading,
                    onPressed: _handleReset,
                  ),
                  const SizedBox(height: 16),
                ],

                TextButton(
                  onPressed: () => context.pop(),
                  child: Text(
                    AuthStrings.backToLogin,
                    style: AppTypography.titleMedium.copyWith(color: AppColors.primaryNeon),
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
