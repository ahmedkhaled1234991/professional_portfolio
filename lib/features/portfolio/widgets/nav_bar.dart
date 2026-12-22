import 'dart:ui';

import 'package:flutter/material.dart';

import '../../../core/responsive/breakpoints.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/utils/cv_download.dart';
import '../../../data/profile.dart';

/// Minimal Apple-style frosted glass header matching ahmed_khaled_portfolio.html.
class PortfolioNavBar extends StatelessWidget {
  const PortfolioNavBar({
    super.key,
    required this.tier,
    required this.activeTab,
    required this.isScrolled,
    required this.onSelectTab,
    required this.onTapBrand,
    required this.onOpenDrawer,
  });

  final ScreenTier tier;
  final ValueNotifier<int> activeTab;
  final ValueNotifier<bool> isScrolled;
  final ValueChanged<int> onSelectTab;
  final VoidCallback onTapBrand;
  final VoidCallback onOpenDrawer;

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final horizontalPadding = Breakpoints.horizontalPaddingForWidth(width);
    // Index 5 is "Contact", rendered as the right-aligned primary CTA button.
    final navLinkCount = ProfileData.navTabs.length - 1;

    return ValueListenableBuilder<bool>(
      valueListenable: isScrolled,
      builder: (context, scrolled, child) {
        return ClipRect(
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 14, sigmaY: 14),
            child: Container(
              height: Breakpoints.headerHeight,
              decoration: const BoxDecoration(
                color: Color(0xD6F8FAFC), // rgba(248, 250, 252, 0.84)
                border: Border(
                  bottom: BorderSide(
                    color: Color(0x140F172A), // rgba(15, 23, 42, 0.08)
                  ),
                ),
              ),
              child: child,
            ),
          ),
        );
      },
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            maxWidth: Breakpoints.maxContentWidth + 64,
          ),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
            child: Row(
              children: [
                Flexible(child: _BrandMark(onTap: onTapBrand)),
                const SizedBox(width: 12),
                if (tier.isDesktop) ...[
                  Flexible(
                    flex: 3,
                    child: Align(
                      alignment: Alignment.centerRight,
                      child: SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: ValueListenableBuilder<int>(
                          valueListenable: activeTab,
                          builder: (context, currentIndex, _) {
                            return Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                for (int i = 0; i < navLinkCount; i++)
                                  _NavTabButton(
                                    label: ProfileData.navTabs[i],
                                    isActive: currentIndex == i,
                                    onTap: () => onSelectTab(i),
                                  ),
                                const SizedBox(width: 14),
                                _ContactCtaButton(
                                  isActive: currentIndex == navLinkCount,
                                  onPressed: () => onSelectTab(navLinkCount),
                                ),
                              ],
                            );
                          },
                        ),
                      ),
                    ),
                  ),
                ] else ...[
                  const Spacer(),
                  Semantics(
                    button: true,
                    label: 'Open navigation menu',
                    child: IconButton(
                      onPressed: onOpenDrawer,
                      tooltip: 'Open navigation menu',
                      icon: const Icon(
                        Icons.menu_rounded,
                        color: AppColors.brandDark,
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _BrandMark extends StatelessWidget {
  const _BrandMark({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: 'Scroll to top',
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(10),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const SizedBox(
                width: 10,
                height: 10,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: AppColors.accent,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Flexible(
                child: Text(
                  ProfileData.displayName,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyles.body(
                    size: 16,
                    weight: FontWeight.w700,
                    color: AppColors.brandDark,
                    height: 1.1,
                  ).copyWith(letterSpacing: -0.3),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NavTabButton extends StatefulWidget {
  const _NavTabButton({
    required this.label,
    required this.isActive,
    required this.onTap,
  });

  final String label;
  final bool isActive;
  final VoidCallback onTap;

  @override
  State<_NavTabButton> createState() => _NavTabButtonState();
}

class _NavTabButtonState extends State<_NavTabButton> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final disableAnimations = MediaQuery.disableAnimationsOf(context);
    final duration =
        disableAnimations ? Duration.zero : const Duration(milliseconds: 200);

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: Semantics(
        button: true,
        selected: widget.isActive,
        label: 'Jump to ${widget.label} section',
        child: InkWell(
          onTap: widget.onTap,
          borderRadius: BorderRadius.circular(8),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                AnimatedDefaultTextStyle(
                  duration: duration,
                  style: AppTextStyles.small(
                    size: 14,
                    color: widget.isActive || _hovered
                        ? AppColors.accent
                        : AppColors.brandMuted,
                    weight:
                        widget.isActive ? FontWeight.w600 : FontWeight.w500,
                    height: 1.1,
                  ),
                  child: Text(widget.label),
                ),
                const SizedBox(height: 4),
                AnimatedContainer(
                  duration: duration,
                  curve: const Cubic(0.22, 1, 0.36, 1),
                  height: 2,
                  width: widget.isActive ? 16 : 0,
                  decoration: BoxDecoration(
                    color: AppColors.accent,
                    borderRadius: BorderRadius.circular(AppRadii.pill),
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

class _ContactCtaButton extends StatelessWidget {
  const _ContactCtaButton({
    required this.isActive,
    required this.onPressed,
  });

  final bool isActive;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      selected: isActive,
      label: 'Jump to Contact section',
      child: TextButton(
        onPressed: onPressed,
        style: ButtonStyle(
          backgroundColor: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.hovered) || isActive) {
              return AppColors.accent;
            }
            return AppColors.brandDark;
          }),
          foregroundColor: const WidgetStatePropertyAll(Colors.white),
          padding: const WidgetStatePropertyAll(
            EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          ),
          shape: WidgetStatePropertyAll(
            RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(AppRadii.button),
            ),
          ),
          textStyle: WidgetStatePropertyAll(
            AppTextStyles.small(
              size: 13.5,
              color: Colors.white,
              weight: FontWeight.w600,
              height: 1.1,
            ),
          ),
        ),
        child: const Text('Contact'),
      ),
    );
  }
}

/// Drawer menu shown on mobile and tablet breakpoints.
class PortfolioDrawer extends StatelessWidget {
  const PortfolioDrawer({
    super.key,
    required this.activeTab,
    required this.onSelectTab,
  });

  final ValueNotifier<int> activeTab;
  final ValueChanged<int> onSelectTab;

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  const SizedBox(
                    width: 10,
                    height: 10,
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        color: AppColors.accent,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      ProfileData.displayName,
                      style: AppTextStyles.body(
                        size: 16,
                        weight: FontWeight.w700,
                        color: AppColors.brandDark,
                      ),
                    ),
                  ),
                  IconButton(
                    onPressed: () => Navigator.of(context).pop(),
                    tooltip: 'Close menu',
                    icon: const Icon(Icons.close_rounded),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              const Divider(color: AppColors.borderLight),
              const SizedBox(height: 12),
              ValueListenableBuilder<int>(
                valueListenable: activeTab,
                builder: (context, currentIndex, _) {
                  return Column(
                    children: [
                      for (int i = 0; i < ProfileData.navTabs.length; i++)
                        Padding(
                          padding: const EdgeInsets.only(bottom: 4),
                          child: ListTile(
                            shape: RoundedRectangleBorder(
                              borderRadius:
                                  BorderRadius.circular(AppRadii.button),
                            ),
                            selected: currentIndex == i,
                            selectedTileColor: AppColors.accentSoft,
                            title: Text(
                              ProfileData.navTabs[i],
                              style: AppTextStyles.body(
                                size: 15,
                                weight: currentIndex == i
                                    ? FontWeight.w700
                                    : FontWeight.w500,
                                color: currentIndex == i
                                    ? AppColors.accent
                                    : AppColors.brandDark,
                              ),
                            ),
                            trailing: Icon(
                              Icons.arrow_forward_rounded,
                              size: 18,
                              color: currentIndex == i
                                  ? AppColors.accent
                                  : AppColors.brandSubtle,
                            ),
                            onTap: () {
                              Navigator.of(context).pop();
                              onSelectTab(i);
                            },
                          ),
                        ),
                    ],
                  );
                },
              ),
              const Spacer(),
              FilledButton.icon(
                onPressed: () {
                  Navigator.of(context).pop();
                  downloadCv();
                },
                icon: const Icon(Icons.download_rounded, size: 18),
                label: const Text('Download CV'),
                style: FilledButton.styleFrom(
                  backgroundColor: AppColors.accent,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppRadii.button),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
