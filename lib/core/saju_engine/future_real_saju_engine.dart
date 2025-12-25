import '../models/saju_models.dart';
import 'saju_engine.dart';

/// 실제 사주 계산 엔진 (미구현)
/// TODO: 실제 명리학 계산 로직으로 교체
///
/// 구현 시 고려사항:
/// 1. 음력/양력 변환 (절기 기준 월주 계산)
/// 2. 정확한 60갑자 계산
/// 3. 십신 정확한 계산
/// 4. 대운/세운 계산
/// 5. 합충형파 등 상호작용 정확한 계산
class FutureRealSajuEngine implements SajuEngine {
  @override
  SajuReading generate(SajuInput input) {
    // TODO: 실제 명리학 계산 로직 구현
    throw UnimplementedError(
      'FutureRealSajuEngine은 아직 구현되지 않았습니다. '
      'PlaceholderSajuEngine을 사용하세요.',
    );
  }
}
