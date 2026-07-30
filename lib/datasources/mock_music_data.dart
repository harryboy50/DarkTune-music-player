import '../models/song_model.dart';

abstract class MockMusicData {
  static final List<SongModel> sampleSongs = [
    const SongModel(
      id: 's1',
      title: 'Midnight Resonance',
      artist: 'Obsidian Echoes',
      album: 'Nocturnal Waves',
      albumArtUrl: 'https://images.unsplash.com/photo-1614613535308-eb5fbd3d2c17?w=500&q=80',
      audioUrl: 'https://www.soundhelix.com/examples/mp3/SoundHelix-Song-1.mp3',
      duration: Duration(minutes: 3, seconds: 45),
      isLiked: true,
      isDownloaded: true,
      lyrics: '''
[00:05.00] In the silence of the night
[00:12.00] Glowing purple in the light
[00:20.00] Feel the rhythm take control
[00:28.00] Echoes deep within my soul
[00:35.00] DarkTune plays the sound of freedom
[00:45.00] Feel every beat inside the neon...
''',
    ),
    const SongModel(
      id: 's2',
      title: 'Neon Pulse',
      artist: 'Kavinsky & Synthia',
      album: 'Cybernetic Dreams',
      albumArtUrl: 'https://images.unsplash.com/photo-1511671782779-c97d3d27a1d4?w=500&q=80',
      audioUrl: 'https://www.soundhelix.com/examples/mp3/SoundHelix-Song-2.mp3',
      duration: Duration(minutes: 4, seconds: 12),
      isLiked: true,
      isDownloaded: false,
    ),
    const SongModel(
      id: 's3',
      title: 'Starlight Eclipse',
      artist: 'Astral Project',
      album: 'Infinite Horizon',
      albumArtUrl: 'https://images.unsplash.com/photo-1514525253161-7a46d19cd819?w=500&q=80',
      audioUrl: 'https://www.soundhelix.com/examples/mp3/SoundHelix-Song-3.mp3',
      duration: Duration(minutes: 3, seconds: 20),
      isLiked: false,
      isDownloaded: true,
    ),
    const SongModel(
      id: 's4',
      title: 'Velvet Horizon',
      artist: 'Lofi Girl',
      album: 'Chill Beats 2026',
      albumArtUrl: 'https://images.unsplash.com/photo-1470225620780-dba8ba36b745?w=500&q=80',
      audioUrl: 'https://www.soundhelix.com/examples/mp3/SoundHelix-Song-4.mp3',
      duration: Duration(minutes: 2, seconds: 55),
      isLiked: true,
      isDownloaded: false,
    ),
    const SongModel(
      id: 's5',
      title: 'Hyperdrive',
      artist: 'Synthwave Kings',
      album: 'Retro Future Vol. 1',
      albumArtUrl: 'https://images.unsplash.com/photo-1508700115892-45ecd05ae2ad?w=500&q=80',
      audioUrl: 'https://www.soundhelix.com/examples/mp3/SoundHelix-Song-5.mp3',
      duration: Duration(minutes: 3, seconds: 50),
      isLiked: false,
      isDownloaded: false,
    ),
  ];
}
