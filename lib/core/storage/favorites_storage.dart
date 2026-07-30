import 'dart:convert';
import 'package:hive_flutter/hive_flutter.dart';
import '../../models/song_model.dart';

class FavoritesStorage {
  static const String _boxName = 'darktune_favorites_box';
  static Box? _box;

  static Future<void> init() async {
    _box = await Hive.openBox(_boxName);
  }

  static Future<void> toggleFavorite(SongModel song) async {
    final isFav = isFavorite(song.id);
    if (isFav) {
      await _box?.delete(song.id);
    } else {
      await _box?.put(song.id, jsonEncode(song.toJson()));
    }
  }

  static bool isFavorite(String songId) {
    return _box?.containsKey(songId) ?? false;
  }

  static List<SongModel> getFavorites() {
    if (_box == null) return [];
    final List<SongModel> favs = [];
    for (var key in _box!.keys) {
      final rawJson = _box!.get(key);
      if (rawJson != null) {
        try {
          final Map<String, dynamic> map = jsonDecode(rawJson.toString()) as Map<String, dynamic>;
          favs.add(SongModel.fromJson(map).copyWith(isLiked: true));
        } catch (_) {}
      }
    }
    return favs;
  }
}
