import 'package:flutter/material.dart';

import '../../../core/responsive/breakpoints.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/utils/link_launcher.dart';
import '../../../data/profile.dart';
import '../../../data/projects.dart';
import '../widgets/bento_card.dart';
import '../widgets/case_dialog.dart';
import '../widgets/chip_tag.dart';

/// Flagship case studies grid matching ahmed_khaled_portfolio.html.
class CaseStudiesSection extends StatelessWidget {
  const CaseStudiesSection({
    super.key,
    required this.tier,
  });

  final ScreenTier tier;

  @override
  Widget build(BuildContext context) {
    final columns = tier.isMobile ? 1 : 2;
    const gap = 24.0;
    final items = ProjectsData.caseStudies;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _SectionHeading(tier: tier),
        const SizedBox(height: 28),
        for (int row = 0; row < (items.length / columns).ceil(); row++) ...[
          if (row > 0) const SizedBox(height: gap),
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (int col = 0; col < columns; col++) ...[
                  if (col > 0) const SizedBox(width: gap),
                  Expanded(
                    child: (row * columns + col) < items.length
                        ? _CaseStudyCard(project: items[row * columns + col])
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

class _SectionHeading extends StatelessWidget {
  const _SectionHeading({required this.tier});

  final ScreenTier tier;

  @override
  Widget build(BuildContext context) {
    final rightSide = Column(
      crossAxisAlignment:
          tier.isMobile ? CrossAxisAlignment.start : CrossAxisAlignment.end,
      children: [
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420),
          child: Text(
            ProfileData.ndaNote,
            textAlign: tier.isMobile ? TextAlign.left : TextAlign.right,
            style: AppTextStyles.body(
              size: 14,
              color: AppColors.brandMuted,
              height: 1.5,
            ),
          ),
        ),
        const SizedBox(height: 10),
        _OutlinedMonoAction(
          label: 'Inspect Public Code Sample ↗',
          onTap: () => launchExternalLink(
            context,
            ProfileData.publicCodeSampleUrl,
            fallbackLabel: 'GitHub Code Sample',
          ),
        ),
      ],
    );

    if (tier.isMobile) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Selected work', style: AppTextStyles.h2(tier)),
          const SizedBox(height: 10),
          rightSide,
        ],
      );
    }

    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Expanded(
          child: Text('Selected work', style: AppTextStyles.h2(tier)),
        ),
        const SizedBox(width: 24),
        rightSide,
      ],
    );
  }
}

class _CaseStudyCard extends StatelessWidget {
  const _CaseStudyCard({required this.project});

  final CaseStudy project;

  ChipTone _toChipTone(CaseBadgeTone tone) {
    return switch (tone) {
      CaseBadgeTone.neutral => ChipTone.neutral,
      CaseBadgeTone.accent => ChipTone.accent,
      CaseBadgeTone.success => ChipTone.success,
    };
  }

  @override
  Widget build(BuildContext context) {
    return BentoCard(
      padding: const EdgeInsets.all(28),
      radius: AppRadii.card,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            spacing: 8,
            runSpacing: 8,
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              ChipTag(
                label: project.ownershipBadge,
                tone: _toChipTone(project.ownershipTone),
                fontWeight: FontWeight.w500,
              ),
              ChipTag(
                label: project.highlightBadge,
                tone: _toChipTone(project.highlightTone),
                fontWeight: FontWeight.w600,
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            project.title,
            style: AppTextStyles.cardTitle().copyWith(
              fontFamily:
                  project.isArabicTitle ? 'Cairo' : AppTextStyles.sansFamily,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            project.scopeLine,
            style: AppTextStyles.tag(
              size: 11,
              color: AppColors.accent,
              weight: FontWeight.w500,
            ).copyWith(height: 1.45),
          ),
          const SizedBox(height: 16),
          RichText(
            text: TextSpan(
              style: AppTextStyles.body(
                size: 14,
                color: AppColors.brandMuted,
                height: 1.6,
              ),
              children: [
                TextSpan(
                  text: project.challengeLabel,
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    color: AppColors.brandDark,
                  ),
                ),
                TextSpan(text: project.challengeText),
              ],
            ),
          ),
          const SizedBox(height: 12),
          RichText(
            text: TextSpan(
              style: AppTextStyles.body(
                size: 14,
                color: AppColors.brandMuted,
                height: 1.6,
              ),
              children: [
                TextSpan(
                  text: project.impactLabel,
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    color: AppColors.brandDark,
                  ),
                ),
                TextSpan(text: project.impactText),
              ],
            ),
          ),
          const Spacer(),
          const SizedBox(height: 22),
          const Divider(color: AppColors.dividerSoft),
          const SizedBox(height: 16),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: [
              for (final tech in project.stack)
                ChipTag(
                  label: tech,
                  tone: ChipTone.canvas,
                  isPill: false,
                  fontSize: 11,
                ),
            ],
          ),
          const SizedBox(height: 16),
          Wrap(
            spacing: 8,
            runSpacing: 10,
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final link in project.storeLinks)
                    _StoreButton(
                      label: link.label,
                      isPrimary: link.isPrimary,
                      onTap: () => launchExternalLink(
                        context,
                        link.url,
                        fallbackLabel: link.label,
                      ),
                    ),
                ],
              ),
              Semantics(
                button: true,
                label: 'Open details for ${project.title}',
                child: InkWell(
                  onTap: () => showCaseStudyDialog(context, project),
                  borderRadius: BorderRadius.circular(8),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 6,
                      vertical: 6,
                    ),
                    child: Text(
                      project.modalButtonLabel,
                      style: AppTextStyles.small(
                        size: 12.5,
                        color: AppColors.accent,
                        weight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _StoreButton extends StatelessWidget {
  const _StoreButton({
    required this.label,
    required this.isPrimary,
    required this.onTap,
  });

  final String label;
  final bool isPrimary;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: isPrimary ? AppColors.brandDark : AppColors.canvas,
      borderRadius: BorderRadius.circular(AppRadii.chip),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppRadii.chip),
        hoverColor: isPrimary
            ? AppColors.accent
            : AppColors.accent.withValues(alpha: 0.08),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppRadii.chip),
            border: isPrimary
                ? null
                : Border.all(color: AppColors.borderLight),
          ),
          child: Text(
            label,
            style: AppTextStyles.tag(
              size: 11.5,
              color: isPrimary ? Colors.white : AppColors.brandDark,
              weight: FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }
}

class _OutlinedMonoAction extends StatelessWidget {
  const _OutlinedMonoAction({
    required this.label,
    required this.onTap,
  });

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.surface,
      borderRadius: BorderRadius.circular(AppRadii.chip),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppRadii.chip),
        hoverColor: AppColors.accentSoft,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppRadii.chip),
            border: Border.all(color: AppColors.borderLight),
          ),
          child: Text(
            label,
            style: AppTextStyles.tag(
              size: 11.5,
              color: AppColors.brandDark,
              weight: FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }
}
