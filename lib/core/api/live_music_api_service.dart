import 'package:dio/dio.dart';
import '../../models/song_model.dart';

class LiveMusicApiService {
  final Dio _dio = Dio();

  Future<List<SongModel>> searchSongs(String query) async {
    try {
      final url = 'https://itunes.apple.com/search?term=${Uri.encodeComponent(query)}&entity=song&limit=30';
      final response = await _dio.get(url);

      if (response.statusCode == 200 && response.data != null) {
        final Map<String, dynamic> data = response.data is String
            ? (response.data.isEmpty ? {} : {})
            : Map<String, dynamic>.from(response.data as Map);

        final results = data['results'] as List<dynamic>? ?? [];
        return results.map((item) {
          final Map<String, dynamic> map = Map<String, dynamic>.from(item as Map);
          final String id = (map['trackId'] ?? map['collectionId'] ?? DateTime.now().millisecondsSinceEpoch).toString();
          final String title = map['trackName'] ?? map['collectionName'] ?? 'Unknown Track';
          final String artist = map['artistName'] ?? 'Unknown Artist';
          final String album = map['collectionName'] ?? 'Single';
          final String rawArt = map['artworkUrl100'] ?? '';
          final String albumArtUrl = rawArt.replaceAll('100x100bb', '600x600bb');
          final String audioUrl = map['previewUrl'] ?? '';
          final int millis = map['trackTimeMillis'] ?? 180000;

          return SongModel(
            id: id,
            title: title,
            artist: artist,
            album: album,
            albumArtUrl: albumArtUrl,
            audioUrl: audioUrl,
            duration: Duration(milliseconds: millis),
          );
        }).where((s) => s.audioUrl.isNotEmpty).toList();
      }
    } catch (_) {}
    return const [];
  }

  Future<List<SongModel>> getMoodSongs(String mood) async {
    String searchKeyword;
    switch (mood.toLowerCase()) {
      case 'workout':
      case 'gym':
        searchKeyword = 'workout fitness EDM energy';
        break;
      case 'lofi':
      case 'focus':
        searchKeyword = 'lofi chill beats study';
        break;
      case 'synthwave':
      case 'retrowave':
        searchKeyword = 'synthwave 80s neon';
        break;
      case 'party':
      case 'dance':
        searchKeyword = 'dance party hits club';
        break;
      case 'romantic':
      case 'love':
        searchKeyword = 'romantic love acoustic';
        break;
      case 'chill':
      default:
        searchKeyword = 'chill relaxing acoustic pop';
        break;
    }
    return await searchSongs(searchKeyword);
  }
}
