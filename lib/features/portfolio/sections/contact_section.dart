import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../core/responsive/breakpoints.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/utils/cv_download.dart';
import '../../../core/utils/link_launcher.dart';
import '../../../data/profile.dart';
import '../widgets/bento_card.dart';
import '../widgets/social_button.dart';

/// Hiring readiness contact card and minimal footer matching ahmed_khaled_portfolio.html.
class ContactSection extends StatelessWidget {
  const ContactSection({
    super.key,
    required this.tier,
  });

  final ScreenTier tier;

  Future<void> _copyEmail(BuildContext context) async {
    String message = 'Email copied';
    try {
      await Clipboard.setData(
        const ClipboardData(text: ProfileData.emailAddress),
      );
    } catch (_) {
      message = 'Email: ${ProfileData.emailAddress}';
    }
    if (!context.mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(
            message,
            style: AppTextStyles.tag(size: 12, color: Colors.white),
          ),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    final copyBlock = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Hiring a senior Flutter developer?',
          style: AppTextStyles.h2(tier),
        ),
        const SizedBox(height: 10),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 560),
          child: Text(
            'Available for immediate joining in Senior / Lead Flutter roles '
            '(Remote, Hybrid in Cairo, or Relocation across GCC).',
            style: AppTextStyles.body(
              size: tier.isMobile ? 14 : 15.5,
              color: AppColors.brandMuted,
            ),
          ),
        ),
        const SizedBox(height: 10),
        Text(
          '${ProfileData.emailAddress} • ${ProfileData.phoneDisplay}',
          style: AppTextStyles.tag(
            size: 12,
            color: AppColors.brandDark,
            weight: FontWeight.w500,
          ),
        ),
      ],
    );

    final actions = Wrap(
      spacing: 10,
      runSpacing: 10,
      children: [
        SocialButton(
          label: 'Copy Email Address',
          variant: SocialButtonVariant.primary,
          onPressed: () => _copyEmail(context),
        ),
        SocialButton(
          label: 'Send Direct Email',
          onPressed: () => launchExternalLink(
            context,
            ProfileData.emailUrl,
            fallbackLabel: 'Email',
          ),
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
      ],
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        BentoCard(
          radius: AppRadii.largeBlock,
          padding: EdgeInsets.all(tier.isMobile ? 26 : 38),
          enableHover: false,
          child: tier.isDesktop
              ? Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(flex: 6, child: copyBlock),
                    const SizedBox(width: 28),
                    Expanded(flex: 5, child: actions),
                  ],
                )
              : Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    copyBlock,
                    const SizedBox(height: 22),
                    actions,
                  ],
                ),
        ),
        SizedBox(height: tier.isMobile ? 48 : 64),
        Container(
          padding: const EdgeInsets.symmetric(vertical: 28),
          decoration: const BoxDecoration(
            border: Border(
              top: BorderSide(color: AppColors.dividerSoft),
            ),
          ),
          alignment: Alignment.center,
          child: Text(
            '${ProfileData.fullName} • ${ProfileData.role} • 2026',
            textAlign: TextAlign.center,
            style: AppTextStyles.tag(
              size: 12,
              color: AppColors.brandMuted,
              weight: FontWeight.w400,
            ),
          ),
        ),
      ],
    );
  }
}
