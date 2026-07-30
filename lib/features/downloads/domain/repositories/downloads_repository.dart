import '../models/download_task_model.dart';
import '../../../player/domain/models/audio_quality.dart';

abstract class DownloadsRepository {
  Future<List<DownloadTaskModel>> getDownloadQueue();
  Future<void> pauseDownload(String taskId);
  Future<void> resumeDownload(String taskId);
  Future<void> retryDownload(String taskId);
  Future<void> clearAllDownloads();
  Future<bool> getWifiOnlySetting();
  Future<void> setWifiOnlySetting(bool wifiOnly);
  Future<AudioQuality> getDownloadQuality();
  Future<void> setDownloadQuality(AudioQuality quality);
}
