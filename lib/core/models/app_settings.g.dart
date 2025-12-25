// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_settings.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$AppSettingsImpl _$$AppSettingsImplFromJson(Map<String, dynamic> json) =>
    _$AppSettingsImpl(
      hasCompletedOnboarding: json['hasCompletedOnboarding'] as bool? ?? false,
      defaultOutputStyle: $enumDecodeNullable(
              _$OutputStyleEnumMap, json['defaultOutputStyle']) ??
          OutputStyle.balanced,
    );

Map<String, dynamic> _$$AppSettingsImplToJson(_$AppSettingsImpl instance) =>
    <String, dynamic>{
      'hasCompletedOnboarding': instance.hasCompletedOnboarding,
      'defaultOutputStyle': _$OutputStyleEnumMap[instance.defaultOutputStyle]!,
    };

const _$OutputStyleEnumMap = {
  OutputStyle.concise: 'concise',
  OutputStyle.balanced: 'balanced',
  OutputStyle.detailed: 'detailed',
};
