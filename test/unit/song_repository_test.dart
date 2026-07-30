import 'package:flutter_test/flutter_test.dart';
import 'package:dark_tune/core/repositories/song_repository_impl.dart';

void main() {
  group('SongRepositoryImpl Unit Tests', () {
    late SongRepositoryImpl repository;

    setUp(() {
      repository = SongRepositoryImpl();
    });

    test('getTrendingSongs returns non-empty sample songs list', () async {
      final songs = await repository.getTrendingSongs();
      expect(songs.isNotEmpty, true);
      expect(songs.first.title, isNotNull);
    });

    test('getRecentlyPlayed returns max 3 songs', () async {
      final recent = await repository.getRecentlyPlayed();
      expect(recent.length <= 3, true);
    });

    test('getSongById returns correct song when valid ID passed', () async {
      final song = await repository.getSongById('s1');
      expect(song, isNotNull);
      expect(song?.id, 's1');
    });
  });
}
