import 'package:freezed_annotation/freezed_annotation.dart';

part 'saju_models.freezed.dart';
part 'saju_models.g.dart';

// Calendar Type
enum CalendarType {
  solar, // 양력
  lunar, // 음력
}

// Sex
enum Sex {
  male, // 남성
  female, // 여성
}

// Output Style
enum OutputStyle {
  concise, // 간결
  balanced, // 균형
  detailed, // 상세
}

// Time Accuracy
enum TimeAccuracy {
  exact, // 정확
  unknown, // 모름
}

// Five Elements (오행)
enum FiveElement {
  wood, // 목
  fire, // 화
  earth, // 토
  metal, // 금
  water, // 수
}

// Ten Heavenly Stems (천간)
enum HeavenlyStem {
  jia, // 갑
  yi, // 을
  bing, // 병
  ding, // 정
  wu, // 무
  ji, // 기
  geng, // 경
  xin, // 신
  ren, // 임
  gui, // 계
}

// Twelve Earthly Branches (지지)
enum EarthlyBranch {
  zi, // 자
  chou, // 축
  yin, // 인
  mao, // 묘
  chen, // 진
  si, // 사
  wu, // 오
  wei, // 미
  shen, // 신
  you, // 유
  xu, // 술
  hai, // 해
}

// Pillar (주)
@freezed
class Pillar with _$Pillar {
  const factory Pillar({
    required HeavenlyStem stem,
    required EarthlyBranch branch,
  }) = _Pillar;

  factory Pillar.fromJson(Map<String, dynamic> json) => _$PillarFromJson(json);
}

// Saju Input
@freezed
class SajuInput with _$SajuInput {
  const factory SajuInput({
    String? name,
    required DateTime birthDate,
    DateTime? birthTime,
    required TimeAccuracy timeAccuracy,
    required CalendarType calendarType,
    @Default(false) bool isLeapMonth,
    required Sex sex,
    @Default(OutputStyle.balanced) OutputStyle outputStyle,
    @Default(false) bool consentAccepted,
  }) = _SajuInput;

  factory SajuInput.fromJson(Map<String, dynamic> json) =>
      _$SajuInputFromJson(json);
}

// Five Elements Count
@freezed
class FiveElementsCount with _$FiveElementsCount {
  const factory FiveElementsCount({
    @Default(0) int wood,
    @Default(0) int fire,
    @Default(0) int earth,
    @Default(0) int metal,
    @Default(0) int water,
  }) = _FiveElementsCount;

  factory FiveElementsCount.fromJson(Map<String, dynamic> json) =>
      _$FiveElementsCountFromJson(json);
}

// Ten Gods (십신)
enum TenGod {
  biJian, // 비견
  jieCai, // 겁재
  shiShen, // 식신
  shangGuan, // 상관
  pianCai, // 편재
  zhengCai, // 정재
  pianGuan, // 편관
  zhengGuan, // 정관
  pianYin, // 편인
  zhengYin, // 정인
}

// Confidence
@freezed
class Confidence with _$Confidence {
  const factory Confidence({
    required bool hourPillarIncluded,
    required String level, // high, medium, low
    required String limitations,
  }) = _Confidence;

  factory Confidence.fromJson(Map<String, dynamic> json) =>
      _$ConfidenceFromJson(json);
}

// Analysis
@freezed
class Analysis with _$Analysis {
  const factory Analysis({
    required HeavenlyStem dayMaster,
    required FiveElementsCount fiveElementsCount,
    required List<TenGod> dominantTenGods,
    required List<String> interactions, // clashes, combinations, etc.
    required Confidence confidence,
  }) = _Analysis;

  factory Analysis.fromJson(Map<String, dynamic> json) =>
      _$AnalysisFromJson(json);
}

// Summary
@freezed
class Summary with _$Summary {
  const factory Summary({
    required String oneLiner,
    required List<String> keywords,
    required List<String> strengths,
    required List<String> risks,
  }) = _Summary;

  factory Summary.fromJson(Map<String, dynamic> json) =>
      _$SummaryFromJson(json);
}

// Detail Sections
@freezed
class DetailSections with _$DetailSections {
  const factory DetailSections({
    required String personality, // 성향
    required String careerWealth, // 직업/재물
    required String relationships, // 인간관계
    required String health, // 건강
    required String timing, // 타이밍 노트
  }) = _DetailSections;

  factory DetailSections.fromJson(Map<String, dynamic> json) =>
      _$DetailSectionsFromJson(json);
}

// Outputs
@freezed
class Outputs with _$Outputs {
  const factory Outputs({
    required Summary summary,
    required DetailSections detailSections,
    required String disclaimer,
  }) = _Outputs;

  factory Outputs.fromJson(Map<String, dynamic> json) =>
      _$OutputsFromJson(json);
}

// Saju Reading
@freezed
class SajuReading with _$SajuReading {
  const factory SajuReading({
    required SajuInput input,
    required Pillar yearPillar,
    required Pillar monthPillar,
    required Pillar dayPillar,
    Pillar? hourPillar,
    required Analysis analysis,
    required Outputs outputs,
  }) = _SajuReading;

  factory SajuReading.fromJson(Map<String, dynamic> json) =>
      _$SajuReadingFromJson(json);
}

// Stored Reading
@freezed
class StoredReading with _$StoredReading {
  const factory StoredReading({
    required String id,
    required DateTime createdAt,
    required SajuInput input,
    required SajuReading reading,
  }) = _StoredReading;

  factory StoredReading.fromJson(Map<String, dynamic> json) =>
      _$StoredReadingFromJson(json);
}
