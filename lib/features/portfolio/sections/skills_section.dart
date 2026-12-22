import 'package:flutter/material.dart';

import '../../../core/responsive/breakpoints.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../data/skills.dart';
import '../widgets/bento_card.dart';

/// 4-column technical skills matrix matching ahmed_khaled_portfolio.html.
class SkillsSection extends StatelessWidget {
  const SkillsSection({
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
    const gap = 20.0;
    final categories = SkillsData.categories;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Technical skills',
          style: AppTextStyles.h2(tier),
        ),
        const SizedBox(height: 24),
        for (int row = 0; row < (categories.length / columns).ceil(); row++) ...[
          if (row > 0) const SizedBox(height: gap),
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (int col = 0; col < columns; col++) ...[
                  if (col > 0) const SizedBox(width: gap),
                  Expanded(
                    child: (row * columns + col) < categories.length
                        ? _SkillCard(category: categories[row * columns + col])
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

class _SkillCard extends StatelessWidget {
  const _SkillCard({required this.category});

  final SkillCategory category;

  @override
  Widget build(BuildContext context) {
    return BentoCard(
      radius: AppRadii.card,
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            category.title,
            style: AppTextStyles.body(
              size: 16,
              weight: FontWeight.w700,
              color: AppColors.brandDark,
              height: 1.3,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            category.summary,
            style: AppTextStyles.small(
              size: 13,
              color: AppColors.brandMuted,
              height: 1.6,
            ),
          ),
        ],
      ),
    );
  }
}
