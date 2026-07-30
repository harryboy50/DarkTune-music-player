import '../../domain/models/settings_model.dart';

abstract class SettingsRemoteDataSource {
  Future<SettingsModel> fetchSettings();
  Future<void> updateSettings(SettingsModel settings);
}

class FakeSettingsRemoteDataSource implements SettingsRemoteDataSource {
  SettingsModel _current = const SettingsModel();

  @override
  Future<SettingsModel> fetchSettings() async {
    await Future.delayed(const Duration(milliseconds: 150));
    return _current;
  }

  @override
  Future<void> updateSettings(SettingsModel settings) async {
    await Future.delayed(const Duration(milliseconds: 100));
    _current = settings;
  }
}
