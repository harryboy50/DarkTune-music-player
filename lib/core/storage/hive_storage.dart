import 'package:hive_flutter/hive_flutter.dart';
import '../constants/app_constants.dart';

class HiveStorageService {
  static Future<void> init() async {
    await Hive.initFlutter();
    await Hive.openBox(AppConstants.userPreferencesBox);
    await Hive.openBox(AppConstants.audioCacheBox);
    await Hive.openBox(AppConstants.downloadBox);
  }

  static Box get userBox => Hive.box(AppConstants.userPreferencesBox);
  static Box get audioBox => Hive.box(AppConstants.audioCacheBox);
  static Box get downloadBox => Hive.box(AppConstants.downloadBox);
}
