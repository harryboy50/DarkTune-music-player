import '../../domain/models/lyric_line_model.dart';
import '../../domain/repositories/lyrics_repository.dart';
import '../datasources/lyrics_remote_datasource.dart';

class LyricsRepositoryImpl implements LyricsRepository {
  final LyricsRemoteDataSource remoteDataSource;

  LyricsRepositoryImpl({required this.remoteDataSource});

  @override
  Future<List<LyricLineModel>> getLyricsForTrack(String trackId) async {
    return await remoteDataSource.fetchLyricsForTrack(trackId);
  }

  @override
  Future<String?> getTrackMeaning(String trackId) async {
    return await remoteDataSource.fetchTrackMeaning(trackId);
  }
}
