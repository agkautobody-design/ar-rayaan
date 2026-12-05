import 'package:flutter/material.dart';

import 'app_colors.dart';

/// Locked typography: Playfair Display (headings), Inter (body), Amiri (Arabic).
abstract final class AppFonts {
  static const String display = 'PlayfairDisplay';
  static const String body = 'Inter';
  static const String arabic = 'Amiri';

  /// Bangla fallback (Noto Sans Bengali, SIL OFL 1.1; licence text in
  /// assets/fonts/OFL-NotoSansBengali.txt).
  static const String bengali = 'NotoSansBengali';
}

abstract final class AppText {
  static const TextStyle displayLarge = TextStyle(
    fontFamily: AppFonts.display,
    fontSize: 40,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimary,
  );

  static const TextStyle displayMedium = TextStyle(
    fontFamily: AppFonts.display,
    fontSize: 24,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimary,
  );

  static const TextStyle titleMedium = TextStyle(
    fontFamily: AppFonts.display,
    fontSize: 18,
    fontWeight: FontWeight.w500,
    color: AppColors.textPrimary,
  );

  static const TextStyle body = TextStyle(
    fontFamily: AppFonts.body,
    fontSize: 14,
    fontWeight: FontWeight.w400,
    color: AppColors.textPrimary,
  );

  static const TextStyle bodyMuted = TextStyle(
    fontFamily: AppFonts.body,
    fontSize: 12,
    fontWeight: FontWeight.w400,
    color: AppColors.textMuted,
  );

  /// Caption: 12px Inter, muted — helper text, links, form footnotes.
  static const TextStyle caption = TextStyle(
    fontFamily: AppFonts.body,
    fontSize: 12,
    fontWeight: FontWeight.w400,
    color: AppColors.textMuted,
  );

  /// Label: 14px Inter semibold — button labels, emphasized UI text.
  static const TextStyle label = TextStyle(
    fontFamily: AppFonts.body,
    fontSize: 14,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimary,
  );

  /// Eyebrow: 12px · medium · uppercase · wide tracking · gold/80.
  /// (Was 10px with 3.0 tracking; 12px with 1.8 tracking occupies about the
  /// same width but is legible, and never goes below the 12px floor.)
  static const TextStyle eyebrow = TextStyle(
    fontFamily: AppFonts.body,
    fontSize: 12,
    fontWeight: FontWeight.w500,
    letterSpacing: 1.8,
    color: Color(0xCCD4AF37),
    // A soft dark halo keeps the heading readable when it scrolls over the
    // busy geometric background.
    shadows: <Shadow>[Shadow(color: Color(0xE6050B14), blurRadius: 6)],
  );

  /// Base Arabic style (Amiri). Screens size it with copyWith.
  static const TextStyle arabic = TextStyle(
    fontFamily: AppFonts.arabic,
    fontSize: 22,
    height: 1.8,
    color: AppColors.textPrimary,
  );

  static const TextStyle arabicLarge = TextStyle(
    fontFamily: AppFonts.arabic,
    fontSize: 34,
    height: 1.9,
    color: AppColors.textPrimary,
  );

  static TextTheme textTheme() {
    return const TextTheme(
      displayLarge: displayLarge,
      displayMedium: displayMedium,
      titleMedium: titleMedium,
      bodyMedium: body,
      bodySmall: bodyMuted,
      labelLarge: label,
      labelMedium: caption,
      labelSmall: caption,
    );
  }
}
