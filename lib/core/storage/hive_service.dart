import 'package:hive_flutter/hive_flutter.dart';

/// Hive 스토리지 서비스
class HiveService {
  static const String readingsBoxName = 'readings';
  static const String settingsBoxName = 'settings';
  static const String settingsKey = 'app_settings';

  /// Hive 초기화
  static Future<void> init() async {
    await Hive.initFlutter();

    // 어댑터 등록 (필요시)
    // Hive.registerAdapter(...);
  }

  /// 박스 열기
  static Future<Box> openBox(String name) async {
    return await Hive.openBox(name);
  }

  /// 모든 데이터 삭제
  static Future<void> clearAll() async {
    final readingsBox = await Hive.openBox(readingsBoxName);
    final settingsBox = await Hive.openBox(settingsBoxName);

    await readingsBox.clear();
    await settingsBox.clear();
  }
}
