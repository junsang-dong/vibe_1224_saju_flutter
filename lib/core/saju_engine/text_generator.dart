import '../models/saju_models.dart';

/// 텍스트 생성기
/// 오프라인에서 템플릿 기반으로 한국어 텍스트를 생성합니다.
class TextGenerator {
  Outputs generate({
    required Analysis analysis,
    required OutputStyle style,
    required bool hourIncluded,
  }) {
    final dayMasterElement = _getElementFromStem(analysis.dayMaster);
    final elementCounts = analysis.fiveElementsCount;
    final dominantTenGods = analysis.dominantTenGods;

    // 요약 생성
    final summary = _generateSummary(
      dayMasterElement,
      elementCounts,
      dominantTenGods,
      style,
    );

    // 상세 섹션 생성
    final detailSections = _generateDetailSections(
      dayMasterElement,
      elementCounts,
      dominantTenGods,
      analysis.interactions,
      style,
    );

    // 면책 조항
    final disclaimer =
        '본 사주 풀이는 참고용이며, 중요한 의사결정의 근거가 되지 않습니다. '
        '현재 버전은 플레이스홀더 엔진을 사용하며, 실제 명리학 계산과는 다를 수 있습니다. '
        '${hourIncluded ? '' : '생시 정보가 없어 시주가 제외되었습니다. '}'
        '의료, 법률, 재정 등 중요한 결정은 전문가의 조언을 구하시기 바랍니다.';

    return Outputs(
      summary: summary,
      detailSections: detailSections,
      disclaimer: disclaimer,
    );
  }

  Summary _generateSummary(
    FiveElement dayMasterElement,
    FiveElementsCount elementCounts,
    List<TenGod> dominantTenGods,
    OutputStyle style,
  ) {
    final oneLiner = _getOneLiner(dayMasterElement, style);
    final keywords = _getKeywords(dayMasterElement, elementCounts);
    final strengths = _getStrengths(dayMasterElement, elementCounts, style);
    final risks = _getRisks(dayMasterElement, elementCounts, style);

    return Summary(
      oneLiner: oneLiner,
      keywords: keywords,
      strengths: strengths,
      risks: risks,
    );
  }

  String _getOneLiner(FiveElement element, OutputStyle style) {
    const lines = {
      FiveElement.wood: '목(木) 기운이 강한 성향을 보입니다.',
      FiveElement.fire: '화(火) 기운이 강한 성향을 보입니다.',
      FiveElement.earth: '토(土) 기운이 강한 성향을 보입니다.',
      FiveElement.metal: '금(金) 기운이 강한 성향을 보입니다.',
      FiveElement.water: '수(水) 기운이 강한 성향을 보입니다.',
    };

    final base = lines[element] ?? '균형잡힌 기운을 보입니다.';

    if (style == OutputStyle.concise) {
      return base;
    } else if (style == OutputStyle.balanced) {
      return '$base 이 기운은 개인의 성향과 잠재력을 나타냅니다.';
    } else {
      return '$base 이 기운은 개인의 성향과 잠재력을 나타내며, '
          '생활 전반에 걸쳐 영향을 미칠 수 있습니다. '
          '다만 이는 참고용 정보이며, 개인의 노력과 선택이 더 중요합니다.';
    }
  }

  List<String> _getKeywords(FiveElement element, FiveElementsCount counts) {
    final keywords = <String>[];

    // 일간 오행 키워드
    switch (element) {
      case FiveElement.wood:
        keywords.addAll(['성장', '창의', '유연성']);
        break;
      case FiveElement.fire:
        keywords.addAll(['열정', '활동', '표현']);
        break;
      case FiveElement.earth:
        keywords.addAll(['안정', '신뢰', '실용']);
        break;
      case FiveElement.metal:
        keywords.addAll(['정리', '결단', '원칙']);
        break;
      case FiveElement.water:
        keywords.addAll(['적응', '지혜', '유동성']);
        break;
    }

    // 오행 균형 기반 추가 키워드
    final total =
        counts.wood + counts.fire + counts.earth + counts.metal + counts.water;
    if (total > 0) {
      if (counts.wood > total / 5) keywords.add('목 기운');
      if (counts.fire > total / 5) keywords.add('화 기운');
      if (counts.earth > total / 5) keywords.add('토 기운');
      if (counts.metal > total / 5) keywords.add('금 기운');
      if (counts.water > total / 5) keywords.add('수 기운');
    }

    return keywords.take(5).toList();
  }

  List<String> _getStrengths(
    FiveElement element,
    FiveElementsCount counts,
    OutputStyle style,
  ) {
    final strengths = <String>[];

    switch (element) {
      case FiveElement.wood:
        strengths.add('새로운 시작과 성장에 적합한 기운');
        if (style != OutputStyle.concise) {
          strengths.add('창의적 사고와 유연한 대응 능력');
        }
        if (style == OutputStyle.detailed) {
          strengths.add('변화하는 환경에 잘 적응하는 특성');
        }
        break;
      case FiveElement.fire:
        strengths.add('열정과 추진력이 뛰어난 기운');
        if (style != OutputStyle.concise) {
          strengths.add('명확한 목표 의식과 표현력');
        }
        if (style == OutputStyle.detailed) {
          strengths.add('사람들과의 소통과 네트워킹에 유리');
        }
        break;
      case FiveElement.earth:
        strengths.add('안정적이고 신뢰할 수 있는 기운');
        if (style != OutputStyle.concise) {
          strengths.add('실용적 사고와 꾸준한 노력');
        }
        if (style == OutputStyle.detailed) {
          strengths.add('장기적인 계획과 실행에 적합');
        }
        break;
      case FiveElement.metal:
        strengths.add('체계적이고 원칙적인 기운');
        if (style != OutputStyle.concise) {
          strengths.add('명확한 판단력과 정리 능력');
        }
        if (style == OutputStyle.detailed) {
          strengths.add('효율성과 질서를 중시하는 특성');
        }
        break;
      case FiveElement.water:
        strengths.add('적응력과 지혜가 있는 기운');
        if (style != OutputStyle.concise) {
          strengths.add('유연한 사고와 통찰력');
        }
        if (style == OutputStyle.detailed) {
          strengths.add('다양한 상황에 맞춰 대응하는 능력');
        }
        break;
    }

    return strengths;
  }

  List<String> _getRisks(
    FiveElement element,
    FiveElementsCount counts,
    OutputStyle style,
  ) {
    final risks = <String>[];

    switch (element) {
      case FiveElement.wood:
        risks.add('너무 급하게 진행하려는 경향');
        if (style != OutputStyle.concise) {
          risks.add('인내심이 부족할 수 있음');
        }
        break;
      case FiveElement.fire:
        risks.add('과도한 열정으로 인한 소진');
        if (style != OutputStyle.concise) {
          risks.add('성급한 판단을 주의');
        }
        break;
      case FiveElement.earth:
        risks.add('변화에 둔감할 수 있음');
        if (style != OutputStyle.concise) {
          risks.add('너무 보수적인 접근');
        }
        break;
      case FiveElement.metal:
        risks.add('너무 경직된 사고');
        if (style != OutputStyle.concise) {
          risks.add('유연성 부족');
        }
        break;
      case FiveElement.water:
        risks.add('결정을 미루는 경향');
        if (style != OutputStyle.concise) {
          risks.add('명확한 방향성 부족');
        }
        break;
    }

    return risks;
  }

  DetailSections _generateDetailSections(
    FiveElement dayMasterElement,
    FiveElementsCount elementCounts,
    List<TenGod> dominantTenGods,
    List<String> interactions,
    OutputStyle style,
  ) {
    return DetailSections(
      personality: _generatePersonality(dayMasterElement, style),
      careerWealth: _generateCareerWealth(dayMasterElement, style),
      relationships: _generateRelationships(dayMasterElement, style),
      health: _generateHealth(dayMasterElement, style),
      timing: _generateTiming(dayMasterElement, interactions, style),
    );
  }

  String _generatePersonality(FiveElement element, OutputStyle style) {
    const base = {
      FiveElement.wood: '성장과 발전을 추구하는 성향이 강합니다.',
      FiveElement.fire: '열정적이고 활동적인 성향을 보입니다.',
      FiveElement.earth: '안정적이고 신뢰할 수 있는 성향입니다.',
      FiveElement.metal: '체계적이고 원칙적인 성향을 가집니다.',
      FiveElement.water: '유연하고 적응력이 뛰어난 성향입니다.',
    };

    final text = base[element] ?? '균형잡힌 성향을 보입니다.';

    if (style == OutputStyle.concise) {
      return text;
    } else if (style == OutputStyle.balanced) {
      return '$text 이러한 성향은 일상 생활과 대인관계에 영향을 미칠 수 있습니다. '
          '자신의 특성을 이해하고 활용하는 것이 중요합니다.';
    } else {
      return '$text 이러한 성향은 일상 생활과 대인관계에 영향을 미칠 수 있습니다. '
          '자신의 특성을 이해하고 활용하는 것이 중요합니다. '
          '다만 성향은 고정된 것이 아니며, 환경과 노력에 따라 변화할 수 있습니다. '
          '참고용 정보로 활용하시기 바랍니다.';
    }
  }

  String _generateCareerWealth(FiveElement element, OutputStyle style) {
    const base = {
      FiveElement.wood: '창의적이고 발전적인 분야에 적합합니다.',
      FiveElement.fire: '소통과 표현이 중요한 분야에 적합합니다.',
      FiveElement.earth: '안정적이고 실용적인 분야에 적합합니다.',
      FiveElement.metal: '체계적이고 정확성이 중요한 분야에 적합합니다.',
      FiveElement.water: '유연하고 적응이 필요한 분야에 적합합니다.',
    };

    final text = base[element] ?? '다양한 분야에서 가능성을 보입니다.';

    if (style == OutputStyle.concise) {
      return text;
    } else if (style == OutputStyle.balanced) {
      return '$text 재물 운은 꾸준한 노력과 계획적인 접근을 통해 개선될 수 있습니다. '
          '자신의 강점을 살린 직업 선택이 중요합니다.';
    } else {
      return '$text 재물 운은 꾸준한 노력과 계획적인 접근을 통해 개선될 수 있습니다. '
          '자신의 강점을 살린 직업 선택이 중요합니다. '
          '급한 수익보다는 장기적인 관점에서 안정적인 수입원을 만드는 것이 좋습니다. '
          '다만 이는 참고용 정보이며, 실제 직업 선택은 개인의 관심사와 능력을 고려해야 합니다.';
    }
  }

  String _generateRelationships(FiveElement element, OutputStyle style) {
    const base = {
      FiveElement.wood: '성장을 함께 추구하는 관계를 선호합니다.',
      FiveElement.fire: '열정적이고 활기찬 관계를 좋아합니다.',
      FiveElement.earth: '안정적이고 신뢰할 수 있는 관계를 중시합니다.',
      FiveElement.metal: '명확하고 원칙적인 관계를 선호합니다.',
      FiveElement.water: '유연하고 조화로운 관계를 추구합니다.',
    };

    final text = base[element] ?? '균형잡힌 관계를 추구합니다.';

    if (style == OutputStyle.concise) {
      return text;
    } else if (style == OutputStyle.balanced) {
      return '$text 상호 존중과 이해가 중요한 관계를 만들어갑니다. '
          '소통을 통해 관계를 발전시킬 수 있습니다.';
    } else {
      return '$text 상호 존중과 이해가 중요한 관계를 만들어갑니다. '
          '소통을 통해 관계를 발전시킬 수 있습니다. '
          '다양한 사람들과의 교류를 통해 시야를 넓히는 것도 도움이 됩니다. '
          '다만 관계는 상호작용이므로, 상대방의 입장도 고려하는 것이 중요합니다.';
    }
  }

  String _generateHealth(FiveElement element, OutputStyle style) {
    const base = {
      FiveElement.wood: '간과 담, 눈 건강에 주의가 필요합니다.',
      FiveElement.fire: '심장과 소장, 혈액 순환에 주의가 필요합니다.',
      FiveElement.earth: '비장과 위, 소화기 건강에 주의가 필요합니다.',
      FiveElement.metal: '폐와 대장, 호흡기 건강에 주의가 필요합니다.',
      FiveElement.water: '신장과 방광, 뼈 건강에 주의가 필요합니다.',
    };

    final text = base[element] ?? '전반적인 건강 관리가 중요합니다.';

    if (style == OutputStyle.concise) {
      return text;
    } else if (style == OutputStyle.balanced) {
      return '$text 규칙적인 생활과 적절한 운동을 통해 건강을 유지할 수 있습니다. '
          '스트레스 관리도 중요합니다.';
    } else {
      return '$text 규칙적인 생활과 적절한 운동을 통해 건강을 유지할 수 있습니다. '
          '스트레스 관리도 중요합니다. '
          '정기적인 건강 검진을 받고, 몸의 신호에 주의를 기울이는 것이 좋습니다. '
          '다만 이는 참고용 정보이며, 실제 건강 문제는 전문의의 진단을 받아야 합니다.';
    }
  }

  String _generateTiming(
    FiveElement element,
    List<String> interactions,
    OutputStyle style,
  ) {
    String text =
        '변화의 시기에는 신중한 판단이 필요합니다. '
        '중요한 결정은 충분한 고민 후에 내리는 것이 좋습니다.';

    if (interactions.isNotEmpty) {
      text += ' ${interactions.join(', ')} 등의 상호작용이 있어 주의가 필요합니다.';
    }

    if (style == OutputStyle.detailed) {
      text +=
          ' 각 해와 달의 기운 변화에 따라 운세가 달라질 수 있습니다. '
          '하지만 개인의 노력과 선택이 운세보다 더 중요합니다.';
    }

    return text;
  }

  FiveElement _getElementFromStem(HeavenlyStem stem) {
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
}
