import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/theme/app_colors.dart';

/// Surface card styled with Apple-like shadow, border, and hover lift physics.
class BentoCard extends StatefulWidget {
  const BentoCard({
    super.key,
    required this.child,
    this.padding,
    this.radius = AppRadii.card,
    this.backgroundColor = AppColors.surface,
    this.borderColor = AppColors.border,
    this.enableHover = true,
    this.onTap,
    this.semanticLabel,
    this.showShadow = true,
  });

  final Widget child;
  final EdgeInsetsGeometry? padding;
  final double radius;
  final Color backgroundColor;
  final Color borderColor;
  final bool enableHover;
  final VoidCallback? onTap;
  final String? semanticLabel;
  final bool showShadow;

  @override
  State<BentoCard> createState() => _BentoCardState();
}

class _BentoCardState extends State<BentoCard> {
  bool _hovered = false;
  bool _focused = false;

  bool get _lifted => widget.enableHover && (_hovered || _focused);

  @override
  Widget build(BuildContext context) {
    final effectiveRadius =
        BorderRadius.circular(widget.radius.r.clamp(12, 28));
    final disableAnimations = MediaQuery.disableAnimationsOf(context);
    final duration =
        disableAnimations ? Duration.zero : const Duration(milliseconds: 280);

    Widget content = AnimatedContainer(
      duration: duration,
      curve: const Cubic(0.22, 1, 0.36, 1),
      transform: Matrix4.translationValues(0, _lifted ? -3 : 0, 0),
      decoration: BoxDecoration(
        color: widget.backgroundColor,
        borderRadius: effectiveRadius,
        border: Border.all(
          color: _focused
              ? AppColors.accent
              : (_lifted ? AppColors.hoverBorder : widget.borderColor),
          width: _focused ? 1.5 : 1,
        ),
        boxShadow: widget.showShadow
            ? (_lifted ? AppColors.cardShadowHover : AppColors.cardShadow)
            : null,
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: effectiveRadius,
        child: widget.onTap != null
            ? InkWell(
                onTap: widget.onTap,
                onFocusChange: (value) => setState(() => _focused = value),
                borderRadius: effectiveRadius,
                splashColor: AppColors.accent.withValues(alpha: 0.06),
                highlightColor: AppColors.accent.withValues(alpha: 0.03),
                child: Padding(
                  padding: widget.padding ?? const EdgeInsets.all(24),
                  child: widget.child,
                ),
              )
            : Padding(
                padding: widget.padding ?? const EdgeInsets.all(24),
                child: widget.child,
              ),
      ),
    );

    if (widget.enableHover) {
      content = MouseRegion(
        cursor: widget.onTap != null
            ? SystemMouseCursors.click
            : SystemMouseCursors.basic,
        onEnter: (_) => setState(() => _hovered = true),
        onExit: (_) => setState(() => _hovered = false),
        child: content,
      );
    }

    if (widget.semanticLabel != null) {
      return Semantics(
        label: widget.semanticLabel,
        button: widget.onTap != null,
        child: content,
      );
    }

    return content;
  }
}
