import '../../../../models/song_model.dart';
import '../../../player/domain/models/audio_quality.dart';
import 'download_status.dart';

class DownloadTaskModel {
  final String id;
  final SongModel song;
  final DownloadStatus status;
  final double progress;
  final int bytesDownloaded;
  final int totalBytes;
  final AudioQuality quality;

  const DownloadTaskModel({
    required this.id,
    required this.song,
    this.status = DownloadStatus.pending,
    this.progress = 0.0,
    this.bytesDownloaded = 0,
    this.totalBytes = 10485760, // ~10MB default
    this.quality = AudioQuality.flac,
  });

  DownloadTaskModel copyWith({
    String? id,
    SongModel? song,
    DownloadStatus? status,
    double? progress,
    int? bytesDownloaded,
    int? totalBytes,
    AudioQuality? quality,
  }) {
    return DownloadTaskModel(
      id: id ?? this.id,
      song: song ?? this.song,
      status: status ?? this.status,
      progress: progress ?? this.progress,
      bytesDownloaded: bytesDownloaded ?? this.bytesDownloaded,
      totalBytes: totalBytes ?? this.totalBytes,
      quality: quality ?? this.quality,
    );
  }
}
