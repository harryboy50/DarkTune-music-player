import 'package:hive_flutter/hive_flutter.dart';

class CacheManager {
  static const String _cacheBoxName = 'darktune_cache_box';
  static Box? _box;

  static Future<void> init() async {
    await Hive.initFlutter();
    _box = await Hive.openBox(_cacheBoxName);
  }

  static Future<void> setString(String key, String value) async {
    await _box?.put(key, value);
  }

  static String? getString(String key) {
    return _box?.get(key) as String?;
  }

  static Future<void> setJson(String key, Map<String, dynamic> json) async {
    await _box?.put(key, json);
  }

  static Map<String, dynamic>? getJson(String key) {
    final res = _box?.get(key);
    if (res is Map) {
      return Map<String, dynamic>.from(res);
    }
    return null;
  }

  static Future<void> clearCache() async {
    await _box?.clear();
  }
}
