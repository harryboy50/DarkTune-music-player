import 'package:flutter/material.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/glass_container.dart';
import '../../../../core/widgets/neon_button.dart';

class CreatePlaylistDialog extends StatefulWidget {
  final Function(String) onCreate;

  const CreatePlaylistDialog({
    super.key,
    required this.onCreate,
  });

  @override
  State<CreatePlaylistDialog> createState() => _CreatePlaylistDialogState();
}

class _CreatePlaylistDialogState extends State<CreatePlaylistDialog> {
  final TextEditingController _titleController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.symmetric(horizontal: 24),
      child: GlassContainer(
        padding: const EdgeInsets.all(24),
        borderRadius: 24,
        hasGlow: true,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Create Playlist / Folder',
              style: AppTypography.headlineSmall.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            GlassContainer(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
              borderRadius: 16,
              child: TextField(
                controller: _titleController,
                style: AppTypography.bodyLarge.copyWith(color: Colors.white),
                decoration: InputDecoration(
                  hintText: 'Folder or Playlist Name',
                  hintStyle: AppTypography.bodyMedium,
                  border: InputBorder.none,
                ),
              ),
            ),
            const SizedBox(height: 24),
            NeonButton(
              label: 'Create',
              onPressed: () {
                final name = _titleController.text.trim();
                if (name.isNotEmpty) {
                  widget.onCreate(name);
                  Navigator.of(context).pop();
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}
