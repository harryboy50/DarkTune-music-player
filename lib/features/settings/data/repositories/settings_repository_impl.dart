import '../../domain/models/settings_model.dart';
import '../../domain/repositories/settings_repository.dart';
import '../datasources/settings_remote_datasource.dart';

class SettingsRepositoryImpl implements SettingsRepository {
  final SettingsRemoteDataSource remoteDataSource;

  SettingsRepositoryImpl({required this.remoteDataSource});

  @override
  Future<SettingsModel> getSettings() async {
    return await remoteDataSource.fetchSettings();
  }

  @override
  Future<void> saveSettings(SettingsModel settings) async {
    await remoteDataSource.updateSettings(settings);
  }

  @override
  Future<String> backupData() async {
    await Future.delayed(const Duration(milliseconds: 200));
    return '{"app": "DarkTune", "version": "1.0.0", "backupDate": "${DateTime.now().toIso8601String()}"}';
  }

  @override
  Future<bool> restoreData(String jsonData) async {
    await Future.delayed(const Duration(milliseconds: 300));
    return true;
  }
}
