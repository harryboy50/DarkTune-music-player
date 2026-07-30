import '../network/api_client.dart';
import 'api_endpoints.dart';
import '../../features/playlist/domain/models/playlist_model.dart';

class PlaylistApiService {
  final ApiClient _apiClient;

  PlaylistApiService({ApiClient? apiClient}) : _apiClient = apiClient ?? ApiClient();

  Future<List<PlaylistModel>> getUserPlaylists() async {
    final response = await _apiClient.get(ApiEndpoints.playlists);
    final list = response as List<dynamic>;
    return list.map((e) => PlaylistModel.fromJson(e as Map<String, dynamic>)).toList();
  }

  Future<PlaylistModel> createPlaylist(Map<String, dynamic> data) async {
    final response = await _apiClient.post(ApiEndpoints.createPlaylist, data: data);
    return PlaylistModel.fromJson(response as Map<String, dynamic>);
  }

  Future<String> generateCollaborativeInviteLink(String playlistId) async {
    final path = ApiEndpoints.inviteLink.replaceAll('{id}', playlistId);
    final response = await _apiClient.post(path);
    return (response as Map<String, dynamic>)['invite_url'] as String;
  }
}
