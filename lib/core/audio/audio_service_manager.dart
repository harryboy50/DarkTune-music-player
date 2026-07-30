import 'package:audio_service/audio_service.dart';
import 'darktune_audio_handler.dart';

class AudioServiceManager {
  static DarkTuneAudioHandler? _audioHandler;

  static Future<DarkTuneAudioHandler> initAudioService() async {
    if (_audioHandler != null) return _audioHandler!;

    _audioHandler = await AudioService.init(
      builder: () => DarkTuneAudioHandler(),
      config: const AudioServiceConfig(
        androidNotificationChannelId: 'com.darktune.app.channel.audio',
        androidNotificationChannelName: 'DarkTune Music Playback',
        androidNotificationOngoing: true,
        androidNotificationIcon: 'drawable/ic_notification',
        androidShowNotificationBadge: true,
      ),
    );

    return _audioHandler!;
  }

  static DarkTuneAudioHandler? get handler => _audioHandler;
}
