import 'package:flutter/material.dart';

/// Design tokens matching ahmed_khaled_portfolio.html and the implementation plan.
abstract final class AppColors {
  static const Color canvas = Color(0xFFF8FAFC);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceSubtle = Color(0xFFF1F5F9);
  static const Color brand = Color(0xFF1E293B);
  static const Color brandDark = Color(0xFF0F172A);
  static const Color brandMuted = Color(0xFF475569);
  static const Color brandSubtle = Color(0xFF64748B);
  static const Color accent = Color(0xFF2563EB); // mint in HTML
  static const Color accentHover = Color(0xFF1D4ED8);
  static const Color accentSoft = Color(0xFFEFF6FF);
  static const Color accentBorder = Color(0xFFDBEAFE);
  static const Color secondary = Color(0xFF0284C7); // coral in HTML
  static const Color border = Color(0xCCE2E8F0); // #E2E8F0 at 80%
  static const Color borderLight = Color(0xFFE2E8F0);
  static const Color borderStrong = Color(0xFFCBD5E1);
  static const Color dividerSoft = Color(0x1A1E293B); // brand/10
  static const Color success = Color(0xFF047857); // emerald-700
  static const Color successSoft = Color(0xFFECFDF5); // emerald-50
  static const Color successBorder = Color(0xFFD1FAE5); // emerald-100
  static const Color amber = Color(0xFFB45309); // amber-700
  static const Color amberSoft = Color(0xFFFFFBEB); // amber-50
  static const Color amberBorder = Color(0xB3FDE68A); // amber-200/70
  static const Color darkSurface = Color(0x0DFFFFFF); // white/5
  static const Color darkBorder = Color(0x1AFFFFFF); // white/10
  static const Color darkMuted = Color(0xFFCBD5E1); // slate-300
  static const Color darkAccentText = Color(0xFF93C5FD); // blue-300
  static const Color darkAccentSoft = Color(0xFFBFDBFE); // blue-200

  /// Apple shadow: (0,8) blur 24 spread -6 at 6% and (0,2) blur 6 spread -1 at 4%.
  static const List<BoxShadow> cardShadow = [
    BoxShadow(
      color: Color(0x0F0F172A),
      offset: Offset(0, 8),
      blurRadius: 24,
      spreadRadius: -6,
    ),
    BoxShadow(
      color: Color(0x0A0F172A),
      offset: Offset(0, 2),
      blurRadius: 6,
      spreadRadius: -1,
    ),
  ];

  /// Hover shadow: (0,16) blur 36 spread -8 at 10% and (0,4) blur 12 spread -2 at 5%.
  static const List<BoxShadow> cardShadowHover = [
    BoxShadow(
      color: Color(0x1A0F172A),
      offset: Offset(0, 16),
      blurRadius: 36,
      spreadRadius: -8,
    ),
    BoxShadow(
      color: Color(0x0D0F172A),
      offset: Offset(0, 4),
      blurRadius: 12,
      spreadRadius: -2,
    ),
  ];

  static const Color hoverBorder = Color(0x402563EB); // blue-600/25
}

/// Border radii design tokens.
abstract final class AppRadii {
  static const double largeBlock = 24;
  static const double card = 20;
  static const double smallCard = 16;
  static const double button = 12;
  static const double chip = 8;
  static const double pill = 999;
}
