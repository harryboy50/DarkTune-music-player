import '../models/settings_model.dart';

abstract class SettingsRepository {
  Future<SettingsModel> getSettings();
  Future<void> saveSettings(SettingsModel settings);
  Future<String> backupData();
  Future<bool> restoreData(String jsonData);
}
