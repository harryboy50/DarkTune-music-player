import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../player/domain/models/audio_quality.dart';
import '../../domain/models/download_status.dart';
import '../../domain/models/download_task_model.dart';
import '../../domain/repositories/downloads_repository.dart';
import '../../data/datasources/downloads_remote_datasource.dart';
import '../../data/repositories/downloads_repository_impl.dart';

class DownloadsState {
  final List<DownloadTaskModel> tasks;
  final bool isWifiOnly;
  final AudioQuality downloadQuality;
  final double usedSpaceBytes;
  final double totalSpaceBytes;
  final bool isLoading;

  const DownloadsState({
    this.tasks = const [],
    this.isWifiOnly = true,
    this.downloadQuality = AudioQuality.flac,
    this.usedSpaceBytes = 1288490188, // ~1.2 GB
    this.totalSpaceBytes = 64424509440, // 64 GB
    this.isLoading = false,
  });

  DownloadsState copyWith({
    List<DownloadTaskModel>? tasks,
    bool? isWifiOnly,
    AudioQuality? downloadQuality,
    double? usedSpaceBytes,
    double? totalSpaceBytes,
    bool? isLoading,
  }) {
    return DownloadsState(
      tasks: tasks ?? this.tasks,
      isWifiOnly: isWifiOnly ?? this.isWifiOnly,
      downloadQuality: downloadQuality ?? this.downloadQuality,
      usedSpaceBytes: usedSpaceBytes ?? this.usedSpaceBytes,
      totalSpaceBytes: totalSpaceBytes ?? this.totalSpaceBytes,
      isLoading: isLoading ?? this.isLoading,
    );
  }
}

class DownloadsNotifier extends StateNotifier<DownloadsState> {
  final DownloadsRepository _repository;

  DownloadsNotifier(this._repository) : super(const DownloadsState()) {
    loadDownloads();
  }

  Future<void> loadDownloads() async {
    state = state.copyWith(isLoading: true);
    final queue = await _repository.getDownloadQueue();
    final wifi = await _repository.getWifiOnlySetting();
    final quality = await _repository.getDownloadQuality();

    state = state.copyWith(
      tasks: queue,
      isWifiOnly: wifi,
      downloadQuality: quality,
      isLoading: false,
    );
  }

  void pauseTask(String taskId) {
    final updated = state.tasks.map((t) {
      if (t.id == taskId) {
        return t.copyWith(status: DownloadStatus.paused);
      }
      return t;
    }).toList();
    state = state.copyWith(tasks: updated);
    _repository.pauseDownload(taskId);
  }

  void resumeTask(String taskId) {
    final updated = state.tasks.map((t) {
      if (t.id == taskId) {
        return t.copyWith(status: DownloadStatus.downloading);
      }
      return t;
    }).toList();
    state = state.copyWith(tasks: updated);
    _repository.resumeDownload(taskId);
  }

  void retryTask(String taskId) {
    final updated = state.tasks.map((t) {
      if (t.id == taskId) {
        return t.copyWith(status: DownloadStatus.downloading, progress: 0.1);
      }
      return t;
    }).toList();
    state = state.copyWith(tasks: updated);
    _repository.retryDownload(taskId);
  }

  void toggleWifiOnly() {
    final next = !state.isWifiOnly;
    state = state.copyWith(isWifiOnly: next);
    _repository.setWifiOnlySetting(next);
  }

  void setDownloadQuality(AudioQuality quality) {
    state = state.copyWith(downloadQuality: quality);
    _repository.setDownloadQuality(quality);
  }

  void clearCache() {
    state = state.copyWith(tasks: [], usedSpaceBytes: 0);
    _repository.clearAllDownloads();
  }
}

final downloadsRepositoryProvider = Provider<DownloadsRepository>((ref) {
  return DownloadsRepositoryImpl(remoteDataSource: FakeDownloadsRemoteDataSource());
});

final downloadsProvider = StateNotifierProvider<DownloadsNotifier, DownloadsState>((ref) {
  final repo = ref.watch(downloadsRepositoryProvider);
  return DownloadsNotifier(repo);
});
