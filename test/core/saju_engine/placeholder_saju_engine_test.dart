import 'package:flutter_test/flutter_test.dart';
import 'package:saju_pocket/core/models/saju_models.dart';
import 'package:saju_pocket/core/saju_engine/placeholder_saju_engine.dart';
import 'package:saju_pocket/core/saju_engine/text_generator.dart';

void main() {
  group('PlaceholderSajuEngine', () {
    late PlaceholderSajuEngine engine;

    setUp(() {
      engine = PlaceholderSajuEngine(TextGenerator());
    });

    test('같은 입력에 대해 결정론적으로 같은 결과를 생성해야 함', () {
      final input = SajuInput(
        birthDate: DateTime(1990, 1, 1),
        birthTime: DateTime(1990, 1, 1, 12, 0),
        timeAccuracy: TimeAccuracy.exact,
        calendarType: CalendarType.solar,
        sex: Sex.male,
        consentAccepted: true,
      );

      final reading1 = engine.generate(input);
      final reading2 = engine.generate(input);

      // 같은 입력에 대해 같은 결과가 나와야 함
      expect(reading1.dayPillar.stem, reading2.dayPillar.stem);
      expect(reading1.dayPillar.branch, reading2.dayPillar.branch);
    });

    test('시간이 없으면 시주가 null이어야 함', () {
      final input = SajuInput(
        birthDate: DateTime(1990, 1, 1),
        timeAccuracy: TimeAccuracy.unknown,
        calendarType: CalendarType.solar,
        sex: Sex.male,
        consentAccepted: true,
      );

      final reading = engine.generate(input);

      expect(reading.hourPillar, isNull);
      expect(reading.analysis.confidence.hourPillarIncluded, false);
    });

    test('시간이 있으면 시주가 생성되어야 함', () {
      final input = SajuInput(
        birthDate: DateTime(1990, 1, 1),
        birthTime: DateTime(1990, 1, 1, 12, 0),
        timeAccuracy: TimeAccuracy.exact,
        calendarType: CalendarType.solar,
        sex: Sex.male,
        consentAccepted: true,
      );

      final reading = engine.generate(input);

      expect(reading.hourPillar, isNotNull);
      expect(reading.analysis.confidence.hourPillarIncluded, true);
    });

    test('오행 계산이 올바르게 되어야 함', () {
      final input = SajuInput(
        birthDate: DateTime(1990, 1, 1),
        timeAccuracy: TimeAccuracy.unknown,
        calendarType: CalendarType.solar,
        sex: Sex.male,
        consentAccepted: true,
      );

      final reading = engine.generate(input);

      final counts = reading.analysis.fiveElementsCount;
      final total = counts.wood +
          counts.fire +
          counts.earth +
          counts.metal +
          counts.water;

      // 최소 6개 (년/월/일 주의 stem+branch 각각)
      expect(total, greaterThanOrEqualTo(6));
    });
  });
}

