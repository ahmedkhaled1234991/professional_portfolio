import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'core/responsive/breakpoints.dart';
import 'core/theme/app_theme.dart';
import 'data/profile.dart';
import 'features/portfolio/portfolio_page.dart';

/// Root responsive wrapper combining LayoutBuilder breakpoints with ScreenUtil.
class PortfolioRoot extends StatelessWidget {
  const PortfolioRoot({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final w = constraints.maxWidth.isFinite ? constraints.maxWidth : 1440.0;
        final design = Breakpoints.designSizeForWidth(w);
        return ScreenUtilInit(
          designSize: design,
          minTextAdapt: true,
          splitScreenMode: true,
          builder: (_, _) => const PortfolioApp(),
        );
      },
    );
  }
}

/// Top-level Material application configuration.
class PortfolioApp extends StatelessWidget {
  const PortfolioApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '${ProfileData.fullName} — ${ProfileData.role}',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      home: const PortfolioPage(),
    );
  }
}
