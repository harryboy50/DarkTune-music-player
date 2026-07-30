import '../../../../datasources/mock_music_data.dart';
import '../../../player/domain/models/audio_quality.dart';
import '../../domain/models/download_status.dart';
import '../../domain/models/download_task_model.dart';

abstract class DownloadsRemoteDataSource {
  Future<List<DownloadTaskModel>> fetchDownloadQueue();
}

class FakeDownloadsRemoteDataSource implements DownloadsRemoteDataSource {
  @override
  Future<List<DownloadTaskModel>> fetchDownloadQueue() async {
    await Future.delayed(const Duration(milliseconds: 200));
    final songs = MockMusicData.sampleSongs;
    return [
      DownloadTaskModel(
        id: 'd1',
        song: songs[0],
        status: DownloadStatus.downloading,
        progress: 0.65,
        bytesDownloaded: 6815744,
        totalBytes: 10485760,
        quality: AudioQuality.flac,
      ),
      DownloadTaskModel(
        id: 'd2',
        song: songs[1],
        status: DownloadStatus.paused,
        progress: 0.30,
        bytesDownloaded: 3145728,
        totalBytes: 10485760,
        quality: AudioQuality.flac,
      ),
      DownloadTaskModel(
        id: 'd3',
        song: songs[2],
        status: DownloadStatus.failed,
        progress: 0.15,
        bytesDownloaded: 1572864,
        totalBytes: 10485760,
        quality: AudioQuality.high,
      ),
      DownloadTaskModel(
        id: 'd4',
        song: songs[3],
        status: DownloadStatus.completed,
        progress: 1.0,
        bytesDownloaded: 10485760,
        totalBytes: 10485760,
        quality: AudioQuality.flac,
      ),
    ];
  }
}
