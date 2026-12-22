import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../data/projects.dart';

/// Shows the case study deep-dive modal styled after ahmed_khaled_portfolio.html.
Future<void> showCaseStudyDialog(BuildContext context, CaseStudy project) {
  return showDialog<void>(
    context: context,
    barrierColor: const Color(0x660F172A), // slate-900/40
    builder: (context) => CaseStudyDialog(project: project),
  );
}

class CaseStudyDialog extends StatelessWidget {
  const CaseStudyDialog({
    super.key,
    required this.project,
  });

  final CaseStudy project;

  @override
  Widget build(BuildContext context) {
    final isCompact = MediaQuery.sizeOf(context).width < 640;

    return Dialog(
      backgroundColor: AppColors.surface,
      surfaceTintColor: Colors.transparent,
      insetPadding: EdgeInsets.symmetric(
        horizontal: isCompact ? 16 : 32,
        vertical: 24,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadii.largeBlock),
        side: const BorderSide(color: Color(0x261E293B)),
      ),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 576, maxHeight: 720),
        child: SelectionArea(
          child: Padding(
            padding: EdgeInsets.all(isCompact ? 22 : 30),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            project.modalTag,
                            style: AppTextStyles.tag(
                              size: 11.5,
                              color: AppColors.brandMuted,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            project.modalTitle,
                            style: AppTextStyles.cardTitle().copyWith(
                              fontFamily: project.isArabicTitle
                                  ? 'Cairo'
                                  : AppTextStyles.sansFamily,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 12),
                    Semantics(
                      button: true,
                      label: 'Close case study',
                      child: InkWell(
                        onTap: () => Navigator.of(context).pop(),
                        borderRadius: BorderRadius.circular(AppRadii.pill),
                        child: Container(
                          width: 32,
                          height: 32,
                          decoration: const BoxDecoration(
                            color: AppColors.canvas,
                            shape: BoxShape.circle,
                          ),
                          alignment: Alignment.center,
                          child: const Icon(
                            Icons.close_rounded,
                            size: 17,
                            color: AppColors.brand,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 18),
                Flexible(
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        for (int i = 0; i < project.modalPoints.length; i++) ...[
                          if (i > 0) const SizedBox(height: 12),
                          RichText(
                            text: TextSpan(
                              style: AppTextStyles.body(
                                size: 14,
                                color: AppColors.brandMuted,
                                height: 1.6,
                              ),
                              children: [
                                TextSpan(
                                  text: project.modalPoints[i].heading,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w700,
                                    color: AppColors.brandDark,
                                  ),
                                ),
                                TextSpan(text: project.modalPoints[i].body),
                              ],
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                const Divider(color: AppColors.dividerSoft),
                const SizedBox(height: 14),
                Align(
                  alignment: Alignment.centerRight,
                  child: Tooltip(
                    message: 'Close case study',
                    child: FilledButton(
                      onPressed: () => Navigator.of(context).pop(),
                      style: FilledButton.styleFrom(
                        backgroundColor: AppColors.brand,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 18,
                          vertical: 11,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(AppRadii.button),
                        ),
                        textStyle: AppTextStyles.small(
                          size: 12.5,
                          color: Colors.white,
                          weight: FontWeight.w600,
                          height: 1.1,
                        ),
                      ),
                      child: const Text('Close Details'),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
