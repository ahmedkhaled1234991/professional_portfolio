import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:professional_portfolio/app.dart';
import 'package:professional_portfolio/data/apps.dart';
import 'package:professional_portfolio/data/profile.dart';

const _urlLauncherChannel = MethodChannel('plugins.flutter.io/url_launcher');

Future<void> _loadBundledFonts() async {
  Future<void> loadFamily(String family, List<String> files) async {
    final loader = FontLoader(family);
    for (final path in files) {
      final bytes = await File(path).readAsBytes();
      loader.addFont(Future.value(ByteData.sublistView(bytes)));
    }
    await loader.load();
  }

  await loadFamily('PlusJakartaSans', [
    'assets/fonts/PlusJakartaSans-Regular.ttf',
    'assets/fonts/PlusJakartaSans-Medium.ttf',
    'assets/fonts/PlusJakartaSans-SemiBold.ttf',
    'assets/fonts/PlusJakartaSans-Bold.ttf',
  ]);
  await loadFamily('JetBrainsMono', [
    'assets/fonts/JetBrainsMono-Regular.ttf',
    'assets/fonts/JetBrainsMono-Medium.ttf',
    'assets/fonts/JetBrainsMono-SemiBold.ttf',
  ]);
  await loadFamily('Cairo', [
    'assets/fonts/Cairo-Regular.ttf',
    'assets/fonts/Cairo-SemiBold.ttf',
    'assets/fonts/Cairo-Bold.ttf',
  ]);
}

Future<void> _pumpAtSize(WidgetTester tester, Size size) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1.0;
  addTearDown(() {
    tester.view.resetPhysicalSize();
    tester.view.resetDevicePixelRatio();
  });

  await tester.pumpWidget(const PortfolioRoot());
  await tester.pumpAndSettle();
}

void main() {
  final launchedUrls = <String>[];
  String? copiedText;
  bool shouldLaunchSucceed = true;

  setUpAll(() async {
    await _loadBundledFonts();
  });

  setUp(() {
    launchedUrls.clear();
    copiedText = null;
    shouldLaunchSucceed = true;
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(_urlLauncherChannel, (call) async {
      final args = call.arguments;
      if (args is Map && args['url'] is String) {
        launchedUrls.add(args['url'] as String);
      }
      return shouldLaunchSucceed;
    });
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(SystemChannels.platform, (call) async {
      if (call.method == 'Clipboard.setData' && call.arguments is Map) {
        copiedText = (call.arguments as Map)['text'] as String?;
      }
      return null;
    });
  });

  tearDown(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(_urlLauncherChannel, null);
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(SystemChannels.platform, null);
  });

  group('Responsive layout has no overflow', () {
    for (final width in [320.0, 390.0, 768.0, 1024.0, 1440.0, 1920.0]) {
      testWidgets('renders cleanly at ${width.toInt()}px width', (tester) async {
        final height = width < 640 ? 844.0 : 900.0;
        await _pumpAtSize(tester, Size(width, height));

        expect(find.byType(SelectionArea), findsOneWidget);
        expect(find.text(ProfileData.headline), findsOneWidget);
        expect(tester.takeException(), isNull);

        // Scroll through the whole page to verify every section lays out cleanly.
        final scrollable = find.byType(Scrollable).first;
        await tester.drag(scrollable, const Offset(0, -1800));
        await tester.pumpAndSettle();
        await tester.drag(scrollable, const Offset(0, -2400));
        await tester.pumpAndSettle();

        expect(tester.takeException(), isNull);
      });
    }

    testWidgets('resizing across breakpoints produces no errors', (tester) async {
      await _pumpAtSize(tester, const Size(390, 844));
      expect(find.byTooltip('Open navigation menu'), findsOneWidget);

      tester.view.physicalSize = const Size(768, 1024);
      await tester.pumpAndSettle();
      expect(find.byTooltip('Open navigation menu'), findsOneWidget);
      expect(tester.takeException(), isNull);

      tester.view.physicalSize = const Size(1440, 900);
      await tester.pumpAndSettle();
      expect(find.text('Case studies'), findsOneWidget);
      expect(find.byTooltip('Open navigation menu'), findsNothing);
      expect(tester.takeException(), isNull);
    });
  });

  group('Navigation, content, and dialogs', () {
    testWidgets('desktop nav tabs scroll to target sections', (tester) async {
      await _pumpAtSize(tester, const Size(1440, 900));

      final scrollController = tester
          .widget<SingleChildScrollView>(find.byWidgetPredicate(
            (w) =>
                w is SingleChildScrollView &&
                w.scrollDirection == Axis.vertical,
          ))
          .controller!;
      expect(scrollController.offset, 0);

      await tester.tap(find.text('Contact').first);
      await tester.pumpAndSettle();

      expect(scrollController.offset, greaterThan(500));
      expect(tester.takeException(), isNull);
    });

    testWidgets('mobile drawer navigates to a section', (tester) async {
      await _pumpAtSize(tester, const Size(390, 844));

      await tester.tap(find.byTooltip('Open navigation menu'));
      await tester.pumpAndSettle();

      expect(find.byType(Drawer), findsOneWidget);
      await tester.tap(find.descendant(
        of: find.byType(Drawer),
        matching: find.text('Skills'),
      ));
      await tester.pumpAndSettle();

      expect(find.byType(Drawer), findsNothing);
      final scrollController = tester
          .widget<SingleChildScrollView>(find.byWidgetPredicate(
            (w) =>
                w is SingleChildScrollView &&
                w.scrollDirection == Axis.vertical,
          ))
          .controller!;
      expect(scrollController.offset, greaterThan(200));
    });

    testWidgets('case study modal opens and closes cleanly', (tester) async {
      await _pumpAtSize(tester, const Size(1440, 900));

      await tester.tap(find.text('Case studies').first);
      await tester.pumpAndSettle();

      final modalTrigger = find.text('Telemetry & Specs →').first;
      await tester.tap(modalTrigger);
      await tester.pumpAndSettle();

      expect(find.byType(Dialog), findsOneWidget);
      expect(
        find.text('Easacc POS — Telemetry & Hardware Isolation'),
        findsOneWidget,
      );

      await tester.tap(find.text('Close Details'));
      await tester.pumpAndSettle();
      expect(find.byType(Dialog), findsNothing);
    });

    testWidgets('renders architecture pipeline, post-mortem, and 8 apps',
        (tester) async {
      await _pumpAtSize(tester, const Size(1440, 900));

      expect(
        find.text('Offline-First POS & Native Hardware Pipeline'),
        findsOneWidget,
      );
      expect(find.text('PRODUCTION POST-MORTEM'), findsOneWidget);
      expect(find.text('7 Google Play'), findsOneWidget);
      expect(find.text('6 App Store'), findsOneWidget);
      expect(AppsData.apps.length, 8);
      expect(find.text('How I use AI tools'), findsOneWidget);
    });
  });

  group('Links, CV, and accessibility', () {
    testWidgets('hero and contact contain LinkedIn, WhatsApp, and Download CV',
        (tester) async {
      await _pumpAtSize(tester, const Size(1440, 900));

      expect(find.text('LinkedIn'), findsNWidgets(2));
      expect(find.text('WhatsApp'), findsNWidgets(2));
      expect(find.text('Download CV'), findsNWidgets(2));
      expect(
        find.bySemanticsLabel(ProfileData.profileImageSemanticLabel),
        findsWidgets,
      );
    });

    testWidgets('external link buttons launch expected URLs', (tester) async {
      await _pumpAtSize(tester, const Size(1440, 900));

      await tester.tap(find.text('LinkedIn').first);
      await tester.pumpAndSettle();
      await tester.tap(find.text('WhatsApp').first);
      await tester.pumpAndSettle();
      await tester.tap(find.text('GitHub ↗').first);
      await tester.pumpAndSettle();

      expect(
        launchedUrls,
        containsAll([
          ProfileData.linkedInUrl,
          ProfileData.whatsAppUrl,
          ProfileData.gitHubUrl,
        ]),
      );

      // Jump to contact section via header button and test direct email link.
      await tester.tap(find.text('Contact').first);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Send Direct Email'));
      await tester.pumpAndSettle();
      expect(launchedUrls, contains(ProfileData.emailUrl));

      // Verify store directory URLs match the HTML reference.
      final allAppUrls =
          AppsData.apps.expand((a) => a.links).map((l) => l.url).toList();
      expect(
        allAppUrls,
        containsAll([
          'https://play.google.com/store/apps/details?id=com.easacc.easacc_pos',
          'https://apps.apple.com/us/app/easacc-pos/id6472719244',
          'https://play.google.com/store/apps/details?id=com.easacc.pos_mamagment',
          'https://apps.apple.com/us/app/easacc/id6472909258',
          'https://play.google.com/store/apps/details?id=seer.explain.com',
          'https://play.google.com/store/apps/details?id=com.vedu.platforms',
        ]),
      );
    });

    testWidgets('copy email button shows confirmation SnackBar',
        (tester) async {
      await _pumpAtSize(tester, const Size(1440, 900));

      await tester.tap(find.text('Contact').first);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Copy Email Address'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 250));

      expect(copiedText, ProfileData.emailAddress);
      expect(find.byType(SnackBar), findsOneWidget);
      expect(find.text('Email copied'), findsOneWidget);
    });

    testWidgets('store chips are keyboard focusable and activate with Enter',
        (tester) async {
      await _pumpAtSize(tester, const Size(1440, 900));

      final chipFinder = find.bySemanticsLabel('Easacc POS Play Store');
      expect(chipFinder, findsOneWidget);

      await tester.ensureVisible(chipFinder);
      await tester.pumpAndSettle();

      final inkWellFinder = find.descendant(
        of: chipFinder,
        matching: find.byType(InkWell),
      );
      expect(inkWellFinder, findsOneWidget);

      // Request focus on the InkWell's own FocusNode via its child element.
      final childFinder = find.descendant(
        of: inkWellFinder,
        matching: find.byType(Padding),
      );
      final chipFocusNode = Focus.of(tester.element(childFinder.first));
      chipFocusNode.requestFocus();
      await tester.pumpAndSettle();
      expect(chipFocusNode.hasPrimaryFocus, isTrue);

      await tester.sendKeyEvent(LogicalKeyboardKey.enter);
      await tester.pumpAndSettle();

      expect(
        launchedUrls,
        contains(
          'https://play.google.com/store/apps/details?id=com.easacc.easacc_pos',
        ),
      );
    });

    testWidgets('failed link launch displays a SnackBar', (tester) async {
      shouldLaunchSucceed = false;
      await _pumpAtSize(tester, const Size(1440, 900));

      await tester.tap(find.text('LinkedIn').first);
      await tester.pumpAndSettle();

      expect(find.byType(SnackBar), findsOneWidget);
      expect(find.textContaining('Could not open LinkedIn'), findsOneWidget);
    });
  });
}
