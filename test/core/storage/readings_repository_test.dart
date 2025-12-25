import 'package:flutter_test/flutter_test.dart';
import 'package:saju_pocket/core/models/saju_models.dart';
import 'package:saju_pocket/core/storage/readings_repository.dart';
import 'package:saju_pocket/core/storage/hive_service.dart';

void main() {
  group('ReadingsRepository', () {
    late ReadingsRepository repository;

    setUp(() async {
      await HiveService.init();
      repository = ReadingsRepository();
      await repository.init();
    });

    tearDown(() async {
      await HiveService.clearAll();
    });

    test('읽기를 저장하고 가져올 수 있어야 함', () async {
      final reading = StoredReading(
        id: 'test-id',
        createdAt: DateTime.now(),
        input: SajuInput(
          birthDate: DateTime(1990, 1, 1),
          timeAccuracy: TimeAccuracy.unknown,
          calendarType: CalendarType.solar,
          sex: Sex.male,
          consentAccepted: true,
        ),
        reading: SajuReading(
          input: SajuInput(
            birthDate: DateTime(1990, 1, 1),
            timeAccuracy: TimeAccuracy.unknown,
            calendarType: CalendarType.solar,
            sex: Sex.male,
            consentAccepted: true,
          ),
          yearPillar: const Pillar(
            stem: HeavenlyStem.jia,
            branch: EarthlyBranch.zi,
          ),
          monthPillar: const Pillar(
            stem: HeavenlyStem.bing,
            branch: EarthlyBranch.yin,
          ),
          dayPillar: const Pillar(
            stem: HeavenlyStem.wu,
            branch: EarthlyBranch.chen,
          ),
          analysis: Analysis(
            dayMaster: HeavenlyStem.wu,
            fiveElementsCount: const FiveElementsCount(),
            dominantTenGods: [],
            interactions: [],
            confidence: Confidence(
              hourPillarIncluded: false,
              level: 'low',
              limitations: 'Test',
            ),
          ),
          outputs: Outputs(
            summary: Summary(
              oneLiner: 'Test',
              keywords: [],
              strengths: [],
              risks: [],
            ),
            detailSections: DetailSections(
              personality: 'Test',
              careerWealth: 'Test',
              relationships: 'Test',
              health: 'Test',
              timing: 'Test',
            ),
            disclaimer: 'Test',
          ),
        ),
      );

      await repository.saveReading(reading);
      final retrieved = repository.getReading('test-id');

      expect(retrieved, isNotNull);
      expect(retrieved!.id, 'test-id');
    });

    test('읽기를 삭제할 수 있어야 함', () async {
      final reading = StoredReading(
        id: 'test-id',
        createdAt: DateTime.now(),
        input: SajuInput(
          birthDate: DateTime(1990, 1, 1),
          timeAccuracy: TimeAccuracy.unknown,
          calendarType: CalendarType.solar,
          sex: Sex.male,
          consentAccepted: true,
        ),
        reading: SajuReading(
          input: SajuInput(
            birthDate: DateTime(1990, 1, 1),
            timeAccuracy: TimeAccuracy.unknown,
            calendarType: CalendarType.solar,
            sex: Sex.male,
            consentAccepted: true,
          ),
          yearPillar: const Pillar(
            stem: HeavenlyStem.jia,
            branch: EarthlyBranch.zi,
          ),
          monthPillar: const Pillar(
            stem: HeavenlyStem.bing,
            branch: EarthlyBranch.yin,
          ),
          dayPillar: const Pillar(
            stem: HeavenlyStem.wu,
            branch: EarthlyBranch.chen,
          ),
          analysis: Analysis(
            dayMaster: HeavenlyStem.wu,
            fiveElementsCount: const FiveElementsCount(),
            dominantTenGods: [],
            interactions: [],
            confidence: Confidence(
              hourPillarIncluded: false,
              level: 'low',
              limitations: 'Test',
            ),
          ),
          outputs: Outputs(
            summary: Summary(
              oneLiner: 'Test',
              keywords: [],
              strengths: [],
              risks: [],
            ),
            detailSections: DetailSections(
              personality: 'Test',
              careerWealth: 'Test',
              relationships: 'Test',
              health: 'Test',
              timing: 'Test',
            ),
            disclaimer: 'Test',
          ),
        ),
      );

      await repository.saveReading(reading);
      await repository.deleteReading('test-id');
      final retrieved = repository.getReading('test-id');

      expect(retrieved, isNull);
    });
  });
}

