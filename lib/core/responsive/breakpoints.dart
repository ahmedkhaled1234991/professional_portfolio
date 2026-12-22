import 'package:flutter/widgets.dart';

/// Responsive breakpoint tiers defined by the implementation plan.
enum ScreenTier {
  mobile,
  tablet,
  desktop;

  bool get isMobile => this == ScreenTier.mobile;
  bool get isTablet => this == ScreenTier.tablet;
  bool get isDesktop => this == ScreenTier.desktop;
}

/// Layout constants and breakpoint helpers.
abstract final class Breakpoints {
  static const double tabletStart = 640;
  static const double desktopStart = 1024;
  static const double maxContentWidth = 1024;
  static const double headerHeight = 68;

  static const Size mobileDesignSize = Size(390, 844);
  static const Size tabletDesignSize = Size(834, 1194);
  static const Size desktopDesignSize = Size(1440, 900);

  static ScreenTier tierForWidth(double width) {
    if (width < tabletStart) return ScreenTier.mobile;
    if (width < desktopStart) return ScreenTier.tablet;
    return ScreenTier.desktop;
  }

  static Size designSizeForWidth(double width) {
    return switch (tierForWidth(width)) {
      ScreenTier.mobile => mobileDesignSize,
      ScreenTier.tablet => tabletDesignSize,
      ScreenTier.desktop => desktopDesignSize,
    };
  }

  /// Horizontal page padding: 20 px on mobile, 32 px on tablet and desktop.
  static double horizontalPaddingForWidth(double width) {
    return width < tabletStart ? 20 : 32;
  }

  /// Profile photo dimension balanced with the editorial hero copy.
  static double profilePhotoSize(ScreenTier tier) {
    return switch (tier) {
      ScreenTier.mobile => 136,
      ScreenTier.tablet => 184,
      ScreenTier.desktop => 232,
    };
  }
}
