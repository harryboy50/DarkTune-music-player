import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/animated_background.dart';
import '../../../../core/widgets/glass_container.dart';
import '../../../player/domain/models/audio_quality.dart';
import '../providers/settings_provider.dart';
import '../widgets/equalizer_widget.dart';
import '../widgets/backup_restore_sheet.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  void _openBackupSheet(BuildContext context, WidgetRef ref) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => BackupRestoreSheet(
        onExport: () async {
          final data = await ref.read(settingsProvider.notifier).exportBackup();
          if (context.mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('Backup exported: ${data.length} bytes')),
            );
          }
        },
        onImport: () async {
          final success = await ref.read(settingsProvider.notifier).importRestore('{}');
          if (context.mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(success ? 'Settings restored successfully!' : 'Restore failed.')),
            );
          }
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(settingsProvider);

    return AnimatedBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          leading: IconButton(
            icon: const Icon(Icons.arrow_back_ios_new_rounded),
            onPressed: () => context.pop(),
          ),
          title: Text(
            'Settings & Equalizer',
            style: AppTypography.titleLarge.copyWith(fontWeight: FontWeight.bold),
          ),
          centerTitle: true,
        ),
        body: SafeArea(
          child: CustomScrollView(
            slivers: [
              SliverPadding(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                sliver: SliverList(
                  delegate: SliverChildListDelegate([
                    // 1. 10-Band Equalizer Section
                    const EqualizerWidget(),
                    const SizedBox(height: 24),

                    // 2. Audio & Download Quality Preferences Panel
                    Text('Audio Quality', style: AppTypography.titleLarge.copyWith(fontWeight: FontWeight.bold)),
                    const SizedBox(height: 12),
                    GlassContainer(
                      padding: const EdgeInsets.all(16),
                      borderRadius: 20,
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text('Streaming Quality', style: AppTypography.titleMedium),
                              DropdownButton<AudioQuality>(
                                value: settings.streamingQuality,
                                dropdownColor: AppColors.surfaceContainer,
                                underline: const SizedBox(),
                                style: AppTypography.labelSmall.copyWith(color: AppColors.primaryNeon),
                                items: AudioQuality.values.map((q) {
                                  return DropdownMenuItem(value: q, child: Text(q.name.toUpperCase()));
                                }).toList(),
                                onChanged: (val) {
                                  if (val != null) {
                                    ref.read(settingsProvider.notifier).updateStreamingQuality(val);
                                  }
                                },
                              ),
                            ],
                          ),
                          const Divider(color: AppColors.glassBorderLight, height: 24),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text('Download Quality', style: AppTypography.titleMedium),
                              DropdownButton<AudioQuality>(
                                value: settings.downloadQuality,
                                dropdownColor: AppColors.surfaceContainer,
                                underline: const SizedBox(),
                                style: AppTypography.labelSmall.copyWith(color: AppColors.primaryNeon),
                                items: AudioQuality.values.map((q) {
                                  return DropdownMenuItem(value: q, child: Text(q.name.toUpperCase()));
                                }).toList(),
                                onChanged: (val) {
                                  if (val != null) {
                                    ref.read(settingsProvider.notifier).updateDownloadQuality(val);
                                  }
                                },
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),

                    // 3. Appearance & Language Panel
                    Text('Appearance & Language', style: AppTypography.titleLarge.copyWith(fontWeight: FontWeight.bold)),
                    const SizedBox(height: 12),
                    GlassContainer(
                      padding: const EdgeInsets.all(16),
                      borderRadius: 20,
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text('Theme Mode', style: AppTypography.titleMedium),
                              DropdownButton<String>(
                                value: settings.themeMode,
                                dropdownColor: AppColors.surfaceContainer,
                                underline: const SizedBox(),
                                style: AppTypography.labelSmall.copyWith(color: AppColors.primaryNeon),
                                items: const [
                                  DropdownMenuItem(value: 'AMOLED Dark', child: Text('AMOLED Dark')),
                                  DropdownMenuItem(value: 'Obsidian Night', child: Text('Obsidian Night')),
                                  DropdownMenuItem(value: 'Midnight Purple', child: Text('Midnight Purple')),
                                ],
                                onChanged: (val) {
                                  if (val != null) {
                                    ref.read(settingsProvider.notifier).updateThemeMode(val);
                                  }
                                },
                              ),
                            ],
                          ),
                          const Divider(color: AppColors.glassBorderLight, height: 24),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text('App Language', style: AppTypography.titleMedium),
                              DropdownButton<String>(
                                value: settings.language,
                                dropdownColor: AppColors.surfaceContainer,
                                underline: const SizedBox(),
                                style: AppTypography.labelSmall.copyWith(color: AppColors.primaryNeon),
                                items: const [
                                  DropdownMenuItem(value: 'English', child: Text('English')),
                                  DropdownMenuItem(value: 'Hindi', child: Text('Hindi (हिंदी)')),
                                  DropdownMenuItem(value: 'Spanish', child: Text('Spanish')),
                                  DropdownMenuItem(value: 'French', child: Text('French')),
                                  DropdownMenuItem(value: 'Japanese', child: Text('Japanese')),
                                ],
                                onChanged: (val) {
                                  if (val != null) {
                                    ref.read(settingsProvider.notifier).updateLanguage(val);
                                  }
                                },
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),

                    // 4. Backup & Restore Data Panel
                    Text('Data & Backup', style: AppTypography.titleLarge.copyWith(fontWeight: FontWeight.bold)),
                    const SizedBox(height: 12),
                    GlassContainer(
                      padding: const EdgeInsets.all(16),
                      borderRadius: 20,
                      onTap: () => _openBackupSheet(context, ref),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              const Icon(Icons.cloud_upload_rounded, color: AppColors.primary, size: 24),
                              const SizedBox(width: 12),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text('Backup & Restore Library', style: AppTypography.titleMedium.copyWith(fontWeight: FontWeight.bold)),
                                  Text('Save or restore playlists & settings JSON', style: AppTypography.bodySmall),
                                ],
                              ),
                            ],
                          ),
                          const Icon(Icons.chevron_right, color: AppColors.textMuted),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),

                    // 5. Notifications & Privacy Panel
                    Text('Notifications & Privacy', style: AppTypography.titleLarge.copyWith(fontWeight: FontWeight.bold)),
                    const SizedBox(height: 12),
                    GlassContainer(
                      padding: const EdgeInsets.all(16),
                      borderRadius: 20,
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text('Push Notifications', style: AppTypography.titleMedium.copyWith(fontWeight: FontWeight.bold)),
                                  Text('New releases & artist updates', style: AppTypography.bodySmall),
                                ],
                              ),
                              Switch(
                                value: settings.pushNotifications,
                                activeTrackColor: AppColors.primary,
                                onChanged: (_) => ref.read(settingsProvider.notifier).toggleNotifications(),
                              ),
                            ],
                          ),
                          const Divider(color: AppColors.glassBorderLight, height: 24),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text('Private Listening Session', style: AppTypography.titleMedium.copyWith(fontWeight: FontWeight.bold)),
                                  Text('Hide current track from followers', style: AppTypography.bodySmall),
                                ],
                              ),
                              Switch(
                                value: settings.privateSession,
                                activeTrackColor: AppColors.primary,
                                onChanged: (_) => ref.read(settingsProvider.notifier).togglePrivateSession(),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 32),

                    // 6. About DarkTune Footer
                    Center(
                      child: Column(
                        children: [
                          Text('DarkTune', style: AppTypography.headlineSmall.copyWith(fontWeight: FontWeight.bold, color: AppColors.primaryNeon)),
                          const SizedBox(height: 4),
                          Text('Feel Every Beat.', style: AppTypography.bodyMedium.copyWith(color: AppColors.textSecondary)),
                          const SizedBox(height: 8),
                          Text('Version 1.0.0 (Pro Edition)', style: AppTypography.labelSmall.copyWith(color: AppColors.textMuted)),
                          const SizedBox(height: 40),
                        ],
                      ),
                    ),
                  ]),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
