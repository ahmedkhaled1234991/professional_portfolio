import 'package:flutter/material.dart';

import '../../../core/responsive/breakpoints.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../data/skills.dart';
import '../widgets/bento_card.dart';

/// Dark bento banner detailing AI-assisted engineering workflow and guardrails.
class AiWorkflowSection extends StatelessWidget {
  const AiWorkflowSection({
    super.key,
    required this.tier,
  });

  final ScreenTier tier;

  @override
  Widget build(BuildContext context) {
    final steps = SkillsData.aiWorkflow;
    final columns = switch (tier) {
      ScreenTier.mobile => 1,
      ScreenTier.tablet => 2,
      ScreenTier.desktop => 4,
    };
    const gap = 16.0;

    return BentoCard(
      radius: AppRadii.largeBlock,
      backgroundColor: AppColors.brandDark,
      borderColor: AppColors.brandDark,
      enableHover: false,
      padding: EdgeInsets.all(tier.isMobile ? 26 : 38),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 720),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  SkillsData.aiTitle,
                  style: AppTextStyles.h2(tier).copyWith(color: Colors.white),
                ),
                const SizedBox(height: 12),
                Text(
                  SkillsData.aiSubtitle,
                  style: AppTextStyles.body(
                    size: tier.isMobile ? 14 : 15.5,
                    color: AppColors.darkMuted,
                    height: 1.6,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 28),
          for (int row = 0; row < (steps.length / columns).ceil(); row++) ...[
            if (row > 0) const SizedBox(height: gap),
            IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  for (int col = 0; col < columns; col++) ...[
                    if (col > 0) const SizedBox(width: gap),
                    Expanded(
                      child: (row * columns + col) < steps.length
                          ? _WorkflowTile(step: steps[row * columns + col])
                          : const SizedBox.shrink(),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _WorkflowTile extends StatelessWidget {
  const _WorkflowTile({required this.step});

  final WorkflowStep step;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.darkSurface,
        borderRadius: BorderRadius.circular(AppRadii.smallCard),
        border: Border.all(color: AppColors.darkBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            step.heading,
            style: AppTextStyles.tag(
              size: 11.5,
              color: AppColors.darkAccentText,
              weight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            step.description,
            style: AppTextStyles.small(
              size: 12.5,
              color: AppColors.darkMuted,
              height: 1.55,
            ),
          ),
        ],
      ),
    );
  }
}
