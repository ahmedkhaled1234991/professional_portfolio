import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';

enum ChipTone { neutral, canvas, accent, success, amber, dark, outline }

/// Monospace badge/chip supporting pill and rounded-md styles.
class ChipTag extends StatelessWidget {
  const ChipTag({
    super.key,
    required this.label,
    this.tone = ChipTone.neutral,
    this.isPill = true,
    this.fontSize = 11.5,
    this.fontWeight = FontWeight.w500,
    this.letterSpacing = 0.0,
    this.padding,
  });

  final String label;
  final ChipTone tone;
  final bool isPill;
  final double fontSize;
  final FontWeight fontWeight;
  final double letterSpacing;
  final EdgeInsetsGeometry? padding;

  @override
  Widget build(BuildContext context) {
    final (bg, border, fg) = switch (tone) {
      ChipTone.neutral => (
          AppColors.surfaceSubtle,
          Colors.transparent,
          AppColors.brand,
        ),
      ChipTone.canvas => (
          AppColors.canvas,
          Colors.transparent,
          AppColors.brand,
        ),
      ChipTone.accent => (
          AppColors.accentSoft,
          AppColors.accentBorder,
          AppColors.accent,
        ),
      ChipTone.success => (
          AppColors.successSoft,
          AppColors.successBorder,
          AppColors.success,
        ),
      ChipTone.amber => (
          AppColors.amberSoft,
          AppColors.amberBorder,
          AppColors.amber,
        ),
      ChipTone.dark => (
          const Color(0x1AFFFFFF),
          AppColors.darkBorder,
          Colors.white,
        ),
      ChipTone.outline => (
          AppColors.surface,
          AppColors.borderLight,
          AppColors.brandMuted,
        ),
    };

    return Container(
      padding: padding ??
          EdgeInsets.symmetric(
            horizontal: isPill ? 10 : 10,
            vertical: isPill ? 5 : 4.5,
          ),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(isPill ? AppRadii.pill : 6),
        border: border == Colors.transparent ? null : Border.all(color: border),
      ),
      child: Text(
        label,
        style: AppTextStyles.tag(
          size: fontSize,
          color: fg,
          weight: fontWeight,
          letterSpacing: letterSpacing,
        ),
      ),
    );
  }
}
