import '../models/lyric_line_model.dart';

abstract class LyricsRepository {
  Future<List<LyricLineModel>> getLyricsForTrack(String trackId);
  Future<String?> getTrackMeaning(String trackId);
}
