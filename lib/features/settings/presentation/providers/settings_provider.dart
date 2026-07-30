import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../player/domain/models/audio_quality.dart';
import '../../domain/models/equalizer_preset.dart';
import '../../domain/models/settings_model.dart';
import '../../domain/repositories/settings_repository.dart';
import '../../data/datasources/settings_remote_datasource.dart';
import '../../data/repositories/settings_repository_impl.dart';

class SettingsNotifier extends StateNotifier<SettingsModel> {
  final SettingsRepository _repository;

  SettingsNotifier(this._repository) : super(const SettingsModel()) {
    loadSettings();
  }

  Future<void> loadSettings() async {
    final s = await _repository.getSettings();
    state = s;
  }

  void updateThemeMode(String mode) {
    state = state.copyWith(themeMode: mode);
    _repository.saveSettings(state);
  }

  void updateLanguage(String lang) {
    state = state.copyWith(language: lang);
    _repository.saveSettings(state);
  }

  void updateStreamingQuality(AudioQuality quality) {
    state = state.copyWith(streamingQuality: quality);
    _repository.saveSettings(state);
  }

  void updateDownloadQuality(AudioQuality quality) {
    state = state.copyWith(downloadQuality: quality);
    _repository.saveSettings(state);
  }

  void toggleWifiOnly() {
    state = state.copyWith(wifiOnlyDownload: !state.wifiOnlyDownload);
    _repository.saveSettings(state);
  }

  void toggleNotifications() {
    state = state.copyWith(pushNotifications: !state.pushNotifications);
    _repository.saveSettings(state);
  }

  void togglePrivateSession() {
    state = state.copyWith(privateSession: !state.privateSession);
    _repository.saveSettings(state);
  }

  void setEqPreset(EqualizerPreset preset) {
    List<double> newBands;
    switch (preset) {
      case EqualizerPreset.flat:
        newBands = [0, 0, 0, 0, 0, 0, 0, 0, 0, 0];
        break;
      case EqualizerPreset.bassBoost:
        newBands = [6.0, 5.0, 4.0, 2.0, 0.0, 0.0, 1.0, 2.0, 2.5, 3.0];
        break;
      case EqualizerPreset.vocal:
        newBands = [-2.0, -1.0, 1.0, 3.0, 5.0, 4.5, 3.0, 1.5, 0.0, -1.0];
        break;
      case EqualizerPreset.electronic:
        newBands = [4.0, 3.5, 2.0, 0.0, -1.5, 2.0, 3.5, 4.0, 4.5, 5.0];
        break;
      case EqualizerPreset.rock:
        newBands = [5.0, 3.5, 2.0, -1.0, -0.5, 1.5, 3.0, 4.0, 4.5, 4.0];
        break;
      case EqualizerPreset.custom:
        newBands = state.eqBands;
        break;
    }
    state = state.copyWith(eqPreset: preset, eqBands: newBands);
    _repository.saveSettings(state);
  }

  void updateBandGain(int index, double gain) {
    final updated = List<double>.from(state.eqBands);
    updated[index] = gain;
    state = state.copyWith(eqPreset: EqualizerPreset.custom, eqBands: updated);
    _repository.saveSettings(state);
  }

  Future<String> exportBackup() async {
    return await _repository.backupData();
  }

  Future<bool> importRestore(String data) async {
    return await _repository.restoreData(data);
  }
}

final settingsRepositoryProvider = Provider<SettingsRepository>((ref) {
  return SettingsRepositoryImpl(remoteDataSource: FakeSettingsRemoteDataSource());
});

final settingsProvider = StateNotifierProvider<SettingsNotifier, SettingsModel>((ref) {
  final repo = ref.watch(settingsRepositoryProvider);
  return SettingsNotifier(repo);
});
