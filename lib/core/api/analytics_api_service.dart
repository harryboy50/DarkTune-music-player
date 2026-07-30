import '../network/api_client.dart';
import 'api_endpoints.dart';

class AnalyticsApiService {
  final ApiClient _apiClient;

  AnalyticsApiService({ApiClient? apiClient}) : _apiClient = apiClient ?? ApiClient();

  Future<void> logPlayEvent({
    required String songId,
    required Duration durationListened,
    required String audioQuality,
  }) async {
    await _apiClient.post(
      ApiEndpoints.logPlayEvent,
      data: {
        'song_id': songId,
        'duration_seconds': durationListened.inSeconds,
        'audio_quality': audioQuality,
        'timestamp': DateTime.now().toIso8601String(),
      },
    );
  }

  Future<void> logQualityMetric(String metricName, double value) async {
    await _apiClient.post(
      ApiEndpoints.logQualityMetric,
      data: {
        'metric': metricName,
        'value': value,
      },
    );
  }
}
