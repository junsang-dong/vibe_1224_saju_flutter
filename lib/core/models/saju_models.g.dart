// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'saju_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$PillarImpl _$$PillarImplFromJson(Map<String, dynamic> json) => _$PillarImpl(
      stem: $enumDecode(_$HeavenlyStemEnumMap, json['stem']),
      branch: $enumDecode(_$EarthlyBranchEnumMap, json['branch']),
    );

Map<String, dynamic> _$$PillarImplToJson(_$PillarImpl instance) =>
    <String, dynamic>{
      'stem': _$HeavenlyStemEnumMap[instance.stem]!,
      'branch': _$EarthlyBranchEnumMap[instance.branch]!,
    };

const _$HeavenlyStemEnumMap = {
  HeavenlyStem.jia: 'jia',
  HeavenlyStem.yi: 'yi',
  HeavenlyStem.bing: 'bing',
  HeavenlyStem.ding: 'ding',
  HeavenlyStem.wu: 'wu',
  HeavenlyStem.ji: 'ji',
  HeavenlyStem.geng: 'geng',
  HeavenlyStem.xin: 'xin',
  HeavenlyStem.ren: 'ren',
  HeavenlyStem.gui: 'gui',
};

const _$EarthlyBranchEnumMap = {
  EarthlyBranch.zi: 'zi',
  EarthlyBranch.chou: 'chou',
  EarthlyBranch.yin: 'yin',
  EarthlyBranch.mao: 'mao',
  EarthlyBranch.chen: 'chen',
  EarthlyBranch.si: 'si',
  EarthlyBranch.wu: 'wu',
  EarthlyBranch.wei: 'wei',
  EarthlyBranch.shen: 'shen',
  EarthlyBranch.you: 'you',
  EarthlyBranch.xu: 'xu',
  EarthlyBranch.hai: 'hai',
};

_$SajuInputImpl _$$SajuInputImplFromJson(Map<String, dynamic> json) =>
    _$SajuInputImpl(
      name: json['name'] as String?,
      birthDate: DateTime.parse(json['birthDate'] as String),
      birthTime: json['birthTime'] == null
          ? null
          : DateTime.parse(json['birthTime'] as String),
      timeAccuracy: $enumDecode(_$TimeAccuracyEnumMap, json['timeAccuracy']),
      calendarType: $enumDecode(_$CalendarTypeEnumMap, json['calendarType']),
      isLeapMonth: json['isLeapMonth'] as bool? ?? false,
      sex: $enumDecode(_$SexEnumMap, json['sex']),
      outputStyle:
          $enumDecodeNullable(_$OutputStyleEnumMap, json['outputStyle']) ??
              OutputStyle.balanced,
      consentAccepted: json['consentAccepted'] as bool? ?? false,
    );

Map<String, dynamic> _$$SajuInputImplToJson(_$SajuInputImpl instance) =>
    <String, dynamic>{
      'name': instance.name,
      'birthDate': instance.birthDate.toIso8601String(),
      'birthTime': instance.birthTime?.toIso8601String(),
      'timeAccuracy': _$TimeAccuracyEnumMap[instance.timeAccuracy]!,
      'calendarType': _$CalendarTypeEnumMap[instance.calendarType]!,
      'isLeapMonth': instance.isLeapMonth,
      'sex': _$SexEnumMap[instance.sex]!,
      'outputStyle': _$OutputStyleEnumMap[instance.outputStyle]!,
      'consentAccepted': instance.consentAccepted,
    };

const _$TimeAccuracyEnumMap = {
  TimeAccuracy.exact: 'exact',
  TimeAccuracy.unknown: 'unknown',
};

const _$CalendarTypeEnumMap = {
  CalendarType.solar: 'solar',
  CalendarType.lunar: 'lunar',
};

const _$SexEnumMap = {
  Sex.male: 'male',
  Sex.female: 'female',
};

const _$OutputStyleEnumMap = {
  OutputStyle.concise: 'concise',
  OutputStyle.balanced: 'balanced',
  OutputStyle.detailed: 'detailed',
};

_$FiveElementsCountImpl _$$FiveElementsCountImplFromJson(
        Map<String, dynamic> json) =>
    _$FiveElementsCountImpl(
      wood: (json['wood'] as num?)?.toInt() ?? 0,
      fire: (json['fire'] as num?)?.toInt() ?? 0,
      earth: (json['earth'] as num?)?.toInt() ?? 0,
      metal: (json['metal'] as num?)?.toInt() ?? 0,
      water: (json['water'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$$FiveElementsCountImplToJson(
        _$FiveElementsCountImpl instance) =>
    <String, dynamic>{
      'wood': instance.wood,
      'fire': instance.fire,
      'earth': instance.earth,
      'metal': instance.metal,
      'water': instance.water,
    };

_$ConfidenceImpl _$$ConfidenceImplFromJson(Map<String, dynamic> json) =>
    _$ConfidenceImpl(
      hourPillarIncluded: json['hourPillarIncluded'] as bool,
      level: json['level'] as String,
      limitations: json['limitations'] as String,
    );

Map<String, dynamic> _$$ConfidenceImplToJson(_$ConfidenceImpl instance) =>
    <String, dynamic>{
      'hourPillarIncluded': instance.hourPillarIncluded,
      'level': instance.level,
      'limitations': instance.limitations,
    };

_$AnalysisImpl _$$AnalysisImplFromJson(Map<String, dynamic> json) =>
    _$AnalysisImpl(
      dayMaster: $enumDecode(_$HeavenlyStemEnumMap, json['dayMaster']),
      fiveElementsCount: FiveElementsCount.fromJson(
          json['fiveElementsCount'] as Map<String, dynamic>),
      dominantTenGods: (json['dominantTenGods'] as List<dynamic>)
          .map((e) => $enumDecode(_$TenGodEnumMap, e))
          .toList(),
      interactions: (json['interactions'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      confidence:
          Confidence.fromJson(json['confidence'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$AnalysisImplToJson(_$AnalysisImpl instance) =>
    <String, dynamic>{
      'dayMaster': _$HeavenlyStemEnumMap[instance.dayMaster]!,
      'fiveElementsCount': instance.fiveElementsCount,
      'dominantTenGods':
          instance.dominantTenGods.map((e) => _$TenGodEnumMap[e]!).toList(),
      'interactions': instance.interactions,
      'confidence': instance.confidence,
    };

const _$TenGodEnumMap = {
  TenGod.biJian: 'biJian',
  TenGod.jieCai: 'jieCai',
  TenGod.shiShen: 'shiShen',
  TenGod.shangGuan: 'shangGuan',
  TenGod.pianCai: 'pianCai',
  TenGod.zhengCai: 'zhengCai',
  TenGod.pianGuan: 'pianGuan',
  TenGod.zhengGuan: 'zhengGuan',
  TenGod.pianYin: 'pianYin',
  TenGod.zhengYin: 'zhengYin',
};

_$SummaryImpl _$$SummaryImplFromJson(Map<String, dynamic> json) =>
    _$SummaryImpl(
      oneLiner: json['oneLiner'] as String,
      keywords:
          (json['keywords'] as List<dynamic>).map((e) => e as String).toList(),
      strengths:
          (json['strengths'] as List<dynamic>).map((e) => e as String).toList(),
      risks: (json['risks'] as List<dynamic>).map((e) => e as String).toList(),
    );

Map<String, dynamic> _$$SummaryImplToJson(_$SummaryImpl instance) =>
    <String, dynamic>{
      'oneLiner': instance.oneLiner,
      'keywords': instance.keywords,
      'strengths': instance.strengths,
      'risks': instance.risks,
    };

_$DetailSectionsImpl _$$DetailSectionsImplFromJson(Map<String, dynamic> json) =>
    _$DetailSectionsImpl(
      personality: json['personality'] as String,
      careerWealth: json['careerWealth'] as String,
      relationships: json['relationships'] as String,
      health: json['health'] as String,
      timing: json['timing'] as String,
    );

Map<String, dynamic> _$$DetailSectionsImplToJson(
        _$DetailSectionsImpl instance) =>
    <String, dynamic>{
      'personality': instance.personality,
      'careerWealth': instance.careerWealth,
      'relationships': instance.relationships,
      'health': instance.health,
      'timing': instance.timing,
    };

_$OutputsImpl _$$OutputsImplFromJson(Map<String, dynamic> json) =>
    _$OutputsImpl(
      summary: Summary.fromJson(json['summary'] as Map<String, dynamic>),
      detailSections: DetailSections.fromJson(
          json['detailSections'] as Map<String, dynamic>),
      disclaimer: json['disclaimer'] as String,
    );

Map<String, dynamic> _$$OutputsImplToJson(_$OutputsImpl instance) =>
    <String, dynamic>{
      'summary': instance.summary,
      'detailSections': instance.detailSections,
      'disclaimer': instance.disclaimer,
    };

_$SajuReadingImpl _$$SajuReadingImplFromJson(Map<String, dynamic> json) =>
    _$SajuReadingImpl(
      input: SajuInput.fromJson(json['input'] as Map<String, dynamic>),
      yearPillar: Pillar.fromJson(json['yearPillar'] as Map<String, dynamic>),
      monthPillar: Pillar.fromJson(json['monthPillar'] as Map<String, dynamic>),
      dayPillar: Pillar.fromJson(json['dayPillar'] as Map<String, dynamic>),
      hourPillar: json['hourPillar'] == null
          ? null
          : Pillar.fromJson(json['hourPillar'] as Map<String, dynamic>),
      analysis: Analysis.fromJson(json['analysis'] as Map<String, dynamic>),
      outputs: Outputs.fromJson(json['outputs'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$SajuReadingImplToJson(_$SajuReadingImpl instance) =>
    <String, dynamic>{
      'input': instance.input,
      'yearPillar': instance.yearPillar,
      'monthPillar': instance.monthPillar,
      'dayPillar': instance.dayPillar,
      'hourPillar': instance.hourPillar,
      'analysis': instance.analysis,
      'outputs': instance.outputs,
    };

_$StoredReadingImpl _$$StoredReadingImplFromJson(Map<String, dynamic> json) =>
    _$StoredReadingImpl(
      id: json['id'] as String,
      createdAt: DateTime.parse(json['createdAt'] as String),
      input: SajuInput.fromJson(json['input'] as Map<String, dynamic>),
      reading: SajuReading.fromJson(json['reading'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$StoredReadingImplToJson(_$StoredReadingImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'createdAt': instance.createdAt.toIso8601String(),
      'input': instance.input,
      'reading': instance.reading,
    };
