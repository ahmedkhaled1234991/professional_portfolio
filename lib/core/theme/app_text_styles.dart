import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../responsive/breakpoints.dart';
import 'app_colors.dart';

/// Typography tokens using Plus Jakarta Sans, JetBrains Mono, and Cairo fallback.
abstract final class AppTextStyles {
  static const String sansFamily = 'PlusJakartaSans';
  static const String monoFamily = 'JetBrainsMono';
  static const List<String> arabicFallback = ['Cairo'];

  static double _clampedSp(double value, double min, double max) {
    return value.sp.clamp(min, max).toDouble();
  }

  /// H1: 30 on mobile, 38 on tablet, 46 on desktop (matching HTML editorial scale).
  static TextStyle h1(ScreenTier tier) {
    final (base, min, max) = switch (tier) {
      ScreenTier.mobile => (30.0, 28.0, 34.0),
      ScreenTier.tablet => (38.0, 34.0, 42.0),
      ScreenTier.desktop => (46.0, 40.0, 48.0),
    };
    return TextStyle(
      fontFamily: sansFamily,
      fontFamilyFallback: arabicFallback,
      fontSize: _clampedSp(base, min, max),
      fontWeight: FontWeight.w700,
      height: 1.12,
      letterSpacing: -1.1,
      color: AppColors.brandDark,
    );
  }

  /// H2: 24 on mobile, 30 on tablet and desktop.
  static TextStyle h2(ScreenTier tier) {
    final (base, min, max) = switch (tier) {
      ScreenTier.mobile => (24.0, 22.0, 26.0),
      ScreenTier.tablet || ScreenTier.desktop => (30.0, 26.0, 32.0),
    };
    return TextStyle(
      fontFamily: sansFamily,
      fontFamilyFallback: arabicFallback,
      fontSize: _clampedSp(base, min, max),
      fontWeight: FontWeight.w700,
      height: 1.2,
      letterSpacing: -0.6,
      color: AppColors.brandDark,
    );
  }

  /// Card title: 20.
  static TextStyle cardTitle({Color color = AppColors.brandDark}) {
    return TextStyle(
      fontFamily: sansFamily,
      fontFamilyFallback: arabicFallback,
      fontSize: _clampedSp(20, 18, 22),
      fontWeight: FontWeight.w700,
      height: 1.28,
      letterSpacing: -0.3,
      color: color,
    );
  }

  /// Large lead body text: 17 to 18.
  static TextStyle lead({Color color = AppColors.brandMuted}) {
    return TextStyle(
      fontFamily: sansFamily,
      fontFamilyFallback: arabicFallback,
      fontSize: _clampedSp(17.5, 16, 18.5),
      fontWeight: FontWeight.w400,
      height: 1.62,
      color: color,
    );
  }

  /// Default body text: 14 to 16.
  static TextStyle body({
    double size = 14,
    Color color = AppColors.brandMuted,
    FontWeight weight = FontWeight.w400,
    double height = 1.6,
  }) {
    return TextStyle(
      fontFamily: sansFamily,
      fontFamilyFallback: arabicFallback,
      fontSize: _clampedSp(size, 13.5, 17),
      fontWeight: weight,
      height: height,
      color: color,
    );
  }

  /// Small body / caption text.
  static TextStyle small({
    double size = 12.5,
    Color color = AppColors.brandMuted,
    FontWeight weight = FontWeight.w400,
    double height = 1.5,
  }) {
    return TextStyle(
      fontFamily: sansFamily,
      fontFamilyFallback: arabicFallback,
      fontSize: _clampedSp(size, 12, 13.5),
      fontWeight: weight,
      height: height,
      color: color,
    );
  }

  /// Monospace tag / badge label: 11 to 12.
  static TextStyle tag({
    double size = 11.5,
    Color color = AppColors.brand,
    FontWeight weight = FontWeight.w500,
    double letterSpacing = 0.0,
  }) {
    return TextStyle(
      fontFamily: monoFamily,
      fontFamilyFallback: arabicFallback,
      fontSize: _clampedSp(size, 10.5, 12.5),
      fontWeight: weight,
      height: 1.25,
      letterSpacing: letterSpacing,
      color: color,
    );
  }

  /// Hero metric figure.
  static TextStyle metric({
    double size = 24,
    Color color = AppColors.brandDark,
  }) {
    return TextStyle(
      fontFamily: sansFamily,
      fontFamilyFallback: arabicFallback,
      fontSize: _clampedSp(size, 22, 26),
      fontWeight: FontWeight.w700,
      height: 1.15,
      letterSpacing: -0.5,
      color: color,
    );
  }
}
