import 'package:flutter/material.dart';
import 'package:flutter_clean_architecture/app/theme/bloc/app_theme.dart';

class ThemeTemplate {
  ThemeData themeData({required AppTheme appTheme}) {
    final colors = appTheme.colorTheme;
    final text = appTheme.textTheme;

    return ThemeData(
      useMaterial3: true,

      brightness: colors.brightness,

      colorScheme: ColorScheme(
        brightness: colors.brightness,

        primary: colors.accent,
        onPrimary: colors.onAccent,

        primaryContainer: colors.accentVariant,

        secondary: colors.secondaryAccent,

        onSecondary: colors.onSecondary,

        secondaryContainer: colors.secondaryAccentVariant,

        surface: colors.backgroundSurface,

        onSurface: colors.onSurface,

        error: colors.strokeError,

        onError: colors.onAccent,
      ),

      scaffoldBackgroundColor: colors.backgroundWindowBackground,

      shadowColor: colors.onBackground,

      dividerColor: colors.strokePrimary,

      appBarTheme: AppBarTheme(
        elevation: 0,
        centerTitle: false,
        backgroundColor: colors.backgroundSurface,
        foregroundColor: colors.onSurface,
        titleTextStyle: text.h5Medium,
      ),

      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: colors.backgroundSurface,
        modalBackgroundColor: colors.onBackground.withValues(alpha: 0.3),
        elevation: 8,
        modalElevation: 16,
      ),

      snackBarTheme: SnackBarThemeData(
        backgroundColor: colors.backgroundSurface,
        contentTextStyle: text.body1Medium,
      ),

      cardTheme: CardThemeData(
        color: colors.backgroundSurface,
        elevation: 0,
        margin: EdgeInsets.zero,
      ),

      textTheme: TextTheme(
        displayLarge: text.h5Bold,
        displayMedium: text.h6Bold,

        titleMedium: text.subtitle2Bold,
        titleSmall: text.subtitle2Medium,

        bodyLarge: text.body1Medium,
        bodyMedium: text.body1Medium,
        bodySmall: text.caption1Medium,

        labelLarge: text.buttonMedium,
      ),
    );
  }
}
