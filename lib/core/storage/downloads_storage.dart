import 'dart:convert';
import 'package:hive_flutter/hive_flutter.dart';
import '../../models/song_model.dart';

class DownloadsStorage {
  static const String _boxName = 'darktune_downloads_box';
  static Box? _box;

  static Future<void> init() async {
    _box = await Hive.openBox(_boxName);
  }

  static Future<void> toggleDownload(SongModel song) async {
    final isDown = isDownloaded(song.id);
    if (isDown) {
      await _box?.delete(song.id);
    } else {
      await _box?.put(song.id, jsonEncode(song.toJson()));
    }
  }

  static bool isDownloaded(String songId) {
    return _box?.containsKey(songId) ?? false;
  }

  static List<SongModel> getDownloads() {
    if (_box == null) return [];
    final List<SongModel> downloads = [];
    for (var key in _box!.keys) {
      final rawJson = _box!.get(key);
      if (rawJson != null) {
        try {
          final Map<String, dynamic> map = jsonDecode(rawJson.toString()) as Map<String, dynamic>;
          downloads.add(SongModel.fromJson(map).copyWith(isDownloaded: true));
        } catch (_) {}
      }
    }
    return downloads;
  }
}
