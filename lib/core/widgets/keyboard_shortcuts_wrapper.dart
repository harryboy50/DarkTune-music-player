import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../features/player/presentation/providers/player_provider.dart';

class PlayPauseIntent extends Intent {
  const PlayPauseIntent();
}

class NextSongIntent extends Intent {
  const NextSongIntent();
}

class PreviousSongIntent extends Intent {
  const PreviousSongIntent();
}

class FullPlayerIntent extends Intent {
  const FullPlayerIntent();
}

class KeyboardShortcutsWrapper extends ConsumerWidget {
  final Widget child;

  const KeyboardShortcutsWrapper({
    super.key,
    required this.child,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final playerNotifier = ref.read(playerProvider.notifier);

    return Shortcuts(
      shortcuts: <LogicalKeySet, Intent>{
        LogicalKeySet(LogicalKeyboardKey.space): const PlayPauseIntent(),
        LogicalKeySet(LogicalKeyboardKey.arrowRight): const NextSongIntent(),
        LogicalKeySet(LogicalKeyboardKey.arrowLeft): const PreviousSongIntent(),
        LogicalKeySet(LogicalKeyboardKey.keyF): const FullPlayerIntent(),
      },
      child: Actions(
        actions: <Type, Action<Intent>>{
          PlayPauseIntent: CallbackAction<PlayPauseIntent>(
            onInvoke: (_) {
              playerNotifier.togglePlayPause();
              return null;
            },
          ),
          NextSongIntent: CallbackAction<NextSongIntent>(
            onInvoke: (_) {
              playerNotifier.nextSong();
              return null;
            },
          ),
          PreviousSongIntent: CallbackAction<PreviousSongIntent>(
            onInvoke: (_) {
              playerNotifier.previousSong();
              return null;
            },
          ),
          FullPlayerIntent: CallbackAction<FullPlayerIntent>(
            onInvoke: (_) {
              context.push('/player');
              return null;
            },
          ),
        },
        child: Focus(
          autofocus: true,
          child: child,
        ),
      ),
    );
  }
}
