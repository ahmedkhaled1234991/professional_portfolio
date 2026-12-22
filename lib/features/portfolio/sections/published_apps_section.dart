import 'package:flutter/material.dart';

import '../../../core/responsive/breakpoints.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/utils/link_launcher.dart';
import '../../../data/apps.dart';
import '../widgets/bento_card.dart';
import '../widgets/chip_tag.dart';

/// 8-app published store directory matching ahmed_khaled_portfolio.html.
class PublishedAppsSection extends StatelessWidget {
  const PublishedAppsSection({
    super.key,
    required this.tier,
  });

  final ScreenTier tier;

  @override
  Widget build(BuildContext context) {
    final columns = switch (tier) {
      ScreenTier.mobile => 1,
      ScreenTier.tablet => 2,
      ScreenTier.desktop => 4,
    };
    const gap = 16.0;
    final apps = AppsData.apps;

    final counts = Wrap(
      spacing: 8,
      runSpacing: 8,
      children: const [
        ChipTag(label: AppsData.playCountLabel, tone: ChipTone.outline),
        ChipTag(label: AppsData.appStoreCountLabel, tone: ChipTone.outline),
      ],
    );

    final heading = tier.isMobile
        ? Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Published apps', style: AppTextStyles.h2(tier)),
              const SizedBox(height: 12),
              counts,
            ],
          )
        : Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Expanded(
                child: Text('Published apps', style: AppTextStyles.h2(tier)),
              ),
              const SizedBox(width: 16),
              counts,
            ],
          );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        heading,
        const SizedBox(height: 24),
        for (int row = 0; row < (apps.length / columns).ceil(); row++) ...[
          if (row > 0) const SizedBox(height: gap),
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (int col = 0; col < columns; col++) ...[
                  if (col > 0) const SizedBox(width: gap),
                  Expanded(
                    child: (row * columns + col) < apps.length
                        ? _AppCard(app: apps[row * columns + col])
                        : const SizedBox.shrink(),
                  ),
                ],
              ],
            ),
          ),
        ],
      ],
    );
  }
}

class _AppCard extends StatelessWidget {
  const _AppCard({required this.app});

  final PublishedApp app;

  @override
  Widget build(BuildContext context) {
    return BentoCard(
      radius: AppRadii.smallCard,
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            app.roleTag,
            style: AppTextStyles.tag(
              size: 11,
              color: AppColors.accent,
              weight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            app.name,
            style: AppTextStyles.body(
              size: 16,
              weight: FontWeight.w700,
              color: AppColors.brandDark,
              height: 1.3,
            ).copyWith(
              fontFamily: app.isArabic ? 'Cairo' : AppTextStyles.sansFamily,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            app.description,
            style: AppTextStyles.small(
              size: 12.5,
              color: AppColors.brandMuted,
              height: 1.5,
            ),
          ),
          const Spacer(),
          const SizedBox(height: 14),
          const Divider(color: AppColors.surfaceSubtle),
          const SizedBox(height: 10),
          Wrap(
            spacing: 7,
            runSpacing: 7,
            children: [
              for (final link in app.links)
                _CompactStoreChip(
                  label: link.label,
                  semanticLabel: '${app.name} ${link.label.replaceAll(' ↗', '')}',
                  onTap: () => launchExternalLink(
                    context,
                    link.url,
                    fallbackLabel: '${app.name} ${link.label}',
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

class _CompactStoreChip extends StatefulWidget {
  const _CompactStoreChip({
    required this.label,
    required this.semanticLabel,
    required this.onTap,
  });

  final String label;
  final String semanticLabel;
  final VoidCallback onTap;

  @override
  State<_CompactStoreChip> createState() => _CompactStoreChipState();
}

class _CompactStoreChipState extends State<_CompactStoreChip> {
  bool _hovered = false;
  bool _focused = false;

  @override
  Widget build(BuildContext context) {
    final active = _hovered || _focused;
    final borderRadius = BorderRadius.circular(6);

    return Semantics(
      button: true,
      link: true,
      label: widget.semanticLabel,
      child: Material(
        color: active ? AppColors.accent : AppColors.canvas,
        shape: RoundedRectangleBorder(
          borderRadius: borderRadius,
          side: _focused
              ? const BorderSide(color: AppColors.brandDark, width: 2)
              : BorderSide.none,
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: widget.onTap,
          onHover: (value) => setState(() => _hovered = value),
          onFocusChange: (value) => setState(() => _focused = value),
          mouseCursor: SystemMouseCursors.click,
          borderRadius: borderRadius,
          overlayColor: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.pressed)) {
              return Colors.white.withValues(alpha: 0.16);
            }
            if (states.contains(WidgetState.focused)) {
              return AppColors.accent.withValues(alpha: 0.12);
            }
            return Colors.transparent;
          }),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            child: ExcludeSemantics(
              child: Text(
                widget.label,
                style: AppTextStyles.tag(
                  size: 11,
                  color: active ? Colors.white : AppColors.brandDark,
                  weight: FontWeight.w500,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
