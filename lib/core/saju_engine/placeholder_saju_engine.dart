import '../models/saju_models.dart';
import 'saju_engine.dart';
import 'text_generator.dart';

/// 플레이스홀더 사주 엔진
/// 실제 명리학 계산이 아닌 결정론적(deterministic) 알고리즘을 사용합니다.
/// 나중에 실제 사주 계산 로직으로 교체할 수 있도록 인터페이스를 따릅니다.
class PlaceholderSajuEngine implements SajuEngine {
  final TextGenerator _textGenerator;

  PlaceholderSajuEngine(this._textGenerator);

  @override
  SajuReading generate(SajuInput input) {
    // 60갑자 배열 (간지 조합)
    final stems = HeavenlyStem.values;
    final branches = EarthlyBranch.values;

    // 생년월일시를 기반으로 결정론적 인덱스 계산
    final birthDate = input.birthDate;
    final daysSinceEpoch = birthDate.difference(DateTime(1970, 1, 1)).inDays;

    // 년주 계산 (간단한 해시 기반)
    final yearIndex = (birthDate.year + daysSinceEpoch) % 60;
    final yearPillar = _getPillarFromIndex(yearIndex, stems, branches);

    // 월주 계산
    final monthIndex = (birthDate.month * 7 + daysSinceEpoch) % 60;
    final monthPillar = _getPillarFromIndex(monthIndex, stems, branches);

    // 일주 계산
    final dayIndex = daysSinceEpoch % 60;
    final dayPillar = _getPillarFromIndex(dayIndex, stems, branches);
    final dayMaster = dayPillar.stem;

    // 시주 계산 (시간이 알려진 경우)
    Pillar? hourPillar;
    if (input.timeAccuracy == TimeAccuracy.exact && input.birthTime != null) {
      final hour = input.birthTime!.hour;
      final hourBranch = _getHourBranch(hour);
      final hourStemIndex = _getHourStemIndex(dayMaster, hourBranch);
      hourPillar = Pillar(stem: stems[hourStemIndex % 10], branch: hourBranch);
    }

    // 오행 계산
    final fiveElementsCount = _calculateFiveElements([
      yearPillar,
      monthPillar,
      dayPillar,
      if (hourPillar != null) hourPillar,
    ]);

    // 십신 계산 (플레이스홀더)
    final dominantTenGods = _calculateDominantTenGods(dayMaster, [
      yearPillar,
      monthPillar,
      dayPillar,
      if (hourPillar != null) hourPillar,
    ]);

    // 상충/합 등 상호작용 계산
    final interactions = _calculateInteractions([
      yearPillar,
      monthPillar,
      dayPillar,
      if (hourPillar != null) hourPillar,
    ]);

    // 신뢰도 계산
    final confidence = _calculateConfidence(input);

    // 분석 결과
    final analysis = Analysis(
      dayMaster: dayMaster,
      fiveElementsCount: fiveElementsCount,
      dominantTenGods: dominantTenGods,
      interactions: interactions,
      confidence: confidence,
    );

    // 텍스트 생성
    final outputs = _textGenerator.generate(
      analysis: analysis,
      style: input.outputStyle,
      hourIncluded: hourPillar != null,
    );

    return SajuReading(
      input: input,
      yearPillar: yearPillar,
      monthPillar: monthPillar,
      dayPillar: dayPillar,
      hourPillar: hourPillar,
      analysis: analysis,
      outputs: outputs,
    );
  }

  Pillar _getPillarFromIndex(
    int index,
    List<HeavenlyStem> stems,
    List<EarthlyBranch> branches,
  ) {
    return Pillar(stem: stems[index % 10], branch: branches[index % 12]);
  }

  EarthlyBranch _getHourBranch(int hour) {
    // 2시간 단위로 지지 배정
    // 23-00: 자, 01-02: 축, 03-04: 인, 05-06: 묘, 07-08: 진,
    // 09-10: 사, 11-12: 오, 13-14: 미, 15-16: 신, 17-18: 유, 19-20: 술, 21-22: 해
    final hourIndex = ((hour + 1) ~/ 2) % 12;
    return EarthlyBranch.values[hourIndex];
  }

  int _getHourStemIndex(HeavenlyStem dayStem, EarthlyBranch hourBranch) {
    // 일간과 시지로부터 시간 계산 (간단한 공식)
    final dayStemIndex = dayStem.index;
    final hourBranchIndex = hourBranch.index;
    return (dayStemIndex * 2 + hourBranchIndex) % 10;
  }

  FiveElementsCount _calculateFiveElements(List<Pillar> pillars) {
    int wood = 0, fire = 0, earth = 0, metal = 0, water = 0;

    for (final pillar in pillars) {
      final stemElement = _getStemElement(pillar.stem);
      final branchElement = _getBranchElement(pillar.branch);

      switch (stemElement) {
        case FiveElement.wood:
          wood++;
          break;
        case FiveElement.fire:
          fire++;
          break;
        case FiveElement.earth:
          earth++;
          break;
        case FiveElement.metal:
          metal++;
          break;
        case FiveElement.water:
          water++;
          break;
      }

      switch (branchElement) {
        case FiveElement.wood:
          wood++;
          break;
        case FiveElement.fire:
          fire++;
          break;
        case FiveElement.earth:
          earth++;
          break;
        case FiveElement.metal:
          metal++;
          break;
        case FiveElement.water:
          water++;
          break;
      }
    }

    return FiveElementsCount(
      wood: wood,
      fire: fire,
      earth: earth,
      metal: metal,
      water: water,
    );
  }

  FiveElement _getStemElement(HeavenlyStem stem) {
    // 천간 오행 배정
    switch (stem) {
      case HeavenlyStem.jia:
      case HeavenlyStem.yi:
        return FiveElement.wood;
      case HeavenlyStem.bing:
      case HeavenlyStem.ding:
        return FiveElement.fire;
      case HeavenlyStem.wu:
      case HeavenlyStem.ji:
        return FiveElement.earth;
      case HeavenlyStem.geng:
      case HeavenlyStem.xin:
        return FiveElement.metal;
      case HeavenlyStem.ren:
      case HeavenlyStem.gui:
        return FiveElement.water;
    }
  }

  FiveElement _getBranchElement(EarthlyBranch branch) {
    // 지지 오행 배정
    switch (branch) {
      case EarthlyBranch.yin:
      case EarthlyBranch.mao:
        return FiveElement.wood;
      case EarthlyBranch.si:
      case EarthlyBranch.wu:
        return FiveElement.fire;
      case EarthlyBranch.chen:
      case EarthlyBranch.wei:
      case EarthlyBranch.xu:
      case EarthlyBranch.chou:
        return FiveElement.earth;
      case EarthlyBranch.shen:
      case EarthlyBranch.you:
        return FiveElement.metal;
      case EarthlyBranch.hai:
      case EarthlyBranch.zi:
        return FiveElement.water;
    }
  }

  List<TenGod> _calculateDominantTenGods(
    HeavenlyStem dayMaster,
    List<Pillar> pillars,
  ) {
    // 플레이스홀더: 간단한 휴리스틱
    final dayMasterElement = _getStemElement(dayMaster);
    final tenGods = <TenGod>[];

    for (final pillar in pillars) {
      final stemElement = _getStemElement(pillar.stem);
      // 간단한 관계 기반 십신 판단 (실제로는 더 복잡함)
      if (stemElement == dayMasterElement) {
        tenGods.add(TenGod.biJian);
      } else {
        // 간단한 예시
        tenGods.add(TenGod.zhengCai);
      }
    }

    // 가장 많이 나타나는 십신 반환
    final counts = <TenGod, int>{};
    for (final tenGod in tenGods) {
      counts[tenGod] = (counts[tenGod] ?? 0) + 1;
    }

    final sorted = counts.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));

    return sorted.take(3).map((e) => e.key).toList();
  }

  List<String> _calculateInteractions(List<Pillar> pillars) {
    final interactions = <String>[];

    // 상충 검사 (자-오, 축-미, 인-신, 묘-유, 진-술, 사-해)
    final clashes = [
      {EarthlyBranch.zi, EarthlyBranch.wu},
      {EarthlyBranch.chou, EarthlyBranch.wei},
      {EarthlyBranch.yin, EarthlyBranch.shen},
      {EarthlyBranch.mao, EarthlyBranch.you},
      {EarthlyBranch.chen, EarthlyBranch.xu},
      {EarthlyBranch.si, EarthlyBranch.hai},
    ];

    final branches = pillars.map((p) => p.branch).toList();
    for (final clash in clashes) {
      if (branches.contains(clash.first) && branches.contains(clash.last)) {
        interactions.add(
          '상충: ${_getBranchName(clash.first)}-${_getBranchName(clash.last)}',
        );
      }
    }

    // 같은 지지 반복 검사
    final branchCounts = <EarthlyBranch, int>{};
    for (final branch in branches) {
      branchCounts[branch] = (branchCounts[branch] ?? 0) + 1;
    }
    for (final entry in branchCounts.entries) {
      if (entry.value > 1) {
        interactions.add('${_getBranchName(entry.key)} 중복');
      }
    }

    return interactions;
  }

  String _getBranchName(EarthlyBranch branch) {
    const names = ['자', '축', '인', '묘', '진', '사', '오', '미', '신', '유', '술', '해'];
    return names[branch.index];
  }

  Confidence _calculateConfidence(SajuInput input) {
    final hourIncluded =
        input.timeAccuracy == TimeAccuracy.exact && input.birthTime != null;

    String level;
    String limitations;

    if (hourIncluded && input.calendarType == CalendarType.solar) {
      level = 'medium';
      limitations = '이 결과는 플레이스홀더 엔진으로 생성되었습니다. 실제 명리학 계산과는 다를 수 있습니다.';
    } else if (!hourIncluded) {
      level = 'low';
      limitations =
          '생시 정보가 없어 시주가 제외되었습니다. 더 정확한 분석을 위해서는 생시 정보가 필요합니다. 또한 이 결과는 플레이스홀더 엔진으로 생성되었습니다.';
    } else {
      level = 'low';
      limitations = '음력 변환 및 절기 계산이 정확하지 않을 수 있습니다. 이 결과는 플레이스홀더 엔진으로 생성되었습니다.';
    }

    return Confidence(
      hourPillarIncluded: hourIncluded,
      level: level,
      limitations: limitations,
    );
  }
}
