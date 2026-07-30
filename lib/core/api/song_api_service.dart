import '../network/api_client.dart';
import 'api_endpoints.dart';
import '../../models/song_model.dart';
import '../../features/lyrics/domain/models/lyric_line_model.dart';

class SongApiService {
  final ApiClient _apiClient;

  SongApiService({ApiClient? apiClient}) : _apiClient = apiClient ?? ApiClient();

  Future<List<SongModel>> getTrendingSongs() async {
    final response = await _apiClient.get(ApiEndpoints.trendingSongs);
    final list = response as List<dynamic>;
    return list.map((e) => SongModel.fromJson(e as Map<String, dynamic>)).toList();
  }

  Future<List<LyricLineModel>> getLyrics(String songId) async {
    final path = ApiEndpoints.songLyrics.replaceAll('{id}', songId);
    final response = await _apiClient.get(path);
    final list = response as List<dynamic>;
    return list.map((e) => LyricLineModel.fromJson(e as Map<String, dynamic>)).toList();
  }

  Future<void> toggleLikeSong(String songId, bool isLiked) async {
    final path = ApiEndpoints.likeSong.replaceAll('{id}', songId);
    await _apiClient.post(path, data: {'is_liked': isLiked});
  }
}
