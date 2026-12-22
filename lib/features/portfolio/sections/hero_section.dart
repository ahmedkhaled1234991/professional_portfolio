import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/responsive/breakpoints.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/utils/cv_download.dart';
import '../../../core/utils/link_launcher.dart';
import '../../../data/profile.dart';
import '../widgets/social_button.dart';

/// Editorial hero section directly on canvas matching ahmed_khaled_portfolio.html.
class HeroSection extends StatelessWidget {
  const HeroSection({
    super.key,
    required this.tier,
    required this.onViewCaseStudies,
  });

  final ScreenTier tier;
  final VoidCallback onViewCaseStudies;

  @override
  Widget build(BuildContext context) {
    final photoSize = Breakpoints.profilePhotoSize(tier);

    return Padding(
      padding: EdgeInsets.only(top: tier.isMobile ? 8 : 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (tier.isMobile)
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _ProfilePhoto(size: photoSize),
                const SizedBox(height: 22),
                _HeroCopy(
                  tier: tier,
                  onViewCaseStudies: onViewCaseStudies,
                ),
              ],
            )
          else
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(
                  child: _HeroCopy(
                    tier: tier,
                    onViewCaseStudies: onViewCaseStudies,
                  ),
                ),
                SizedBox(width: 40.w.clamp(28, 52)),
                _ProfilePhoto(size: photoSize),
              ],
            ),
          SizedBox(height: tier.isMobile ? 36 : 44),
          _MetricsBand(tier: tier),
        ],
      ),
    );
  }
}

class _HeroCopy extends StatelessWidget {
  const _HeroCopy({
    required this.tier,
    required this.onViewCaseStudies,
  });

  final ScreenTier tier;
  final VoidCallback onViewCaseStudies;

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 740),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            ProfileData.fullName,
            style: AppTextStyles.body(
              size: 16,
              weight: FontWeight.w600,
              color: AppColors.accent,
              height: 1.3,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            ProfileData.headline,
            style: AppTextStyles.h1(tier),
          ),
          const SizedBox(height: 16),
          Text(
            ProfileData.summary,
            style: AppTextStyles.lead(),
          ),
          const SizedBox(height: 14),
          Text(
            ProfileData.availability,
            style: AppTextStyles.body(
              size: 14.5,
              weight: FontWeight.w500,
              color: AppColors.brandDark,
              height: 1.5,
            ),
          ),
          const SizedBox(height: 24),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              SocialButton(
                label: 'View case studies',
                variant: SocialButtonVariant.primary,
                onPressed: onViewCaseStudies,
              ),
              SocialButton(
                label: 'Download CV',
                icon: Icons.download_rounded,
                tooltip: 'Download Ahmed Khaled CV (PDF)',
                onPressed: downloadCv,
              ),
              SocialButton(
                label: 'LinkedIn',
                tooltip: 'Open LinkedIn profile',
                onPressed: () => launchExternalLink(
                  context,
                  ProfileData.linkedInUrl,
                  fallbackLabel: 'LinkedIn',
                ),
              ),
              SocialButton(
                label: 'WhatsApp',
                tooltip: 'Start a WhatsApp chat',
                onPressed: () => launchExternalLink(
                  context,
                  ProfileData.whatsAppUrl,
                  fallbackLabel: 'WhatsApp',
                ),
              ),
              TextButton(
                onPressed: () => launchExternalLink(
                  context,
                  ProfileData.gitHubUrl,
                  fallbackLabel: 'GitHub',
                ),
                style: TextButton.styleFrom(
                  foregroundColor: AppColors.brandMuted,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 12,
                  ),
                  textStyle: AppTextStyles.body(
                    size: 14,
                    weight: FontWeight.w600,
                    color: AppColors.brandMuted,
                    height: 1.2,
                  ),
                ),
                child: const Text('GitHub ↗'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ProfilePhoto extends StatelessWidget {
  const _ProfilePhoto({required this.size});

  final double size;

  @override
  Widget build(BuildContext context) {
    const outerRadius = 28.0;
    const framePadding = 4.0;
    const innerRadius = outerRadius - framePadding;

    return Semantics(
      image: true,
      label: ProfileData.profileImageSemanticLabel,
      child: Container(
        width: size,
        height: size,
        padding: const EdgeInsets.all(framePadding),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(outerRadius),
          color: AppColors.surface,
          border: Border.all(color: AppColors.borderLight),
          boxShadow: AppColors.cardShadowHover,
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(innerRadius),
          child: ColoredBox(
            color: AppColors.brandDark,
            child: Image.asset(
              ProfileData.profileImageAsset,
              fit: BoxFit.cover,
              alignment: const Alignment(0, -0.15),
              filterQuality: FilterQuality.high,
              isAntiAlias: true,
              gaplessPlayback: true,
              semanticLabel: ProfileData.profileImageSemanticLabel,
              errorBuilder: (_, _, _) {
                return Center(
                  child: Text(
                    ProfileData.initials,
                    style: AppTextStyles.h1(
                      size <= 140 ? ScreenTier.mobile : ScreenTier.desktop,
                    ).copyWith(color: Colors.white),
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}

class _MetricsBand extends StatelessWidget {
  const _MetricsBand({required this.tier});

  final ScreenTier tier;

  @override
  Widget build(BuildContext context) {
    final columns = tier.isDesktop ? 4 : 2;
    final metrics = ProfileData.metrics;

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 26),
      decoration: const BoxDecoration(
        border: Border(
          top: BorderSide(color: AppColors.borderLight),
          bottom: BorderSide(color: AppColors.borderLight),
        ),
      ),
      child: Column(
        children: [
          for (int row = 0; row < (metrics.length / columns).ceil(); row++) ...[
            if (row > 0) const SizedBox(height: 22),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                for (int col = 0; col < columns; col++) ...[
                  if (col > 0) const SizedBox(width: 24),
                  Expanded(
                    child: (row * columns + col) < metrics.length
                        ? Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                metrics[row * columns + col].value,
                                style: AppTextStyles.metric(size: 26),
                              ),
                              const SizedBox(height: 5),
                              Text(
                                metrics[row * columns + col].label,
                                style: AppTextStyles.small(
                                  size: 12.5,
                                  color: AppColors.brandMuted,
                                  height: 1.45,
                                ),
                              ),
                            ],
                          )
                        : const SizedBox.shrink(),
                  ),
                ],
              ],
            ),
          ],
        ],
      ),
    );
  }
}
