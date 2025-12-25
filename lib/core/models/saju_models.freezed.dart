// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'saju_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

Pillar _$PillarFromJson(Map<String, dynamic> json) {
  return _Pillar.fromJson(json);
}

/// @nodoc
mixin _$Pillar {
  HeavenlyStem get stem => throw _privateConstructorUsedError;
  EarthlyBranch get branch => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $PillarCopyWith<Pillar> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PillarCopyWith<$Res> {
  factory $PillarCopyWith(Pillar value, $Res Function(Pillar) then) =
      _$PillarCopyWithImpl<$Res, Pillar>;
  @useResult
  $Res call({HeavenlyStem stem, EarthlyBranch branch});
}

/// @nodoc
class _$PillarCopyWithImpl<$Res, $Val extends Pillar>
    implements $PillarCopyWith<$Res> {
  _$PillarCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? stem = null,
    Object? branch = null,
  }) {
    return _then(_value.copyWith(
      stem: null == stem
          ? _value.stem
          : stem // ignore: cast_nullable_to_non_nullable
              as HeavenlyStem,
      branch: null == branch
          ? _value.branch
          : branch // ignore: cast_nullable_to_non_nullable
              as EarthlyBranch,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$PillarImplCopyWith<$Res> implements $PillarCopyWith<$Res> {
  factory _$$PillarImplCopyWith(
          _$PillarImpl value, $Res Function(_$PillarImpl) then) =
      __$$PillarImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({HeavenlyStem stem, EarthlyBranch branch});
}

/// @nodoc
class __$$PillarImplCopyWithImpl<$Res>
    extends _$PillarCopyWithImpl<$Res, _$PillarImpl>
    implements _$$PillarImplCopyWith<$Res> {
  __$$PillarImplCopyWithImpl(
      _$PillarImpl _value, $Res Function(_$PillarImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? stem = null,
    Object? branch = null,
  }) {
    return _then(_$PillarImpl(
      stem: null == stem
          ? _value.stem
          : stem // ignore: cast_nullable_to_non_nullable
              as HeavenlyStem,
      branch: null == branch
          ? _value.branch
          : branch // ignore: cast_nullable_to_non_nullable
              as EarthlyBranch,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$PillarImpl implements _Pillar {
  const _$PillarImpl({required this.stem, required this.branch});

  factory _$PillarImpl.fromJson(Map<String, dynamic> json) =>
      _$$PillarImplFromJson(json);

  @override
  final HeavenlyStem stem;
  @override
  final EarthlyBranch branch;

  @override
  String toString() {
    return 'Pillar(stem: $stem, branch: $branch)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PillarImpl &&
            (identical(other.stem, stem) || other.stem == stem) &&
            (identical(other.branch, branch) || other.branch == branch));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, stem, branch);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$PillarImplCopyWith<_$PillarImpl> get copyWith =>
      __$$PillarImplCopyWithImpl<_$PillarImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PillarImplToJson(
      this,
    );
  }
}

abstract class _Pillar implements Pillar {
  const factory _Pillar(
      {required final HeavenlyStem stem,
      required final EarthlyBranch branch}) = _$PillarImpl;

  factory _Pillar.fromJson(Map<String, dynamic> json) = _$PillarImpl.fromJson;

  @override
  HeavenlyStem get stem;
  @override
  EarthlyBranch get branch;
  @override
  @JsonKey(ignore: true)
  _$$PillarImplCopyWith<_$PillarImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

SajuInput _$SajuInputFromJson(Map<String, dynamic> json) {
  return _SajuInput.fromJson(json);
}

/// @nodoc
mixin _$SajuInput {
  String? get name => throw _privateConstructorUsedError;
  DateTime get birthDate => throw _privateConstructorUsedError;
  DateTime? get birthTime => throw _privateConstructorUsedError;
  TimeAccuracy get timeAccuracy => throw _privateConstructorUsedError;
  CalendarType get calendarType => throw _privateConstructorUsedError;
  bool get isLeapMonth => throw _privateConstructorUsedError;
  Sex get sex => throw _privateConstructorUsedError;
  OutputStyle get outputStyle => throw _privateConstructorUsedError;
  bool get consentAccepted => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $SajuInputCopyWith<SajuInput> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SajuInputCopyWith<$Res> {
  factory $SajuInputCopyWith(SajuInput value, $Res Function(SajuInput) then) =
      _$SajuInputCopyWithImpl<$Res, SajuInput>;
  @useResult
  $Res call(
      {String? name,
      DateTime birthDate,
      DateTime? birthTime,
      TimeAccuracy timeAccuracy,
      CalendarType calendarType,
      bool isLeapMonth,
      Sex sex,
      OutputStyle outputStyle,
      bool consentAccepted});
}

/// @nodoc
class _$SajuInputCopyWithImpl<$Res, $Val extends SajuInput>
    implements $SajuInputCopyWith<$Res> {
  _$SajuInputCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = freezed,
    Object? birthDate = null,
    Object? birthTime = freezed,
    Object? timeAccuracy = null,
    Object? calendarType = null,
    Object? isLeapMonth = null,
    Object? sex = null,
    Object? outputStyle = null,
    Object? consentAccepted = null,
  }) {
    return _then(_value.copyWith(
      name: freezed == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String?,
      birthDate: null == birthDate
          ? _value.birthDate
          : birthDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      birthTime: freezed == birthTime
          ? _value.birthTime
          : birthTime // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      timeAccuracy: null == timeAccuracy
          ? _value.timeAccuracy
          : timeAccuracy // ignore: cast_nullable_to_non_nullable
              as TimeAccuracy,
      calendarType: null == calendarType
          ? _value.calendarType
          : calendarType // ignore: cast_nullable_to_non_nullable
              as CalendarType,
      isLeapMonth: null == isLeapMonth
          ? _value.isLeapMonth
          : isLeapMonth // ignore: cast_nullable_to_non_nullable
              as bool,
      sex: null == sex
          ? _value.sex
          : sex // ignore: cast_nullable_to_non_nullable
              as Sex,
      outputStyle: null == outputStyle
          ? _value.outputStyle
          : outputStyle // ignore: cast_nullable_to_non_nullable
              as OutputStyle,
      consentAccepted: null == consentAccepted
          ? _value.consentAccepted
          : consentAccepted // ignore: cast_nullable_to_non_nullable
              as bool,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$SajuInputImplCopyWith<$Res>
    implements $SajuInputCopyWith<$Res> {
  factory _$$SajuInputImplCopyWith(
          _$SajuInputImpl value, $Res Function(_$SajuInputImpl) then) =
      __$$SajuInputImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String? name,
      DateTime birthDate,
      DateTime? birthTime,
      TimeAccuracy timeAccuracy,
      CalendarType calendarType,
      bool isLeapMonth,
      Sex sex,
      OutputStyle outputStyle,
      bool consentAccepted});
}

/// @nodoc
class __$$SajuInputImplCopyWithImpl<$Res>
    extends _$SajuInputCopyWithImpl<$Res, _$SajuInputImpl>
    implements _$$SajuInputImplCopyWith<$Res> {
  __$$SajuInputImplCopyWithImpl(
      _$SajuInputImpl _value, $Res Function(_$SajuInputImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = freezed,
    Object? birthDate = null,
    Object? birthTime = freezed,
    Object? timeAccuracy = null,
    Object? calendarType = null,
    Object? isLeapMonth = null,
    Object? sex = null,
    Object? outputStyle = null,
    Object? consentAccepted = null,
  }) {
    return _then(_$SajuInputImpl(
      name: freezed == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String?,
      birthDate: null == birthDate
          ? _value.birthDate
          : birthDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      birthTime: freezed == birthTime
          ? _value.birthTime
          : birthTime // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      timeAccuracy: null == timeAccuracy
          ? _value.timeAccuracy
          : timeAccuracy // ignore: cast_nullable_to_non_nullable
              as TimeAccuracy,
      calendarType: null == calendarType
          ? _value.calendarType
          : calendarType // ignore: cast_nullable_to_non_nullable
              as CalendarType,
      isLeapMonth: null == isLeapMonth
          ? _value.isLeapMonth
          : isLeapMonth // ignore: cast_nullable_to_non_nullable
              as bool,
      sex: null == sex
          ? _value.sex
          : sex // ignore: cast_nullable_to_non_nullable
              as Sex,
      outputStyle: null == outputStyle
          ? _value.outputStyle
          : outputStyle // ignore: cast_nullable_to_non_nullable
              as OutputStyle,
      consentAccepted: null == consentAccepted
          ? _value.consentAccepted
          : consentAccepted // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$SajuInputImpl implements _SajuInput {
  const _$SajuInputImpl(
      {this.name,
      required this.birthDate,
      this.birthTime,
      required this.timeAccuracy,
      required this.calendarType,
      this.isLeapMonth = false,
      required this.sex,
      this.outputStyle = OutputStyle.balanced,
      this.consentAccepted = false});

  factory _$SajuInputImpl.fromJson(Map<String, dynamic> json) =>
      _$$SajuInputImplFromJson(json);

  @override
  final String? name;
  @override
  final DateTime birthDate;
  @override
  final DateTime? birthTime;
  @override
  final TimeAccuracy timeAccuracy;
  @override
  final CalendarType calendarType;
  @override
  @JsonKey()
  final bool isLeapMonth;
  @override
  final Sex sex;
  @override
  @JsonKey()
  final OutputStyle outputStyle;
  @override
  @JsonKey()
  final bool consentAccepted;

  @override
  String toString() {
    return 'SajuInput(name: $name, birthDate: $birthDate, birthTime: $birthTime, timeAccuracy: $timeAccuracy, calendarType: $calendarType, isLeapMonth: $isLeapMonth, sex: $sex, outputStyle: $outputStyle, consentAccepted: $consentAccepted)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SajuInputImpl &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.birthDate, birthDate) ||
                other.birthDate == birthDate) &&
            (identical(other.birthTime, birthTime) ||
                other.birthTime == birthTime) &&
            (identical(other.timeAccuracy, timeAccuracy) ||
                other.timeAccuracy == timeAccuracy) &&
            (identical(other.calendarType, calendarType) ||
                other.calendarType == calendarType) &&
            (identical(other.isLeapMonth, isLeapMonth) ||
                other.isLeapMonth == isLeapMonth) &&
            (identical(other.sex, sex) || other.sex == sex) &&
            (identical(other.outputStyle, outputStyle) ||
                other.outputStyle == outputStyle) &&
            (identical(other.consentAccepted, consentAccepted) ||
                other.consentAccepted == consentAccepted));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      name,
      birthDate,
      birthTime,
      timeAccuracy,
      calendarType,
      isLeapMonth,
      sex,
      outputStyle,
      consentAccepted);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$SajuInputImplCopyWith<_$SajuInputImpl> get copyWith =>
      __$$SajuInputImplCopyWithImpl<_$SajuInputImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SajuInputImplToJson(
      this,
    );
  }
}

abstract class _SajuInput implements SajuInput {
  const factory _SajuInput(
      {final String? name,
      required final DateTime birthDate,
      final DateTime? birthTime,
      required final TimeAccuracy timeAccuracy,
      required final CalendarType calendarType,
      final bool isLeapMonth,
      required final Sex sex,
      final OutputStyle outputStyle,
      final bool consentAccepted}) = _$SajuInputImpl;

  factory _SajuInput.fromJson(Map<String, dynamic> json) =
      _$SajuInputImpl.fromJson;

  @override
  String? get name;
  @override
  DateTime get birthDate;
  @override
  DateTime? get birthTime;
  @override
  TimeAccuracy get timeAccuracy;
  @override
  CalendarType get calendarType;
  @override
  bool get isLeapMonth;
  @override
  Sex get sex;
  @override
  OutputStyle get outputStyle;
  @override
  bool get consentAccepted;
  @override
  @JsonKey(ignore: true)
  _$$SajuInputImplCopyWith<_$SajuInputImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

FiveElementsCount _$FiveElementsCountFromJson(Map<String, dynamic> json) {
  return _FiveElementsCount.fromJson(json);
}

/// @nodoc
mixin _$FiveElementsCount {
  int get wood => throw _privateConstructorUsedError;
  int get fire => throw _privateConstructorUsedError;
  int get earth => throw _privateConstructorUsedError;
  int get metal => throw _privateConstructorUsedError;
  int get water => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $FiveElementsCountCopyWith<FiveElementsCount> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $FiveElementsCountCopyWith<$Res> {
  factory $FiveElementsCountCopyWith(
          FiveElementsCount value, $Res Function(FiveElementsCount) then) =
      _$FiveElementsCountCopyWithImpl<$Res, FiveElementsCount>;
  @useResult
  $Res call({int wood, int fire, int earth, int metal, int water});
}

/// @nodoc
class _$FiveElementsCountCopyWithImpl<$Res, $Val extends FiveElementsCount>
    implements $FiveElementsCountCopyWith<$Res> {
  _$FiveElementsCountCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? wood = null,
    Object? fire = null,
    Object? earth = null,
    Object? metal = null,
    Object? water = null,
  }) {
    return _then(_value.copyWith(
      wood: null == wood
          ? _value.wood
          : wood // ignore: cast_nullable_to_non_nullable
              as int,
      fire: null == fire
          ? _value.fire
          : fire // ignore: cast_nullable_to_non_nullable
              as int,
      earth: null == earth
          ? _value.earth
          : earth // ignore: cast_nullable_to_non_nullable
              as int,
      metal: null == metal
          ? _value.metal
          : metal // ignore: cast_nullable_to_non_nullable
              as int,
      water: null == water
          ? _value.water
          : water // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$FiveElementsCountImplCopyWith<$Res>
    implements $FiveElementsCountCopyWith<$Res> {
  factory _$$FiveElementsCountImplCopyWith(_$FiveElementsCountImpl value,
          $Res Function(_$FiveElementsCountImpl) then) =
      __$$FiveElementsCountImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int wood, int fire, int earth, int metal, int water});
}

/// @nodoc
class __$$FiveElementsCountImplCopyWithImpl<$Res>
    extends _$FiveElementsCountCopyWithImpl<$Res, _$FiveElementsCountImpl>
    implements _$$FiveElementsCountImplCopyWith<$Res> {
  __$$FiveElementsCountImplCopyWithImpl(_$FiveElementsCountImpl _value,
      $Res Function(_$FiveElementsCountImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? wood = null,
    Object? fire = null,
    Object? earth = null,
    Object? metal = null,
    Object? water = null,
  }) {
    return _then(_$FiveElementsCountImpl(
      wood: null == wood
          ? _value.wood
          : wood // ignore: cast_nullable_to_non_nullable
              as int,
      fire: null == fire
          ? _value.fire
          : fire // ignore: cast_nullable_to_non_nullable
              as int,
      earth: null == earth
          ? _value.earth
          : earth // ignore: cast_nullable_to_non_nullable
              as int,
      metal: null == metal
          ? _value.metal
          : metal // ignore: cast_nullable_to_non_nullable
              as int,
      water: null == water
          ? _value.water
          : water // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$FiveElementsCountImpl implements _FiveElementsCount {
  const _$FiveElementsCountImpl(
      {this.wood = 0,
      this.fire = 0,
      this.earth = 0,
      this.metal = 0,
      this.water = 0});

  factory _$FiveElementsCountImpl.fromJson(Map<String, dynamic> json) =>
      _$$FiveElementsCountImplFromJson(json);

  @override
  @JsonKey()
  final int wood;
  @override
  @JsonKey()
  final int fire;
  @override
  @JsonKey()
  final int earth;
  @override
  @JsonKey()
  final int metal;
  @override
  @JsonKey()
  final int water;

  @override
  String toString() {
    return 'FiveElementsCount(wood: $wood, fire: $fire, earth: $earth, metal: $metal, water: $water)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FiveElementsCountImpl &&
            (identical(other.wood, wood) || other.wood == wood) &&
            (identical(other.fire, fire) || other.fire == fire) &&
            (identical(other.earth, earth) || other.earth == earth) &&
            (identical(other.metal, metal) || other.metal == metal) &&
            (identical(other.water, water) || other.water == water));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, wood, fire, earth, metal, water);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$FiveElementsCountImplCopyWith<_$FiveElementsCountImpl> get copyWith =>
      __$$FiveElementsCountImplCopyWithImpl<_$FiveElementsCountImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$FiveElementsCountImplToJson(
      this,
    );
  }
}

abstract class _FiveElementsCount implements FiveElementsCount {
  const factory _FiveElementsCount(
      {final int wood,
      final int fire,
      final int earth,
      final int metal,
      final int water}) = _$FiveElementsCountImpl;

  factory _FiveElementsCount.fromJson(Map<String, dynamic> json) =
      _$FiveElementsCountImpl.fromJson;

  @override
  int get wood;
  @override
  int get fire;
  @override
  int get earth;
  @override
  int get metal;
  @override
  int get water;
  @override
  @JsonKey(ignore: true)
  _$$FiveElementsCountImplCopyWith<_$FiveElementsCountImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

Confidence _$ConfidenceFromJson(Map<String, dynamic> json) {
  return _Confidence.fromJson(json);
}

/// @nodoc
mixin _$Confidence {
  bool get hourPillarIncluded => throw _privateConstructorUsedError;
  String get level => throw _privateConstructorUsedError; // high, medium, low
  String get limitations => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $ConfidenceCopyWith<Confidence> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ConfidenceCopyWith<$Res> {
  factory $ConfidenceCopyWith(
          Confidence value, $Res Function(Confidence) then) =
      _$ConfidenceCopyWithImpl<$Res, Confidence>;
  @useResult
  $Res call({bool hourPillarIncluded, String level, String limitations});
}

/// @nodoc
class _$ConfidenceCopyWithImpl<$Res, $Val extends Confidence>
    implements $ConfidenceCopyWith<$Res> {
  _$ConfidenceCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? hourPillarIncluded = null,
    Object? level = null,
    Object? limitations = null,
  }) {
    return _then(_value.copyWith(
      hourPillarIncluded: null == hourPillarIncluded
          ? _value.hourPillarIncluded
          : hourPillarIncluded // ignore: cast_nullable_to_non_nullable
              as bool,
      level: null == level
          ? _value.level
          : level // ignore: cast_nullable_to_non_nullable
              as String,
      limitations: null == limitations
          ? _value.limitations
          : limitations // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ConfidenceImplCopyWith<$Res>
    implements $ConfidenceCopyWith<$Res> {
  factory _$$ConfidenceImplCopyWith(
          _$ConfidenceImpl value, $Res Function(_$ConfidenceImpl) then) =
      __$$ConfidenceImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({bool hourPillarIncluded, String level, String limitations});
}

/// @nodoc
class __$$ConfidenceImplCopyWithImpl<$Res>
    extends _$ConfidenceCopyWithImpl<$Res, _$ConfidenceImpl>
    implements _$$ConfidenceImplCopyWith<$Res> {
  __$$ConfidenceImplCopyWithImpl(
      _$ConfidenceImpl _value, $Res Function(_$ConfidenceImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? hourPillarIncluded = null,
    Object? level = null,
    Object? limitations = null,
  }) {
    return _then(_$ConfidenceImpl(
      hourPillarIncluded: null == hourPillarIncluded
          ? _value.hourPillarIncluded
          : hourPillarIncluded // ignore: cast_nullable_to_non_nullable
              as bool,
      level: null == level
          ? _value.level
          : level // ignore: cast_nullable_to_non_nullable
              as String,
      limitations: null == limitations
          ? _value.limitations
          : limitations // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ConfidenceImpl implements _Confidence {
  const _$ConfidenceImpl(
      {required this.hourPillarIncluded,
      required this.level,
      required this.limitations});

  factory _$ConfidenceImpl.fromJson(Map<String, dynamic> json) =>
      _$$ConfidenceImplFromJson(json);

  @override
  final bool hourPillarIncluded;
  @override
  final String level;
// high, medium, low
  @override
  final String limitations;

  @override
  String toString() {
    return 'Confidence(hourPillarIncluded: $hourPillarIncluded, level: $level, limitations: $limitations)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ConfidenceImpl &&
            (identical(other.hourPillarIncluded, hourPillarIncluded) ||
                other.hourPillarIncluded == hourPillarIncluded) &&
            (identical(other.level, level) || other.level == level) &&
            (identical(other.limitations, limitations) ||
                other.limitations == limitations));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, hourPillarIncluded, level, limitations);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ConfidenceImplCopyWith<_$ConfidenceImpl> get copyWith =>
      __$$ConfidenceImplCopyWithImpl<_$ConfidenceImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ConfidenceImplToJson(
      this,
    );
  }
}

abstract class _Confidence implements Confidence {
  const factory _Confidence(
      {required final bool hourPillarIncluded,
      required final String level,
      required final String limitations}) = _$ConfidenceImpl;

  factory _Confidence.fromJson(Map<String, dynamic> json) =
      _$ConfidenceImpl.fromJson;

  @override
  bool get hourPillarIncluded;
  @override
  String get level;
  @override // high, medium, low
  String get limitations;
  @override
  @JsonKey(ignore: true)
  _$$ConfidenceImplCopyWith<_$ConfidenceImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

Analysis _$AnalysisFromJson(Map<String, dynamic> json) {
  return _Analysis.fromJson(json);
}

/// @nodoc
mixin _$Analysis {
  HeavenlyStem get dayMaster => throw _privateConstructorUsedError;
  FiveElementsCount get fiveElementsCount => throw _privateConstructorUsedError;
  List<TenGod> get dominantTenGods => throw _privateConstructorUsedError;
  List<String> get interactions =>
      throw _privateConstructorUsedError; // clashes, combinations, etc.
  Confidence get confidence => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $AnalysisCopyWith<Analysis> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AnalysisCopyWith<$Res> {
  factory $AnalysisCopyWith(Analysis value, $Res Function(Analysis) then) =
      _$AnalysisCopyWithImpl<$Res, Analysis>;
  @useResult
  $Res call(
      {HeavenlyStem dayMaster,
      FiveElementsCount fiveElementsCount,
      List<TenGod> dominantTenGods,
      List<String> interactions,
      Confidence confidence});

  $FiveElementsCountCopyWith<$Res> get fiveElementsCount;
  $ConfidenceCopyWith<$Res> get confidence;
}

/// @nodoc
class _$AnalysisCopyWithImpl<$Res, $Val extends Analysis>
    implements $AnalysisCopyWith<$Res> {
  _$AnalysisCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? dayMaster = null,
    Object? fiveElementsCount = null,
    Object? dominantTenGods = null,
    Object? interactions = null,
    Object? confidence = null,
  }) {
    return _then(_value.copyWith(
      dayMaster: null == dayMaster
          ? _value.dayMaster
          : dayMaster // ignore: cast_nullable_to_non_nullable
              as HeavenlyStem,
      fiveElementsCount: null == fiveElementsCount
          ? _value.fiveElementsCount
          : fiveElementsCount // ignore: cast_nullable_to_non_nullable
              as FiveElementsCount,
      dominantTenGods: null == dominantTenGods
          ? _value.dominantTenGods
          : dominantTenGods // ignore: cast_nullable_to_non_nullable
              as List<TenGod>,
      interactions: null == interactions
          ? _value.interactions
          : interactions // ignore: cast_nullable_to_non_nullable
              as List<String>,
      confidence: null == confidence
          ? _value.confidence
          : confidence // ignore: cast_nullable_to_non_nullable
              as Confidence,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $FiveElementsCountCopyWith<$Res> get fiveElementsCount {
    return $FiveElementsCountCopyWith<$Res>(_value.fiveElementsCount, (value) {
      return _then(_value.copyWith(fiveElementsCount: value) as $Val);
    });
  }

  @override
  @pragma('vm:prefer-inline')
  $ConfidenceCopyWith<$Res> get confidence {
    return $ConfidenceCopyWith<$Res>(_value.confidence, (value) {
      return _then(_value.copyWith(confidence: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$AnalysisImplCopyWith<$Res>
    implements $AnalysisCopyWith<$Res> {
  factory _$$AnalysisImplCopyWith(
          _$AnalysisImpl value, $Res Function(_$AnalysisImpl) then) =
      __$$AnalysisImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {HeavenlyStem dayMaster,
      FiveElementsCount fiveElementsCount,
      List<TenGod> dominantTenGods,
      List<String> interactions,
      Confidence confidence});

  @override
  $FiveElementsCountCopyWith<$Res> get fiveElementsCount;
  @override
  $ConfidenceCopyWith<$Res> get confidence;
}

/// @nodoc
class __$$AnalysisImplCopyWithImpl<$Res>
    extends _$AnalysisCopyWithImpl<$Res, _$AnalysisImpl>
    implements _$$AnalysisImplCopyWith<$Res> {
  __$$AnalysisImplCopyWithImpl(
      _$AnalysisImpl _value, $Res Function(_$AnalysisImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? dayMaster = null,
    Object? fiveElementsCount = null,
    Object? dominantTenGods = null,
    Object? interactions = null,
    Object? confidence = null,
  }) {
    return _then(_$AnalysisImpl(
      dayMaster: null == dayMaster
          ? _value.dayMaster
          : dayMaster // ignore: cast_nullable_to_non_nullable
              as HeavenlyStem,
      fiveElementsCount: null == fiveElementsCount
          ? _value.fiveElementsCount
          : fiveElementsCount // ignore: cast_nullable_to_non_nullable
              as FiveElementsCount,
      dominantTenGods: null == dominantTenGods
          ? _value._dominantTenGods
          : dominantTenGods // ignore: cast_nullable_to_non_nullable
              as List<TenGod>,
      interactions: null == interactions
          ? _value._interactions
          : interactions // ignore: cast_nullable_to_non_nullable
              as List<String>,
      confidence: null == confidence
          ? _value.confidence
          : confidence // ignore: cast_nullable_to_non_nullable
              as Confidence,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$AnalysisImpl implements _Analysis {
  const _$AnalysisImpl(
      {required this.dayMaster,
      required this.fiveElementsCount,
      required final List<TenGod> dominantTenGods,
      required final List<String> interactions,
      required this.confidence})
      : _dominantTenGods = dominantTenGods,
        _interactions = interactions;

  factory _$AnalysisImpl.fromJson(Map<String, dynamic> json) =>
      _$$AnalysisImplFromJson(json);

  @override
  final HeavenlyStem dayMaster;
  @override
  final FiveElementsCount fiveElementsCount;
  final List<TenGod> _dominantTenGods;
  @override
  List<TenGod> get dominantTenGods {
    if (_dominantTenGods is EqualUnmodifiableListView) return _dominantTenGods;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_dominantTenGods);
  }

  final List<String> _interactions;
  @override
  List<String> get interactions {
    if (_interactions is EqualUnmodifiableListView) return _interactions;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_interactions);
  }

// clashes, combinations, etc.
  @override
  final Confidence confidence;

  @override
  String toString() {
    return 'Analysis(dayMaster: $dayMaster, fiveElementsCount: $fiveElementsCount, dominantTenGods: $dominantTenGods, interactions: $interactions, confidence: $confidence)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AnalysisImpl &&
            (identical(other.dayMaster, dayMaster) ||
                other.dayMaster == dayMaster) &&
            (identical(other.fiveElementsCount, fiveElementsCount) ||
                other.fiveElementsCount == fiveElementsCount) &&
            const DeepCollectionEquality()
                .equals(other._dominantTenGods, _dominantTenGods) &&
            const DeepCollectionEquality()
                .equals(other._interactions, _interactions) &&
            (identical(other.confidence, confidence) ||
                other.confidence == confidence));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      dayMaster,
      fiveElementsCount,
      const DeepCollectionEquality().hash(_dominantTenGods),
      const DeepCollectionEquality().hash(_interactions),
      confidence);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$AnalysisImplCopyWith<_$AnalysisImpl> get copyWith =>
      __$$AnalysisImplCopyWithImpl<_$AnalysisImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AnalysisImplToJson(
      this,
    );
  }
}

abstract class _Analysis implements Analysis {
  const factory _Analysis(
      {required final HeavenlyStem dayMaster,
      required final FiveElementsCount fiveElementsCount,
      required final List<TenGod> dominantTenGods,
      required final List<String> interactions,
      required final Confidence confidence}) = _$AnalysisImpl;

  factory _Analysis.fromJson(Map<String, dynamic> json) =
      _$AnalysisImpl.fromJson;

  @override
  HeavenlyStem get dayMaster;
  @override
  FiveElementsCount get fiveElementsCount;
  @override
  List<TenGod> get dominantTenGods;
  @override
  List<String> get interactions;
  @override // clashes, combinations, etc.
  Confidence get confidence;
  @override
  @JsonKey(ignore: true)
  _$$AnalysisImplCopyWith<_$AnalysisImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

Summary _$SummaryFromJson(Map<String, dynamic> json) {
  return _Summary.fromJson(json);
}

/// @nodoc
mixin _$Summary {
  String get oneLiner => throw _privateConstructorUsedError;
  List<String> get keywords => throw _privateConstructorUsedError;
  List<String> get strengths => throw _privateConstructorUsedError;
  List<String> get risks => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $SummaryCopyWith<Summary> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SummaryCopyWith<$Res> {
  factory $SummaryCopyWith(Summary value, $Res Function(Summary) then) =
      _$SummaryCopyWithImpl<$Res, Summary>;
  @useResult
  $Res call(
      {String oneLiner,
      List<String> keywords,
      List<String> strengths,
      List<String> risks});
}

/// @nodoc
class _$SummaryCopyWithImpl<$Res, $Val extends Summary>
    implements $SummaryCopyWith<$Res> {
  _$SummaryCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? oneLiner = null,
    Object? keywords = null,
    Object? strengths = null,
    Object? risks = null,
  }) {
    return _then(_value.copyWith(
      oneLiner: null == oneLiner
          ? _value.oneLiner
          : oneLiner // ignore: cast_nullable_to_non_nullable
              as String,
      keywords: null == keywords
          ? _value.keywords
          : keywords // ignore: cast_nullable_to_non_nullable
              as List<String>,
      strengths: null == strengths
          ? _value.strengths
          : strengths // ignore: cast_nullable_to_non_nullable
              as List<String>,
      risks: null == risks
          ? _value.risks
          : risks // ignore: cast_nullable_to_non_nullable
              as List<String>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$SummaryImplCopyWith<$Res> implements $SummaryCopyWith<$Res> {
  factory _$$SummaryImplCopyWith(
          _$SummaryImpl value, $Res Function(_$SummaryImpl) then) =
      __$$SummaryImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String oneLiner,
      List<String> keywords,
      List<String> strengths,
      List<String> risks});
}

/// @nodoc
class __$$SummaryImplCopyWithImpl<$Res>
    extends _$SummaryCopyWithImpl<$Res, _$SummaryImpl>
    implements _$$SummaryImplCopyWith<$Res> {
  __$$SummaryImplCopyWithImpl(
      _$SummaryImpl _value, $Res Function(_$SummaryImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? oneLiner = null,
    Object? keywords = null,
    Object? strengths = null,
    Object? risks = null,
  }) {
    return _then(_$SummaryImpl(
      oneLiner: null == oneLiner
          ? _value.oneLiner
          : oneLiner // ignore: cast_nullable_to_non_nullable
              as String,
      keywords: null == keywords
          ? _value._keywords
          : keywords // ignore: cast_nullable_to_non_nullable
              as List<String>,
      strengths: null == strengths
          ? _value._strengths
          : strengths // ignore: cast_nullable_to_non_nullable
              as List<String>,
      risks: null == risks
          ? _value._risks
          : risks // ignore: cast_nullable_to_non_nullable
              as List<String>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$SummaryImpl implements _Summary {
  const _$SummaryImpl(
      {required this.oneLiner,
      required final List<String> keywords,
      required final List<String> strengths,
      required final List<String> risks})
      : _keywords = keywords,
        _strengths = strengths,
        _risks = risks;

  factory _$SummaryImpl.fromJson(Map<String, dynamic> json) =>
      _$$SummaryImplFromJson(json);

  @override
  final String oneLiner;
  final List<String> _keywords;
  @override
  List<String> get keywords {
    if (_keywords is EqualUnmodifiableListView) return _keywords;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_keywords);
  }

  final List<String> _strengths;
  @override
  List<String> get strengths {
    if (_strengths is EqualUnmodifiableListView) return _strengths;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_strengths);
  }

  final List<String> _risks;
  @override
  List<String> get risks {
    if (_risks is EqualUnmodifiableListView) return _risks;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_risks);
  }

  @override
  String toString() {
    return 'Summary(oneLiner: $oneLiner, keywords: $keywords, strengths: $strengths, risks: $risks)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SummaryImpl &&
            (identical(other.oneLiner, oneLiner) ||
                other.oneLiner == oneLiner) &&
            const DeepCollectionEquality().equals(other._keywords, _keywords) &&
            const DeepCollectionEquality()
                .equals(other._strengths, _strengths) &&
            const DeepCollectionEquality().equals(other._risks, _risks));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      oneLiner,
      const DeepCollectionEquality().hash(_keywords),
      const DeepCollectionEquality().hash(_strengths),
      const DeepCollectionEquality().hash(_risks));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$SummaryImplCopyWith<_$SummaryImpl> get copyWith =>
      __$$SummaryImplCopyWithImpl<_$SummaryImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SummaryImplToJson(
      this,
    );
  }
}

abstract class _Summary implements Summary {
  const factory _Summary(
      {required final String oneLiner,
      required final List<String> keywords,
      required final List<String> strengths,
      required final List<String> risks}) = _$SummaryImpl;

  factory _Summary.fromJson(Map<String, dynamic> json) = _$SummaryImpl.fromJson;

  @override
  String get oneLiner;
  @override
  List<String> get keywords;
  @override
  List<String> get strengths;
  @override
  List<String> get risks;
  @override
  @JsonKey(ignore: true)
  _$$SummaryImplCopyWith<_$SummaryImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

DetailSections _$DetailSectionsFromJson(Map<String, dynamic> json) {
  return _DetailSections.fromJson(json);
}

/// @nodoc
mixin _$DetailSections {
  String get personality => throw _privateConstructorUsedError; // 성향
  String get careerWealth => throw _privateConstructorUsedError; // 직업/재물
  String get relationships => throw _privateConstructorUsedError; // 인간관계
  String get health => throw _privateConstructorUsedError; // 건강
  String get timing => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $DetailSectionsCopyWith<DetailSections> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DetailSectionsCopyWith<$Res> {
  factory $DetailSectionsCopyWith(
          DetailSections value, $Res Function(DetailSections) then) =
      _$DetailSectionsCopyWithImpl<$Res, DetailSections>;
  @useResult
  $Res call(
      {String personality,
      String careerWealth,
      String relationships,
      String health,
      String timing});
}

/// @nodoc
class _$DetailSectionsCopyWithImpl<$Res, $Val extends DetailSections>
    implements $DetailSectionsCopyWith<$Res> {
  _$DetailSectionsCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? personality = null,
    Object? careerWealth = null,
    Object? relationships = null,
    Object? health = null,
    Object? timing = null,
  }) {
    return _then(_value.copyWith(
      personality: null == personality
          ? _value.personality
          : personality // ignore: cast_nullable_to_non_nullable
              as String,
      careerWealth: null == careerWealth
          ? _value.careerWealth
          : careerWealth // ignore: cast_nullable_to_non_nullable
              as String,
      relationships: null == relationships
          ? _value.relationships
          : relationships // ignore: cast_nullable_to_non_nullable
              as String,
      health: null == health
          ? _value.health
          : health // ignore: cast_nullable_to_non_nullable
              as String,
      timing: null == timing
          ? _value.timing
          : timing // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$DetailSectionsImplCopyWith<$Res>
    implements $DetailSectionsCopyWith<$Res> {
  factory _$$DetailSectionsImplCopyWith(_$DetailSectionsImpl value,
          $Res Function(_$DetailSectionsImpl) then) =
      __$$DetailSectionsImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String personality,
      String careerWealth,
      String relationships,
      String health,
      String timing});
}

/// @nodoc
class __$$DetailSectionsImplCopyWithImpl<$Res>
    extends _$DetailSectionsCopyWithImpl<$Res, _$DetailSectionsImpl>
    implements _$$DetailSectionsImplCopyWith<$Res> {
  __$$DetailSectionsImplCopyWithImpl(
      _$DetailSectionsImpl _value, $Res Function(_$DetailSectionsImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? personality = null,
    Object? careerWealth = null,
    Object? relationships = null,
    Object? health = null,
    Object? timing = null,
  }) {
    return _then(_$DetailSectionsImpl(
      personality: null == personality
          ? _value.personality
          : personality // ignore: cast_nullable_to_non_nullable
              as String,
      careerWealth: null == careerWealth
          ? _value.careerWealth
          : careerWealth // ignore: cast_nullable_to_non_nullable
              as String,
      relationships: null == relationships
          ? _value.relationships
          : relationships // ignore: cast_nullable_to_non_nullable
              as String,
      health: null == health
          ? _value.health
          : health // ignore: cast_nullable_to_non_nullable
              as String,
      timing: null == timing
          ? _value.timing
          : timing // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$DetailSectionsImpl implements _DetailSections {
  const _$DetailSectionsImpl(
      {required this.personality,
      required this.careerWealth,
      required this.relationships,
      required this.health,
      required this.timing});

  factory _$DetailSectionsImpl.fromJson(Map<String, dynamic> json) =>
      _$$DetailSectionsImplFromJson(json);

  @override
  final String personality;
// 성향
  @override
  final String careerWealth;
// 직업/재물
  @override
  final String relationships;
// 인간관계
  @override
  final String health;
// 건강
  @override
  final String timing;

  @override
  String toString() {
    return 'DetailSections(personality: $personality, careerWealth: $careerWealth, relationships: $relationships, health: $health, timing: $timing)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DetailSectionsImpl &&
            (identical(other.personality, personality) ||
                other.personality == personality) &&
            (identical(other.careerWealth, careerWealth) ||
                other.careerWealth == careerWealth) &&
            (identical(other.relationships, relationships) ||
                other.relationships == relationships) &&
            (identical(other.health, health) || other.health == health) &&
            (identical(other.timing, timing) || other.timing == timing));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType, personality, careerWealth, relationships, health, timing);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$DetailSectionsImplCopyWith<_$DetailSectionsImpl> get copyWith =>
      __$$DetailSectionsImplCopyWithImpl<_$DetailSectionsImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$DetailSectionsImplToJson(
      this,
    );
  }
}

abstract class _DetailSections implements DetailSections {
  const factory _DetailSections(
      {required final String personality,
      required final String careerWealth,
      required final String relationships,
      required final String health,
      required final String timing}) = _$DetailSectionsImpl;

  factory _DetailSections.fromJson(Map<String, dynamic> json) =
      _$DetailSectionsImpl.fromJson;

  @override
  String get personality;
  @override // 성향
  String get careerWealth;
  @override // 직업/재물
  String get relationships;
  @override // 인간관계
  String get health;
  @override // 건강
  String get timing;
  @override
  @JsonKey(ignore: true)
  _$$DetailSectionsImplCopyWith<_$DetailSectionsImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

Outputs _$OutputsFromJson(Map<String, dynamic> json) {
  return _Outputs.fromJson(json);
}

/// @nodoc
mixin _$Outputs {
  Summary get summary => throw _privateConstructorUsedError;
  DetailSections get detailSections => throw _privateConstructorUsedError;
  String get disclaimer => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $OutputsCopyWith<Outputs> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $OutputsCopyWith<$Res> {
  factory $OutputsCopyWith(Outputs value, $Res Function(Outputs) then) =
      _$OutputsCopyWithImpl<$Res, Outputs>;
  @useResult
  $Res call(
      {Summary summary, DetailSections detailSections, String disclaimer});

  $SummaryCopyWith<$Res> get summary;
  $DetailSectionsCopyWith<$Res> get detailSections;
}

/// @nodoc
class _$OutputsCopyWithImpl<$Res, $Val extends Outputs>
    implements $OutputsCopyWith<$Res> {
  _$OutputsCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? summary = null,
    Object? detailSections = null,
    Object? disclaimer = null,
  }) {
    return _then(_value.copyWith(
      summary: null == summary
          ? _value.summary
          : summary // ignore: cast_nullable_to_non_nullable
              as Summary,
      detailSections: null == detailSections
          ? _value.detailSections
          : detailSections // ignore: cast_nullable_to_non_nullable
              as DetailSections,
      disclaimer: null == disclaimer
          ? _value.disclaimer
          : disclaimer // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $SummaryCopyWith<$Res> get summary {
    return $SummaryCopyWith<$Res>(_value.summary, (value) {
      return _then(_value.copyWith(summary: value) as $Val);
    });
  }

  @override
  @pragma('vm:prefer-inline')
  $DetailSectionsCopyWith<$Res> get detailSections {
    return $DetailSectionsCopyWith<$Res>(_value.detailSections, (value) {
      return _then(_value.copyWith(detailSections: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$OutputsImplCopyWith<$Res> implements $OutputsCopyWith<$Res> {
  factory _$$OutputsImplCopyWith(
          _$OutputsImpl value, $Res Function(_$OutputsImpl) then) =
      __$$OutputsImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {Summary summary, DetailSections detailSections, String disclaimer});

  @override
  $SummaryCopyWith<$Res> get summary;
  @override
  $DetailSectionsCopyWith<$Res> get detailSections;
}

/// @nodoc
class __$$OutputsImplCopyWithImpl<$Res>
    extends _$OutputsCopyWithImpl<$Res, _$OutputsImpl>
    implements _$$OutputsImplCopyWith<$Res> {
  __$$OutputsImplCopyWithImpl(
      _$OutputsImpl _value, $Res Function(_$OutputsImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? summary = null,
    Object? detailSections = null,
    Object? disclaimer = null,
  }) {
    return _then(_$OutputsImpl(
      summary: null == summary
          ? _value.summary
          : summary // ignore: cast_nullable_to_non_nullable
              as Summary,
      detailSections: null == detailSections
          ? _value.detailSections
          : detailSections // ignore: cast_nullable_to_non_nullable
              as DetailSections,
      disclaimer: null == disclaimer
          ? _value.disclaimer
          : disclaimer // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$OutputsImpl implements _Outputs {
  const _$OutputsImpl(
      {required this.summary,
      required this.detailSections,
      required this.disclaimer});

  factory _$OutputsImpl.fromJson(Map<String, dynamic> json) =>
      _$$OutputsImplFromJson(json);

  @override
  final Summary summary;
  @override
  final DetailSections detailSections;
  @override
  final String disclaimer;

  @override
  String toString() {
    return 'Outputs(summary: $summary, detailSections: $detailSections, disclaimer: $disclaimer)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$OutputsImpl &&
            (identical(other.summary, summary) || other.summary == summary) &&
            (identical(other.detailSections, detailSections) ||
                other.detailSections == detailSections) &&
            (identical(other.disclaimer, disclaimer) ||
                other.disclaimer == disclaimer));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, summary, detailSections, disclaimer);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$OutputsImplCopyWith<_$OutputsImpl> get copyWith =>
      __$$OutputsImplCopyWithImpl<_$OutputsImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$OutputsImplToJson(
      this,
    );
  }
}

abstract class _Outputs implements Outputs {
  const factory _Outputs(
      {required final Summary summary,
      required final DetailSections detailSections,
      required final String disclaimer}) = _$OutputsImpl;

  factory _Outputs.fromJson(Map<String, dynamic> json) = _$OutputsImpl.fromJson;

  @override
  Summary get summary;
  @override
  DetailSections get detailSections;
  @override
  String get disclaimer;
  @override
  @JsonKey(ignore: true)
  _$$OutputsImplCopyWith<_$OutputsImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

SajuReading _$SajuReadingFromJson(Map<String, dynamic> json) {
  return _SajuReading.fromJson(json);
}

/// @nodoc
mixin _$SajuReading {
  SajuInput get input => throw _privateConstructorUsedError;
  Pillar get yearPillar => throw _privateConstructorUsedError;
  Pillar get monthPillar => throw _privateConstructorUsedError;
  Pillar get dayPillar => throw _privateConstructorUsedError;
  Pillar? get hourPillar => throw _privateConstructorUsedError;
  Analysis get analysis => throw _privateConstructorUsedError;
  Outputs get outputs => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $SajuReadingCopyWith<SajuReading> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SajuReadingCopyWith<$Res> {
  factory $SajuReadingCopyWith(
          SajuReading value, $Res Function(SajuReading) then) =
      _$SajuReadingCopyWithImpl<$Res, SajuReading>;
  @useResult
  $Res call(
      {SajuInput input,
      Pillar yearPillar,
      Pillar monthPillar,
      Pillar dayPillar,
      Pillar? hourPillar,
      Analysis analysis,
      Outputs outputs});

  $SajuInputCopyWith<$Res> get input;
  $PillarCopyWith<$Res> get yearPillar;
  $PillarCopyWith<$Res> get monthPillar;
  $PillarCopyWith<$Res> get dayPillar;
  $PillarCopyWith<$Res>? get hourPillar;
  $AnalysisCopyWith<$Res> get analysis;
  $OutputsCopyWith<$Res> get outputs;
}

/// @nodoc
class _$SajuReadingCopyWithImpl<$Res, $Val extends SajuReading>
    implements $SajuReadingCopyWith<$Res> {
  _$SajuReadingCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? input = null,
    Object? yearPillar = null,
    Object? monthPillar = null,
    Object? dayPillar = null,
    Object? hourPillar = freezed,
    Object? analysis = null,
    Object? outputs = null,
  }) {
    return _then(_value.copyWith(
      input: null == input
          ? _value.input
          : input // ignore: cast_nullable_to_non_nullable
              as SajuInput,
      yearPillar: null == yearPillar
          ? _value.yearPillar
          : yearPillar // ignore: cast_nullable_to_non_nullable
              as Pillar,
      monthPillar: null == monthPillar
          ? _value.monthPillar
          : monthPillar // ignore: cast_nullable_to_non_nullable
              as Pillar,
      dayPillar: null == dayPillar
          ? _value.dayPillar
          : dayPillar // ignore: cast_nullable_to_non_nullable
              as Pillar,
      hourPillar: freezed == hourPillar
          ? _value.hourPillar
          : hourPillar // ignore: cast_nullable_to_non_nullable
              as Pillar?,
      analysis: null == analysis
          ? _value.analysis
          : analysis // ignore: cast_nullable_to_non_nullable
              as Analysis,
      outputs: null == outputs
          ? _value.outputs
          : outputs // ignore: cast_nullable_to_non_nullable
              as Outputs,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $SajuInputCopyWith<$Res> get input {
    return $SajuInputCopyWith<$Res>(_value.input, (value) {
      return _then(_value.copyWith(input: value) as $Val);
    });
  }

  @override
  @pragma('vm:prefer-inline')
  $PillarCopyWith<$Res> get yearPillar {
    return $PillarCopyWith<$Res>(_value.yearPillar, (value) {
      return _then(_value.copyWith(yearPillar: value) as $Val);
    });
  }

  @override
  @pragma('vm:prefer-inline')
  $PillarCopyWith<$Res> get monthPillar {
    return $PillarCopyWith<$Res>(_value.monthPillar, (value) {
      return _then(_value.copyWith(monthPillar: value) as $Val);
    });
  }

  @override
  @pragma('vm:prefer-inline')
  $PillarCopyWith<$Res> get dayPillar {
    return $PillarCopyWith<$Res>(_value.dayPillar, (value) {
      return _then(_value.copyWith(dayPillar: value) as $Val);
    });
  }

  @override
  @pragma('vm:prefer-inline')
  $PillarCopyWith<$Res>? get hourPillar {
    if (_value.hourPillar == null) {
      return null;
    }

    return $PillarCopyWith<$Res>(_value.hourPillar!, (value) {
      return _then(_value.copyWith(hourPillar: value) as $Val);
    });
  }

  @override
  @pragma('vm:prefer-inline')
  $AnalysisCopyWith<$Res> get analysis {
    return $AnalysisCopyWith<$Res>(_value.analysis, (value) {
      return _then(_value.copyWith(analysis: value) as $Val);
    });
  }

  @override
  @pragma('vm:prefer-inline')
  $OutputsCopyWith<$Res> get outputs {
    return $OutputsCopyWith<$Res>(_value.outputs, (value) {
      return _then(_value.copyWith(outputs: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$SajuReadingImplCopyWith<$Res>
    implements $SajuReadingCopyWith<$Res> {
  factory _$$SajuReadingImplCopyWith(
          _$SajuReadingImpl value, $Res Function(_$SajuReadingImpl) then) =
      __$$SajuReadingImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {SajuInput input,
      Pillar yearPillar,
      Pillar monthPillar,
      Pillar dayPillar,
      Pillar? hourPillar,
      Analysis analysis,
      Outputs outputs});

  @override
  $SajuInputCopyWith<$Res> get input;
  @override
  $PillarCopyWith<$Res> get yearPillar;
  @override
  $PillarCopyWith<$Res> get monthPillar;
  @override
  $PillarCopyWith<$Res> get dayPillar;
  @override
  $PillarCopyWith<$Res>? get hourPillar;
  @override
  $AnalysisCopyWith<$Res> get analysis;
  @override
  $OutputsCopyWith<$Res> get outputs;
}

/// @nodoc
class __$$SajuReadingImplCopyWithImpl<$Res>
    extends _$SajuReadingCopyWithImpl<$Res, _$SajuReadingImpl>
    implements _$$SajuReadingImplCopyWith<$Res> {
  __$$SajuReadingImplCopyWithImpl(
      _$SajuReadingImpl _value, $Res Function(_$SajuReadingImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? input = null,
    Object? yearPillar = null,
    Object? monthPillar = null,
    Object? dayPillar = null,
    Object? hourPillar = freezed,
    Object? analysis = null,
    Object? outputs = null,
  }) {
    return _then(_$SajuReadingImpl(
      input: null == input
          ? _value.input
          : input // ignore: cast_nullable_to_non_nullable
              as SajuInput,
      yearPillar: null == yearPillar
          ? _value.yearPillar
          : yearPillar // ignore: cast_nullable_to_non_nullable
              as Pillar,
      monthPillar: null == monthPillar
          ? _value.monthPillar
          : monthPillar // ignore: cast_nullable_to_non_nullable
              as Pillar,
      dayPillar: null == dayPillar
          ? _value.dayPillar
          : dayPillar // ignore: cast_nullable_to_non_nullable
              as Pillar,
      hourPillar: freezed == hourPillar
          ? _value.hourPillar
          : hourPillar // ignore: cast_nullable_to_non_nullable
              as Pillar?,
      analysis: null == analysis
          ? _value.analysis
          : analysis // ignore: cast_nullable_to_non_nullable
              as Analysis,
      outputs: null == outputs
          ? _value.outputs
          : outputs // ignore: cast_nullable_to_non_nullable
              as Outputs,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$SajuReadingImpl implements _SajuReading {
  const _$SajuReadingImpl(
      {required this.input,
      required this.yearPillar,
      required this.monthPillar,
      required this.dayPillar,
      this.hourPillar,
      required this.analysis,
      required this.outputs});

  factory _$SajuReadingImpl.fromJson(Map<String, dynamic> json) =>
      _$$SajuReadingImplFromJson(json);

  @override
  final SajuInput input;
  @override
  final Pillar yearPillar;
  @override
  final Pillar monthPillar;
  @override
  final Pillar dayPillar;
  @override
  final Pillar? hourPillar;
  @override
  final Analysis analysis;
  @override
  final Outputs outputs;

  @override
  String toString() {
    return 'SajuReading(input: $input, yearPillar: $yearPillar, monthPillar: $monthPillar, dayPillar: $dayPillar, hourPillar: $hourPillar, analysis: $analysis, outputs: $outputs)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SajuReadingImpl &&
            (identical(other.input, input) || other.input == input) &&
            (identical(other.yearPillar, yearPillar) ||
                other.yearPillar == yearPillar) &&
            (identical(other.monthPillar, monthPillar) ||
                other.monthPillar == monthPillar) &&
            (identical(other.dayPillar, dayPillar) ||
                other.dayPillar == dayPillar) &&
            (identical(other.hourPillar, hourPillar) ||
                other.hourPillar == hourPillar) &&
            (identical(other.analysis, analysis) ||
                other.analysis == analysis) &&
            (identical(other.outputs, outputs) || other.outputs == outputs));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, input, yearPillar, monthPillar,
      dayPillar, hourPillar, analysis, outputs);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$SajuReadingImplCopyWith<_$SajuReadingImpl> get copyWith =>
      __$$SajuReadingImplCopyWithImpl<_$SajuReadingImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SajuReadingImplToJson(
      this,
    );
  }
}

abstract class _SajuReading implements SajuReading {
  const factory _SajuReading(
      {required final SajuInput input,
      required final Pillar yearPillar,
      required final Pillar monthPillar,
      required final Pillar dayPillar,
      final Pillar? hourPillar,
      required final Analysis analysis,
      required final Outputs outputs}) = _$SajuReadingImpl;

  factory _SajuReading.fromJson(Map<String, dynamic> json) =
      _$SajuReadingImpl.fromJson;

  @override
  SajuInput get input;
  @override
  Pillar get yearPillar;
  @override
  Pillar get monthPillar;
  @override
  Pillar get dayPillar;
  @override
  Pillar? get hourPillar;
  @override
  Analysis get analysis;
  @override
  Outputs get outputs;
  @override
  @JsonKey(ignore: true)
  _$$SajuReadingImplCopyWith<_$SajuReadingImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

StoredReading _$StoredReadingFromJson(Map<String, dynamic> json) {
  return _StoredReading.fromJson(json);
}

/// @nodoc
mixin _$StoredReading {
  String get id => throw _privateConstructorUsedError;
  DateTime get createdAt => throw _privateConstructorUsedError;
  SajuInput get input => throw _privateConstructorUsedError;
  SajuReading get reading => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $StoredReadingCopyWith<StoredReading> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $StoredReadingCopyWith<$Res> {
  factory $StoredReadingCopyWith(
          StoredReading value, $Res Function(StoredReading) then) =
      _$StoredReadingCopyWithImpl<$Res, StoredReading>;
  @useResult
  $Res call(
      {String id, DateTime createdAt, SajuInput input, SajuReading reading});

  $SajuInputCopyWith<$Res> get input;
  $SajuReadingCopyWith<$Res> get reading;
}

/// @nodoc
class _$StoredReadingCopyWithImpl<$Res, $Val extends StoredReading>
    implements $StoredReadingCopyWith<$Res> {
  _$StoredReadingCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? createdAt = null,
    Object? input = null,
    Object? reading = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      input: null == input
          ? _value.input
          : input // ignore: cast_nullable_to_non_nullable
              as SajuInput,
      reading: null == reading
          ? _value.reading
          : reading // ignore: cast_nullable_to_non_nullable
              as SajuReading,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $SajuInputCopyWith<$Res> get input {
    return $SajuInputCopyWith<$Res>(_value.input, (value) {
      return _then(_value.copyWith(input: value) as $Val);
    });
  }

  @override
  @pragma('vm:prefer-inline')
  $SajuReadingCopyWith<$Res> get reading {
    return $SajuReadingCopyWith<$Res>(_value.reading, (value) {
      return _then(_value.copyWith(reading: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$StoredReadingImplCopyWith<$Res>
    implements $StoredReadingCopyWith<$Res> {
  factory _$$StoredReadingImplCopyWith(
          _$StoredReadingImpl value, $Res Function(_$StoredReadingImpl) then) =
      __$$StoredReadingImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id, DateTime createdAt, SajuInput input, SajuReading reading});

  @override
  $SajuInputCopyWith<$Res> get input;
  @override
  $SajuReadingCopyWith<$Res> get reading;
}

/// @nodoc
class __$$StoredReadingImplCopyWithImpl<$Res>
    extends _$StoredReadingCopyWithImpl<$Res, _$StoredReadingImpl>
    implements _$$StoredReadingImplCopyWith<$Res> {
  __$$StoredReadingImplCopyWithImpl(
      _$StoredReadingImpl _value, $Res Function(_$StoredReadingImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? createdAt = null,
    Object? input = null,
    Object? reading = null,
  }) {
    return _then(_$StoredReadingImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      input: null == input
          ? _value.input
          : input // ignore: cast_nullable_to_non_nullable
              as SajuInput,
      reading: null == reading
          ? _value.reading
          : reading // ignore: cast_nullable_to_non_nullable
              as SajuReading,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$StoredReadingImpl implements _StoredReading {
  const _$StoredReadingImpl(
      {required this.id,
      required this.createdAt,
      required this.input,
      required this.reading});

  factory _$StoredReadingImpl.fromJson(Map<String, dynamic> json) =>
      _$$StoredReadingImplFromJson(json);

  @override
  final String id;
  @override
  final DateTime createdAt;
  @override
  final SajuInput input;
  @override
  final SajuReading reading;

  @override
  String toString() {
    return 'StoredReading(id: $id, createdAt: $createdAt, input: $input, reading: $reading)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$StoredReadingImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.input, input) || other.input == input) &&
            (identical(other.reading, reading) || other.reading == reading));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, id, createdAt, input, reading);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$StoredReadingImplCopyWith<_$StoredReadingImpl> get copyWith =>
      __$$StoredReadingImplCopyWithImpl<_$StoredReadingImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$StoredReadingImplToJson(
      this,
    );
  }
}

abstract class _StoredReading implements StoredReading {
  const factory _StoredReading(
      {required final String id,
      required final DateTime createdAt,
      required final SajuInput input,
      required final SajuReading reading}) = _$StoredReadingImpl;

  factory _StoredReading.fromJson(Map<String, dynamic> json) =
      _$StoredReadingImpl.fromJson;

  @override
  String get id;
  @override
  DateTime get createdAt;
  @override
  SajuInput get input;
  @override
  SajuReading get reading;
  @override
  @JsonKey(ignore: true)
  _$$StoredReadingImplCopyWith<_$StoredReadingImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
