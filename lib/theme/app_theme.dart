import 'package:flutter/material.dart';
import '../i18n/i18n.dart';

class AppColors {
  AppColors._();

  // Warm, low-glare dark palette. The apricot accent picks up the browns and
  // skin tones of the profile photo so the page and the portrait feel like
  // one piece.
  static const background = Color(0xFF0C0C0E);
  static const surface = Color(0xFF111114);
  static const card = Color(0xFF16161A);
  static const cardHover = Color(0xFF1C1A1D);
  static const accent = Color(0xFFF3A86B);
  static const accentLight = Color(0xFFFFCFA3);
  // Text/icons drawn on top of a solid accent fill.
  static const onAccent = Color(0xFF1C120A);
  static const cyan = Color(0xFF67C7EB);
  static const orange = Color(0xFFF4848F);
  static const textPrimary = Color(0xFFF4EFE9);
  static const textSecondary = Color(0xFFA39E98);
  static const textMuted = Color(0xFF6E6A66);
  static const border = Color(0xFF27252A);
  // Frosted glass panels (nav pill, hero card).
  static const glass = Color(0xB3141417);
  static const glassBorder = Color(0x1FFFFFFF);

  static const live = Color(0xFF34D399);
  static const production = Color(0xFF60A5FA);
  static const freelance = Color(0xFFFBBF24);
  static const openSource = Color(0xFFA78BFA);
}

class AppTheme {
  AppTheme._();

  static ThemeData get dark {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: const ColorScheme.dark(
        surface: AppColors.surface,
        primary: AppColors.accent,
        onPrimary: AppColors.onAccent,
        onSurface: AppColors.textPrimary,
      ),
      tooltipTheme: TooltipThemeData(
        decoration: BoxDecoration(
          color: AppColors.textPrimary,
          borderRadius: BorderRadius.circular(6),
        ),
        textStyle: const TextStyle(color: AppColors.background, fontSize: 12),
      ),
      scaffoldBackgroundColor: AppColors.background,
      textTheme: const TextTheme().copyWith(
        displayLarge: TextStyle(fontFamily: I18n.displayFont,
          color: AppColors.textPrimary,
          fontSize: 64,
          fontWeight: FontWeight.w700,
          letterSpacing: -1.5,
          height: 1.1,
        ),
        displayMedium: TextStyle(fontFamily: I18n.displayFont,
          color: AppColors.textPrimary,
          fontSize: 48,
          fontWeight: FontWeight.w700,
          letterSpacing: -0.5,
          height: 1.15,
        ),
        displaySmall: TextStyle(fontFamily: I18n.displayFont,
          color: AppColors.textPrimary,
          fontSize: 36,
          fontWeight: FontWeight.w600,
          height: 1.2,
        ),
        headlineLarge: TextStyle(fontFamily: I18n.displayFont,
          color: AppColors.textPrimary,
          fontSize: 28,
          fontWeight: FontWeight.w600,
        ),
        headlineMedium: TextStyle(fontFamily: I18n.displayFont,
          color: AppColors.textPrimary,
          fontSize: 22,
          fontWeight: FontWeight.w600,
        ),
        titleLarge: TextStyle(fontFamily: I18n.displayFont,
          color: AppColors.textPrimary,
          fontSize: 18,
          fontWeight: FontWeight.w600,
        ),
        bodyLarge: TextStyle(fontFamily: I18n.textFont,
          color: AppColors.textSecondary,
          fontSize: 16,
          height: 1.75,
        ),
        bodyMedium: TextStyle(fontFamily: I18n.textFont,
          color: AppColors.textSecondary,
          fontSize: 14,
          height: 1.65,
        ),
        labelLarge: TextStyle(fontFamily: I18n.textFont,
          color: AppColors.textPrimary,
          fontSize: 14,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.3,
        ),
        labelMedium: TextStyle(fontFamily: I18n.textFont,
          color: AppColors.textSecondary,
          fontSize: 12,
          fontWeight: FontWeight.w500,
          letterSpacing: 0.8,
        ),
        labelSmall: TextStyle(fontFamily: I18n.textFont,
          color: AppColors.textSecondary,
          fontSize: 11,
          fontWeight: FontWeight.w500,
          letterSpacing: 0.5,
        ),
      ),
    );
  }
}
