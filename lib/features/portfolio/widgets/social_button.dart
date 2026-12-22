import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';

enum SocialButtonVariant { primary, secondary, outline, dark, darkOutline }

/// Accessible button used for CTAs, CV downloads, and external social links.
class SocialButton extends StatelessWidget {
  const SocialButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.variant = SocialButtonVariant.outline,
    this.tooltip,
    this.semanticLabel,
  });

  final String label;
  final VoidCallback onPressed;
  final IconData? icon;
  final SocialButtonVariant variant;
  final String? tooltip;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final (bg, fg, borderColor, hoverBg) = switch (variant) {
      SocialButtonVariant.primary => (
          AppColors.accent,
          Colors.white,
          AppColors.accent,
          const Color(0xFF1D4ED8),
        ),
      SocialButtonVariant.secondary => (
          AppColors.brandDark,
          Colors.white,
          AppColors.brandDark,
          AppColors.brand,
        ),
      SocialButtonVariant.outline => (
          AppColors.surface,
          AppColors.brandDark,
          AppColors.borderStrong,
          AppColors.surfaceSubtle,
        ),
      SocialButtonVariant.dark => (
          Colors.white,
          AppColors.brandDark,
          Colors.white,
          AppColors.surfaceSubtle,
        ),
      SocialButtonVariant.darkOutline => (
          const Color(0x14FFFFFF),
          Colors.white,
          const Color(0x47FFFFFF),
          const Color(0x28FFFFFF),
        ),
    };

    final button = OutlinedButton(
      onPressed: onPressed,
      style: ButtonStyle(
        backgroundColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.hovered)) return hoverBg;
          return bg;
        }),
        foregroundColor: WidgetStatePropertyAll(fg),
        overlayColor: WidgetStatePropertyAll(
          fg.withValues(alpha: 0.08),
        ),
        side: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.focused)) {
            return BorderSide(
              color: variant == SocialButtonVariant.primary
                  ? AppColors.brandDark
                  : AppColors.accent,
              width: 2,
            );
          }
          return BorderSide(color: borderColor);
        }),
        padding: const WidgetStatePropertyAll(
          EdgeInsets.symmetric(horizontal: 18, vertical: 13),
        ),
        shape: WidgetStatePropertyAll(
          RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppRadii.button),
          ),
        ),
        elevation: const WidgetStatePropertyAll(0),
        textStyle: WidgetStatePropertyAll(
          AppTextStyles.body(
            size: 14,
            weight: FontWeight.w600,
            color: fg,
            height: 1.2,
          ),
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 17, color: fg),
            const SizedBox(width: 8),
          ],
          Text(label),
        ],
      ),
    );

    final wrapped = Semantics(
      button: true,
      label: semanticLabel ?? label,
      child: button,
    );

    if (tooltip != null) {
      return Tooltip(message: tooltip!, child: wrapped);
    }
    return wrapped;
  }
}
