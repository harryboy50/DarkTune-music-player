import '../../../player/domain/models/audio_quality.dart';
import 'equalizer_preset.dart';

class SettingsModel {
  final String themeMode;
  final String language;
  final AudioQuality streamingQuality;
  final AudioQuality downloadQuality;
  final bool wifiOnlyDownload;
  final bool pushNotifications;
  final bool privateSession;
  final EqualizerPreset eqPreset;
  final List<double> eqBands;

  const SettingsModel({
    this.themeMode = 'AMOLED Dark',
    this.language = 'English',
    this.streamingQuality = AudioQuality.flac,
    this.downloadQuality = AudioQuality.flac,
    this.wifiOnlyDownload = true,
    this.pushNotifications = true,
    this.privateSession = false,
    this.eqPreset = EqualizerPreset.electronic,
    this.eqBands = const [3.0, 4.5, 2.0, 0.0, 1.5, 3.0, 4.0, 2.5, 1.0, 0.5],
  });

  SettingsModel copyWith({
    String? themeMode,
    String? language,
    AudioQuality? streamingQuality,
    AudioQuality? downloadQuality,
    bool? wifiOnlyDownload,
    bool? pushNotifications,
    bool? privateSession,
    EqualizerPreset? eqPreset,
    List<double>? eqBands,
  }) {
    return SettingsModel(
      themeMode: themeMode ?? this.themeMode,
      language: language ?? this.language,
      streamingQuality: streamingQuality ?? this.streamingQuality,
      downloadQuality: downloadQuality ?? this.downloadQuality,
      wifiOnlyDownload: wifiOnlyDownload ?? this.wifiOnlyDownload,
      pushNotifications: pushNotifications ?? this.pushNotifications,
      privateSession: privateSession ?? this.privateSession,
      eqPreset: eqPreset ?? this.eqPreset,
      eqBands: eqBands ?? this.eqBands,
    );
  }
}
