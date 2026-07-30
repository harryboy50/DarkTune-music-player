import 'package:flutter/material.dart';
import '../../../../models/song_model.dart';
import '../../domain/models/artist_model.dart';
import '../../domain/models/genre_model.dart';

abstract class HomeRemoteDataSource {
  Future<List<SongModel>> fetchRecentlyPlayed();
  Future<List<SongModel>> fetchTrendingNow();
  Future<List<SongModel>> fetchMadeForYou();
  Future<List<ArtistModel>> fetchPopularArtists();
  Future<List<GenreModel>> fetchGenres();
}

class FakeHomeRemoteDataSource implements HomeRemoteDataSource {
  @override
  Future<List<SongModel>> fetchRecentlyPlayed() async {
    await Future.delayed(const Duration(milliseconds: 300));
    return const [
      SongModel(
        id: 'rp1',
        title: 'Midnight Drive',
        artist: 'Synthwave Collective',
        album: 'Cyber Streets',
        albumArtUrl: 'https://images.unsplash.com/photo-1614613535308-eb5fbd3d2c17?w=500&q=80',
        audioUrl: 'https://www.soundhelix.com/examples/mp3/SoundHelix-Song-1.mp3',
        duration: Duration(minutes: 3, seconds: 45),
      ),
      SongModel(
        id: 'rp2',
        title: 'Neon Pulse',
        artist: 'Kavinsky',
        album: 'OutRun 2026',
        albumArtUrl: 'https://images.unsplash.com/photo-1511671782779-c97d3d27a1d4?w=500&q=80',
        audioUrl: 'https://www.soundhelix.com/examples/mp3/SoundHelix-Song-2.mp3',
        duration: Duration(minutes: 4, seconds: 12),
      ),
      SongModel(
        id: 'rp3',
        title: 'Deep Focus',
        artist: 'Ambient Works',
        album: 'Studio Session Vol. 4',
        albumArtUrl: 'https://images.unsplash.com/photo-1514525253161-7a46d19cd819?w=500&q=80',
        audioUrl: 'https://www.soundhelix.com/examples/mp3/SoundHelix-Song-3.mp3',
        duration: Duration(minutes: 3, seconds: 20),
      ),
      SongModel(
        id: 'rp4',
        title: 'The Void',
        artist: 'Dark Techno',
        album: 'Obsidian Nocturne',
        albumArtUrl: 'https://images.unsplash.com/photo-1470225620780-dba8ba36b745?w=500&q=80',
        audioUrl: 'https://www.soundhelix.com/examples/mp3/SoundHelix-Song-4.mp3',
        duration: Duration(minutes: 2, seconds: 55),
      ),
    ];
  }

  @override
  Future<List<SongModel>> fetchTrendingNow() async {
    await Future.delayed(const Duration(milliseconds: 300));
    return const [
      SongModel(
        id: 'tr1',
        title: 'Late Night Jazz',
        artist: 'Various Artists',
        album: 'Nocturnal Club',
        albumArtUrl: 'https://images.unsplash.com/photo-1511671782779-c97d3d27a1d4?w=500&q=80',
        audioUrl: 'https://www.soundhelix.com/examples/mp3/SoundHelix-Song-5.mp3',
        duration: Duration(minutes: 4, seconds: 05),
      ),
      SongModel(
        id: 'tr2',
        title: 'Cyberpunk Classics',
        artist: 'Electro Syndicate',
        album: 'Matrix Resonance',
        albumArtUrl: 'https://images.unsplash.com/photo-1508700115892-45ecd05ae2ad?w=500&q=80',
        audioUrl: 'https://www.soundhelix.com/examples/mp3/SoundHelix-Song-6.mp3',
        duration: Duration(minutes: 3, seconds: 50),
      ),
    ];
  }

  @override
  Future<List<SongModel>> fetchMadeForYou() async {
    await Future.delayed(const Duration(milliseconds: 300));
    return const [
      SongModel(
        id: 'mf1',
        title: 'Starlight Eclipse',
        artist: 'Astral Project',
        album: 'Infinite Horizon',
        albumArtUrl: 'https://images.unsplash.com/photo-1514525253161-7a46d19cd819?w=500&q=80',
        audioUrl: 'https://www.soundhelix.com/examples/mp3/SoundHelix-Song-7.mp3',
        duration: Duration(minutes: 3, seconds: 30),
      ),
      SongModel(
        id: 'mf2',
        title: 'Velvet Horizon',
        artist: 'Lofi Girl',
        album: 'Chill Beats 2026',
        albumArtUrl: 'https://images.unsplash.com/photo-1470225620780-dba8ba36b745?w=500&q=80',
        audioUrl: 'https://www.soundhelix.com/examples/mp3/SoundHelix-Song-8.mp3',
        duration: Duration(minutes: 2, seconds: 40),
      ),
    ];
  }

  @override
  Future<List<ArtistModel>> fetchPopularArtists() async {
    await Future.delayed(const Duration(milliseconds: 300));
    return const [
      ArtistModel(
        id: 'art1',
        name: 'Kavinsky',
        imageUrl: 'https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=300&q=80',
        followersCount: 1250000,
      ),
      ArtistModel(
        id: 'art2',
        name: 'Lofi Girl',
        imageUrl: 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=300&q=80',
        followersCount: 3400000,
      ),
      ArtistModel(
        id: 'art3',
        name: 'Synthwave Kings',
        imageUrl: 'https://images.unsplash.com/photo-1517841905240-472988babdf9?w=300&q=80',
        followersCount: 980000,
      ),
      ArtistModel(
        id: 'art4',
        name: 'Astral Project',
        imageUrl: 'https://images.unsplash.com/photo-1539571696357-5a69c17a67c6?w=300&q=80',
        followersCount: 540000,
      ),
    ];
  }

  @override
  Future<List<GenreModel>> fetchGenres() async {
    await Future.delayed(const Duration(milliseconds: 300));
    return const [
      GenreModel(id: 'g1', title: 'Cyberpunk', color: Color(0xFFA855F7)),
      GenreModel(id: 'g2', title: 'Synthwave', color: Color(0xFF3B82F6)),
      GenreModel(id: 'g3', title: 'Deep House', color: Color(0xFFEC4899)),
      GenreModel(id: 'g4', title: 'Lo-Fi Beats', color: Color(0xFF10B981)),
      GenreModel(id: 'g5', title: 'Ambient Void', color: Color(0xFF6366F1)),
      GenreModel(id: 'g6', title: 'Techno Pulse', color: Color(0xFFF59E0B)),
    ];
  }
}
