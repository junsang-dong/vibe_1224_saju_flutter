import 'dart:convert';
import 'package:hive_flutter/hive_flutter.dart';
import '../models/saju_models.dart';
import 'hive_service.dart';

/// 사주 읽기 저장소
class ReadingsRepository {
  late final Box _box;

  /// 초기화
  Future<void> init() async {
    _box = await HiveService.openBox(HiveService.readingsBoxName);
  }

  /// 모든 읽기 가져오기 (최신순)
  List<StoredReading> getAllReadings() {
    final readings = <StoredReading>[];

    for (final key in _box.keys) {
      final data = _box.get(key);
      if (data != null) {
        try {
          // JSON 문자열에서 파싱
          final jsonString = data as String;
          final jsonMap = jsonDecode(jsonString) as Map<String, dynamic>;
          final reading = StoredReading.fromJson(jsonMap);
          readings.add(reading);
        } catch (e) {
          // 잘못된 데이터는 무시
          continue;
        }
      }
    }

    // 최신순 정렬
    readings.sort((a, b) => b.createdAt.compareTo(a.createdAt));

    return readings;
  }

  /// 읽기 저장
  Future<void> saveReading(StoredReading reading) async {
    // JSON 문자열로 변환해서 저장
    final jsonString = jsonEncode(reading.toJson());
    await _box.put(reading.id, jsonString);
  }

  /// 읽기 삭제
  Future<void> deleteReading(String id) async {
    await _box.delete(id);
  }

  /// 읽기 가져오기
  StoredReading? getReading(String id) {
    final data = _box.get(id);
    if (data == null) return null;

    try {
      // JSON 문자열에서 파싱
      final jsonString = data as String;
      final jsonMap = jsonDecode(jsonString) as Map<String, dynamic>;
      return StoredReading.fromJson(jsonMap);
    } catch (e) {
      return null;
    }
  }

  /// 최근 읽기 가져오기 (최대 n개)
  List<StoredReading> getRecentReadings(int limit) {
    final all = getAllReadings();
    return all.take(limit).toList();
  }
}
