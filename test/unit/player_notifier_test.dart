import 'package:flutter_test/flutter_test.dart';
import 'package:dark_tune/features/player/presentation/providers/player_provider.dart';
import 'package:dark_tune/features/player/domain/models/repeat_mode.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('PlayerNotifier Unit Tests', () {
    test('Initial player state has default queue', () {
      final notifier = PlayerNotifier();
      expect(notifier.state.queue.isNotEmpty, true);
      expect(notifier.state.repeatMode, AudioRepeatMode.off);
    });

    test('toggleShuffle updates isShuffle state property', () {
      final notifier = PlayerNotifier();
      expect(notifier.state.isShuffle, false);
      notifier.toggleShuffle();
      expect(notifier.state.isShuffle, true);
    });

    test('cycleRepeatMode cycles through off, all, and one', () {
      final notifier = PlayerNotifier();
      expect(notifier.state.repeatMode, AudioRepeatMode.off);
      notifier.cycleRepeatMode();
      expect(notifier.state.repeatMode, AudioRepeatMode.all);
      notifier.cycleRepeatMode();
      expect(notifier.state.repeatMode, AudioRepeatMode.one);
      notifier.cycleRepeatMode();
      expect(notifier.state.repeatMode, AudioRepeatMode.off);
    });
  });
}
