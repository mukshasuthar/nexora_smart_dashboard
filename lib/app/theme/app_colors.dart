import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  // Brand & Accent Colors
  static const Color primary = Color(0xFF6BD8CB);
  static const Color primaryContainer = Color(0xFF29A195);
  static const Color secondary = Color(0xFF93CCFF);
  static const Color secondaryContainer = Color(0xFF3198DC);
  static const Color tertiary = Color(0xFFFFB59A);
  static const Color tertiaryContainer = Color(0xFFD27956);
  static const Color electricBlue = Color(0xFF0EA5E9);

  // Surface & Background Colors
  static const Color background = Color(0xFF0F1419);
  static const Color surface = Color(0xFF0F1419);
  static const Color surfaceDim = Color(0xFF0F1419);
  static const Color surfaceBright = Color(0xFF353A3F);
  static const Color surfaceVariant = Color(0xFF3D4947);
  static const Color surfaceContainerLowest = Color(0xFF0A0F14);
  static const Color surfaceContainerLow = Color(0xFF171C21);
  static const Color surfaceContainer = Color(0xFF1B2025);
  static const Color surfaceContainerHigh = Color(0xFF252A30);
  static const Color surfaceContainerHighest = Color(0xFF30353B);

  // Inverse & Outline Colors
  static const Color inversePrimary = Color(0xFF006A61);
  static const Color inverseSurface = Color(0xFFDEE3EA);
  static const Color outline = Color(0xFF879391);
  static const Color outlineVariant = Color(0xFF3D4947);

  // Semantic Status Colors
  static const Color success = Color(0xFF4EDEA3);
  static const Color successContainer = Color(0xFF005236);
  static const Color warning = Color(0xFFFFB95F);
  static const Color warningContainer = Color(0xFF653E00);
  static const Color error = Color(0xFFFFB4AB);
  static const Color errorContainer = Color(0xFF93000A);

  // Utility Colors
  static const Color scrim = Color(0xFF000000);
  static const Color shadow = Color(0xFF000000);

  // Common Text & On-Colors (Dark)
  static const Color textPrimary = Color(0xFFDEE3EA);
  static const Color textSecondary = Color(0xFF879391);
  static const Color onPrimary = Color(0xFF0A0F14);
  static const Color onSecondary = Color(0xFF0A0F14);
  static const Color onTertiary = Color(0xFF0A0F14);
  static const Color onError = Color(0xFF690005);

  // Light Mode Palette
  static const Color lightBackground = Color(0xFFF3F6F9);
  static const Color lightSurfaceContainerLowest = Color(0xFFFFFFFF);
  static const Color lightSurfaceContainerLow = Color(0xFFEAF0F5);
  static const Color lightSurfaceContainer = Color(0xFFFFFFFF);
  static const Color lightSurfaceContainerHigh = Color(0xFFE2E9F0);
  static const Color lightSurfaceContainerHighest = Color(0xFFD5DFEA);
  static const Color lightPrimary = Color(0xFF0E8A7D);
  static const Color lightSecondary = Color(0xFF0284C7);
  static const Color lightTextPrimary = Color(0xFF0F1419);
  static const Color lightTextSecondary = Color(0xFF52606D);
  static const Color lightOutlineVariant = Color(0xFFD0DBE5);

  // Theme-aware semantic helpers
  static bool isDark(BuildContext context) =>
      Theme.of(context).brightness == Brightness.dark;

  static Color successFg(BuildContext context) =>
      isDark(context) ? success : const Color(0xFF047857);

  static Color successBg(BuildContext context) =>
      isDark(context) ? successContainer : const Color(0xFFD1FAE5);

  static Color warningFg(BuildContext context) =>
      isDark(context) ? warning : const Color(0xFFB45309);

  static Color warningBg(BuildContext context) => isDark(context)
      ? warningContainer.withValues(alpha: 0.45)
      : const Color(0xFFFEF3C7);
}
