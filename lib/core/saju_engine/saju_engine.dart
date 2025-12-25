import '../models/saju_models.dart';

/// 사주 계산 엔진 인터페이스
abstract class SajuEngine {
  /// 입력 정보로부터 사주를 생성합니다.
  SajuReading generate(SajuInput input);
}
