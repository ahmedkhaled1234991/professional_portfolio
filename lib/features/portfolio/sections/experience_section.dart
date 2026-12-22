import 'package:flutter/material.dart';

import '../../../core/responsive/breakpoints.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../data/experience.dart';
import '../widgets/bento_card.dart';
import '../widgets/chip_tag.dart';

/// 3-column experience and education bento strip matching ahmed_khaled_portfolio.html.
class ExperienceSection extends StatelessWidget {
  const ExperienceSection({
    super.key,
    required this.tier,
  });

  final ScreenTier tier;

  @override
  Widget build(BuildContext context) {
    final entries = ExperienceData.entries;
    final columns = tier.isDesktop ? 3 : 1;
    const gap = 20.0;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Experience and education',
          style: AppTextStyles.h2(tier),
        ),
        const SizedBox(height: 24),
        if (columns == 1)
          Column(
            children: [
              for (int i = 0; i < entries.length; i++) ...[
                if (i > 0) const SizedBox(height: gap),
                _TimelineCard(entry: entries[i]),
              ],
            ],
          )
        else
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (int i = 0; i < entries.length; i++) ...[
                  if (i > 0) const SizedBox(width: gap),
                  Expanded(child: _TimelineCard(entry: entries[i])),
                ],
              ],
            ),
          ),
      ],
    );
  }
}

class _TimelineCard extends StatelessWidget {
  const _TimelineCard({required this.entry});

  final TimelineEntry entry;

  @override
  Widget build(BuildContext context) {
    return BentoCard(
      radius: AppRadii.card,
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ChipTag(
            label: entry.period,
            tone: entry.isCurrent ? ChipTone.accent : ChipTone.neutral,
            fontWeight: FontWeight.w600,
          ),
          const SizedBox(height: 14),
          Text(
            entry.title,
            style: AppTextStyles.body(
              size: 16,
              weight: FontWeight.w700,
              color: AppColors.brandDark,
              height: 1.3,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            entry.subtitle,
            style: AppTextStyles.small(
              size: 12.5,
              weight: FontWeight.w600,
              color: AppColors.brandMuted,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            entry.description,
            style: AppTextStyles.body(
              size: 13.5,
              color: AppColors.brandMuted,
              height: 1.58,
            ),
          ),
        ],
      ),
    );
  }
}
