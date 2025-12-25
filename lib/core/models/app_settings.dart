import 'package:freezed_annotation/freezed_annotation.dart';
import 'saju_models.dart';

part 'app_settings.freezed.dart';
part 'app_settings.g.dart';

@freezed
class AppSettings with _$AppSettings {
  const factory AppSettings({
    @Default(false) bool hasCompletedOnboarding,
    @Default(OutputStyle.balanced) OutputStyle defaultOutputStyle,
  }) = _AppSettings;

  factory AppSettings.fromJson(Map<String, dynamic> json) =>
      _$AppSettingsFromJson(json);
}
