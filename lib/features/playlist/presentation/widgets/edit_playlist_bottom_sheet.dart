import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/glass_container.dart';
import '../../../../core/widgets/neon_button.dart';
import '../../domain/models/playlist_model.dart';

class EditPlaylistBottomSheet extends StatefulWidget {
  final PlaylistModel playlist;
  final Function(String title, String description) onSave;

  const EditPlaylistBottomSheet({
    super.key,
    required this.playlist,
    required this.onSave,
  });

  @override
  State<EditPlaylistBottomSheet> createState() => _EditPlaylistBottomSheetState();
}

class _EditPlaylistBottomSheetState extends State<EditPlaylistBottomSheet> {
  late TextEditingController _titleController;
  late TextEditingController _descController;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(text: widget.playlist.title);
    _descController = TextEditingController(text: widget.playlist.description);
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GlassContainer(
      padding: const EdgeInsets.all(24),
      borderRadius: 28,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Edit Playlist Details',
            style: AppTypography.headlineSmall.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          GlassContainer(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            borderRadius: 16,
            child: TextField(
              controller: _titleController,
              style: AppTypography.bodyLarge.copyWith(color: Colors.white),
              decoration: const InputDecoration(
                labelText: 'Title',
                labelStyle: TextStyle(color: AppColors.textMuted),
                border: InputBorder.none,
              ),
            ),
          ),
          const SizedBox(height: 12),
          GlassContainer(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            borderRadius: 16,
            child: TextField(
              controller: _descController,
              maxLines: 3,
              style: AppTypography.bodyLarge.copyWith(color: Colors.white),
              decoration: const InputDecoration(
                labelText: 'Description',
                labelStyle: TextStyle(color: AppColors.textMuted),
                border: InputBorder.none,
              ),
            ),
          ),
          const SizedBox(height: 24),
          NeonButton(
            label: 'Save Changes',
            onPressed: () {
              widget.onSave(_titleController.text.trim(), _descController.text.trim());
              Navigator.of(context).pop();
            },
          ),
        ],
      ),
    );
  }
}
