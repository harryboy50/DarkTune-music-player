import '../../../../models/song_model.dart';
import '../../../../datasources/mock_music_data.dart';

abstract class PlayerRemoteDataSource {
  Future<List<SongModel>> fetchQueue();
}

class FakePlayerRemoteDataSource implements PlayerRemoteDataSource {
  @override
  Future<List<SongModel>> fetchQueue() async {
    await Future.delayed(const Duration(milliseconds: 200));
    return MockMusicData.sampleSongs;
  }
}
