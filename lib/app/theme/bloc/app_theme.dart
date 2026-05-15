import 'package:flutter/material.dart';
import 'package:flutter_clean_architecture/app/app_theme_provider_widget.dart';
import 'package:flutter_clean_architecture/app/theme/models/app_color_theme.dart';
import 'package:flutter_clean_architecture/app/theme/models/app_text_theme.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'app_theme.freezed.dart';

/// Состояние отображающее текущее состояние темы в приложении
@freezed
abstract class AppTheme with _$AppTheme {
  /// [colorTheme] - цветовая тема в приложении
  /// [textTheme] - типографическая тема в приложении
  const factory AppTheme({
    required AppColorTheme colorTheme,
    required AppTextTheme textTheme,
  }) = _AppTheme;

  static AppTheme of(BuildContext context) =>
      AppThemeProvider.of(context).theme;
}

@freezed
class AppThemeEvent with _$AppThemeEvent {
  const factory AppThemeEvent.setDarkTheme() = AppThemeEventSetDarkTheme;

  const factory AppThemeEvent.setLightTheme() = AppThemeEventSetLightTheme;
}
