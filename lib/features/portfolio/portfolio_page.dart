import 'package:flutter/material.dart';

import '../../../core/responsive/breakpoints.dart';
import '../../../core/theme/app_colors.dart';
import '../../../data/profile.dart';
import 'scroll_controller.dart';
import 'sections/ai_workflow_section.dart';
import 'sections/blueprint_section.dart';
import 'sections/case_studies_section.dart';
import 'sections/contact_section.dart';
import 'sections/experience_section.dart';
import 'sections/hero_section.dart';
import 'sections/published_apps_section.dart';
import 'sections/skills_section.dart';
import 'widgets/nav_bar.dart';

/// Main scrollable portfolio page matching ahmed_khaled_portfolio.html spacing.
class PortfolioPage extends StatefulWidget {
  const PortfolioPage({super.key});

  @override
  State<PortfolioPage> createState() => _PortfolioPageState();
}

class _PortfolioPageState extends State<PortfolioPage> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  late final PortfolioScrollController _controller;

  @override
  void initState() {
    super.initState();
    _controller = PortfolioScrollController(
      sectionCount: ProfileData.navTabs.length,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final tier = Breakpoints.tierForWidth(width);
        final horizontalPadding = Breakpoints.horizontalPaddingForWidth(width);
        final sectionGap = tier.isMobile ? 64.0 : 88.0;

        return Scaffold(
          key: _scaffoldKey,
          backgroundColor: AppColors.canvas,
          endDrawer: tier.isDesktop
              ? null
              : PortfolioDrawer(
                  activeTab: _controller.activeTab,
                  onSelectTab: _controller.scrollToSection,
                ),
          body: Stack(
            children: [
              SelectionArea(
                child: SingleChildScrollView(
                  controller: _controller.scrollController,
                  physics: const ClampingScrollPhysics(),
                  child: Center(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(
                        maxWidth: Breakpoints.maxContentWidth + 64,
                      ),
                      child: Padding(
                        padding: EdgeInsets.fromLTRB(
                          horizontalPadding,
                          Breakpoints.headerHeight + (tier.isMobile ? 28 : 44),
                          horizontalPadding,
                          12,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            RepaintBoundary(
                              key: _controller.topKey,
                              child: HeroSection(
                                tier: tier,
                                onViewCaseStudies: () =>
                                    _controller.scrollToSection(0),
                              ),
                            ),
                            SizedBox(height: sectionGap),
                            RepaintBoundary(
                              key: _controller.sectionKeys[0],
                              child: CaseStudiesSection(tier: tier),
                            ),
                            SizedBox(height: sectionGap),
                            RepaintBoundary(
                              key: _controller.sectionKeys[1],
                              child: ExperienceSection(tier: tier),
                            ),
                            SizedBox(height: sectionGap),
                            RepaintBoundary(
                              key: _controller.sectionKeys[2],
                              child: SkillsSection(tier: tier),
                            ),
                            SizedBox(height: sectionGap),
                            RepaintBoundary(
                              key: _controller.sectionKeys[3],
                              child: BlueprintSection(tier: tier),
                            ),
                            SizedBox(height: sectionGap),
                            RepaintBoundary(
                              key: _controller.sectionKeys[4],
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  PublishedAppsSection(tier: tier),
                                  SizedBox(height: sectionGap),
                                  AiWorkflowSection(tier: tier),
                                ],
                              ),
                            ),
                            SizedBox(height: sectionGap),
                            RepaintBoundary(
                              key: _controller.sectionKeys[5],
                              child: ContactSection(tier: tier),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              Positioned(
                top: 0,
                left: 0,
                right: 0,
                child: PortfolioNavBar(
                  tier: tier,
                  activeTab: _controller.activeTab,
                  isScrolled: _controller.isScrolled,
                  onSelectTab: _controller.scrollToSection,
                  onTapBrand: _controller.scrollToTop,
                  onOpenDrawer: () =>
                      _scaffoldKey.currentState?.openEndDrawer(),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
