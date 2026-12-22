import 'package:flutter/material.dart';

import '../../../core/responsive/breakpoints.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/utils/link_launcher.dart';
import '../../../data/profile.dart';
import '../../../data/skills.dart';
import '../widgets/bento_card.dart';
import '../widgets/chip_tag.dart';

/// Architecture pipeline diagram + real production post-mortem (7:5 split).
class BlueprintSection extends StatelessWidget {
  const BlueprintSection({
    super.key,
    required this.tier,
  });

  final ScreenTier tier;

  @override
  Widget build(BuildContext context) {
    final header = tier.isMobile
        ? Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Architecture and a production post-mortem',
                style: AppTextStyles.h2(tier),
              ),
              const SizedBox(height: 12),
              _GitHubRepoButton(
                onTap: () => launchExternalLink(
                  context,
                  ProfileData.gitHubUrl,
                  fallbackLabel: 'GitHub',
                ),
              ),
            ],
          )
        : Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Expanded(
                child: Text(
                  'Architecture and a production post-mortem',
                  style: AppTextStyles.h2(tier),
                ),
              ),
              const SizedBox(width: 24),
              _GitHubRepoButton(
                onTap: () => launchExternalLink(
                  context,
                  ProfileData.gitHubUrl,
                  fallbackLabel: 'GitHub',
                ),
              ),
            ],
          );

    const pipelineCard = _PipelineDiagramCard();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        header,
        const SizedBox(height: 24),
        if (tier.isDesktop)
          const IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(flex: 7, child: pipelineCard),
                SizedBox(width: 24),
                Expanded(flex: 5, child: _PostMortemCard(stretched: true)),
              ],
            ),
          )
        else ...[
          pipelineCard,
          const SizedBox(height: 20),
          const _PostMortemCard(stretched: false),
        ],
      ],
    );
  }
}

class _GitHubRepoButton extends StatelessWidget {
  const _GitHubRepoButton({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.surface,
      borderRadius: BorderRadius.circular(AppRadii.button),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppRadii.button),
        hoverColor: AppColors.accentSoft,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppRadii.button),
            border: Border.all(color: AppColors.borderLight),
          ),
          child: Text(
            'Inspect GitHub Repositories ↗',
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

class _PipelineDiagramCard extends StatelessWidget {
  const _PipelineDiagramCard();

  @override
  Widget build(BuildContext context) {
    final layers = SkillsData.pipelineLayers;

    return BentoCard(
      radius: AppRadii.card,
      padding: const EdgeInsets.all(26),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Wrap(
            spacing: 12,
            runSpacing: 8,
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Text(
                SkillsData.pipelineTitle,
                style: AppTextStyles.body(
                  size: 16,
                  weight: FontWeight.w700,
                  color: AppColors.brandDark,
                  height: 1.3,
                ),
              ),
              const ChipTag(
                label: SkillsData.pipelineBadge,
                fontSize: 11,
              ),
            ],
          ),
          const SizedBox(height: 20),
          for (int i = 0; i < layers.length; i++) ...[
            _PipelineLayerBox(layer: layers[i]),
            if (layers[i].connectorBelow != null)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 10),
                child: Text(
                  layers[i].connectorBelow!,
                  textAlign: TextAlign.center,
                  style: AppTextStyles.tag(
                    size: 11,
                    color: AppColors.brandSubtle,
                    weight: FontWeight.w400,
                  ),
                ),
              ),
          ],
        ],
      ),
    );
  }
}

class _PipelineLayerBox extends StatelessWidget {
  const _PipelineLayerBox({required this.layer});

  final PipelineLayer layer;

  @override
  Widget build(BuildContext context) {
    final bg = layer.isDark ? AppColors.brandDark : AppColors.canvas;
    final border = layer.isDark ? AppColors.brandDark : AppColors.borderLight;
    final titleColor =
        layer.isDark ? AppColors.darkAccentText : AppColors.accent;
    final bodyColor =
        layer.isDark ? AppColors.darkMuted : AppColors.brandMuted;
    final badgeBg =
        layer.isDark ? const Color(0x1AFFFFFF) : AppColors.surface;
    final badgeBorder =
        layer.isDark ? Colors.transparent : AppColors.borderLight;
    final badgeText =
        layer.isDark ? AppColors.darkAccentSoft : AppColors.brandDark;

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(AppRadii.button),
        border: Border.all(color: border),
      ),
      child: Wrap(
        spacing: 12,
        runSpacing: 10,
        alignment: WrapAlignment.spaceBetween,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 380),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  layer.title,
                  style: AppTextStyles.tag(
                    size: 11.5,
                    color: titleColor,
                    weight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  layer.description,
                  style: AppTextStyles.small(
                    size: 12,
                    color: bodyColor,
                    height: 1.45,
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: badgeBg,
              borderRadius: BorderRadius.circular(6),
              border: badgeBorder == Colors.transparent
                  ? null
                  : Border.all(color: badgeBorder),
            ),
            child: Text(
              layer.badge,
              style: AppTextStyles.tag(
                size: 10.5,
                color: badgeText,
                weight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _PostMortemCard extends StatelessWidget {
  const _PostMortemCard({required this.stretched});

  final bool stretched;

  @override
  Widget build(BuildContext context) {
    return BentoCard(
      radius: AppRadii.card,
      padding: const EdgeInsets.all(26),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const ChipTag(
            label: SkillsData.postMortemBadge,
            tone: ChipTone.amber,
            fontSize: 10.5,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.6,
          ),
          const SizedBox(height: 14),
          Text(
            SkillsData.postMortemTitle,
            style: AppTextStyles.body(
              size: 16,
              weight: FontWeight.w700,
              color: AppColors.brandDark,
              height: 1.35,
            ),
          ),
          const SizedBox(height: 14),
          for (int i = 0; i < SkillsData.postMortemPoints.length; i++) ...[
            if (i > 0) const SizedBox(height: 10),
            RichText(
              text: TextSpan(
                style: AppTextStyles.small(
                  size: 12.5,
                  color: AppColors.brandMuted,
                  height: 1.55,
                ),
                children: [
                  TextSpan(
                    text: SkillsData.postMortemPoints[i].label,
                    style: const TextStyle(
                      fontWeight: FontWeight.w700,
                      color: AppColors.brandDark,
                    ),
                  ),
                  TextSpan(text: SkillsData.postMortemPoints[i].text),
                ],
              ),
            ),
          ],
          if (stretched) const Spacer(),
          const SizedBox(height: 18),
          const Divider(color: AppColors.surfaceSubtle),
          const SizedBox(height: 12),
          Wrap(
            spacing: 12,
            runSpacing: 6,
            alignment: WrapAlignment.spaceBetween,
            children: [
              Text(
                SkillsData.postMortemResultLeft,
                style: AppTextStyles.tag(
                  size: 11,
                  color: AppColors.brandMuted,
                ),
              ),
              Text(
                SkillsData.postMortemResultRight,
                style: AppTextStyles.tag(
                  size: 11,
                  color: AppColors.success,
                  weight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
