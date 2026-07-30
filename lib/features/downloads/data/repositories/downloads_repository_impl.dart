import '../../../player/domain/models/audio_quality.dart';
import '../../domain/models/download_task_model.dart';
import '../../domain/repositories/downloads_repository.dart';
import '../datasources/downloads_remote_datasource.dart';

class DownloadsRepositoryImpl implements DownloadsRepository {
  final DownloadsRemoteDataSource remoteDataSource;
  bool _wifiOnly = true;
  AudioQuality _quality = AudioQuality.flac;

  DownloadsRepositoryImpl({required this.remoteDataSource});

  @override
  Future<List<DownloadTaskModel>> getDownloadQueue() async {
    return await remoteDataSource.fetchDownloadQueue();
  }

  @override
  Future<void> pauseDownload(String taskId) async {
    await Future.delayed(const Duration(milliseconds: 100));
  }

  @override
  Future<void> resumeDownload(String taskId) async {
    await Future.delayed(const Duration(milliseconds: 100));
  }

  @override
  Future<void> retryDownload(String taskId) async {
    await Future.delayed(const Duration(milliseconds: 100));
  }

  @override
  Future<void> clearAllDownloads() async {
    await Future.delayed(const Duration(milliseconds: 150));
  }

  @override
  Future<bool> getWifiOnlySetting() async => _wifiOnly;

  @override
  Future<void> setWifiOnlySetting(bool wifiOnly) async {
    _wifiOnly = wifiOnly;
  }

  @override
  Future<AudioQuality> getDownloadQuality() async => _quality;

  @override
  Future<void> setDownloadQuality(AudioQuality quality) async {
    _quality = quality;
  }
}
