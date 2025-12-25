import 'dart:convert';
import 'package:hive_flutter/hive_flutter.dart';
import '../models/app_settings.dart';
import '../models/saju_models.dart';
import 'hive_service.dart';

/// 설정 저장소
class SettingsRepository {
  late final Box _box;

  /// 초기화
  Future<void> init() async {
    _box = await HiveService.openBox(HiveService.settingsBoxName);
  }

  /// 설정 가져오기
  AppSettings getSettings() {
    final data = _box.get(HiveService.settingsKey);
    if (data == null) {
      return const AppSettings();
    }

    try {
      // JSON 문자열에서 파싱
      final jsonString = data as String;
      final jsonMap = jsonDecode(jsonString) as Map<String, dynamic>;
      return AppSettings.fromJson(jsonMap);
    } catch (e) {
      return const AppSettings();
    }
  }

  /// 설정 저장
  Future<void> saveSettings(AppSettings settings) async {
    // JSON 문자열로 변환해서 저장
    final jsonString = jsonEncode(settings.toJson());
    await _box.put(HiveService.settingsKey, jsonString);
  }

  /// 온보딩 완료 여부 업데이트
  Future<void> setOnboardingCompleted(bool completed) async {
    final current = getSettings();
    await saveSettings(current.copyWith(hasCompletedOnboarding: completed));
  }

  /// 기본 출력 스타일 업데이트
  Future<void> setDefaultOutputStyle(OutputStyle style) async {
    final current = getSettings();
    await saveSettings(current.copyWith(defaultOutputStyle: style));
  }
}
