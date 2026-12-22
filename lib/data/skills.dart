/// Technical skills, architecture pipeline, post-mortem, and AI workflow data.
class SkillCategory {
  const SkillCategory({
    required this.title,
    required this.summary,
  });

  final String title;
  final String summary;
}

class PipelineLayer {
  const PipelineLayer({
    required this.title,
    required this.description,
    required this.badge,
    this.isDark = false,
    this.connectorBelow,
  });

  final String title;
  final String description;
  final String badge;
  final bool isDark;
  final String? connectorBelow;
}

class PostMortemPoint {
  const PostMortemPoint({
    required this.label,
    required this.text,
  });

  final String label;
  final String text;
}

class WorkflowStep {
  const WorkflowStep({
    required this.heading,
    required this.description,
  });

  final String heading;
  final String description;
}

abstract final class SkillsData {
  static const List<SkillCategory> categories = [
    SkillCategory(
      title: 'Architecture & State',
      summary:
          'Clean Architecture, SOLID, Design Patterns, MVC, BLoC / Cubit, '
          'Riverpod, Provider, GetX, Material 3 & Cupertino adaptive layouts.',
    ),
    SkillCategory(
      title: 'Native & Hardware',
      summary:
          'Dart, Kotlin, Swift, Java, C++, Platform Channels, Dart FFI, '
          'Bluetooth (BLE), and ESC/POS thermal printers (iMin, Sunmi, Epson).',
    ),
    SkillCategory(
      title: 'Payments & SDKs',
      summary:
          'Paymob, Fawry, Nearpay, Surepay, Namipay (NFC & SoftPOS), Google '
          'Maps API, Zoom SDK, and Firebase Ecosystem (Auth, Firestore, FCM).',
    ),
    SkillCategory(
      title: 'Data, Realtime & Ops',
      summary:
          'SQLite, Hive, Firestore, RESTful APIs, WebSockets, SignalR, '
          'Firebase Crashlytics, Sentry, App Store Connect & Google Play Console.',
    ),
  ];

  static const String pipelineTitle =
      'Offline-First POS & Native Hardware Pipeline';
  static const String pipelineBadge = 'Simplified diagram';

  static const List<PipelineLayer> pipelineLayers = [
    PipelineLayer(
      title: 'Layer 1 • Presentation (60fps UI)',
      description:
          'Feature-First Clean Architecture • BLoC/Cubit • Adaptive Mobile & '
          'Windows Desktop',
      badge: 'Zero Blocking I/O',
      connectorBelow: '↓ Domain UseCases & Idempotent Command Queue ↓',
    ),
    PipelineLayer(
      title: 'Layer 2 • Local Persistence & Sync Worker',
      description:
          'SQLite Transactional Ledger + Outbox Sync (REST / SignalR) with '
          'Retry Backoff',
      badge: 'Works offline',
      connectorBelow: '↓ Background Dart Isolates + Platform Channels / FFI ↓',
    ),
    PipelineLayer(
      title: 'Layer 3 • Native Hardware & SoftPOS Bridge',
      description:
          'Kotlin / Swift / C++ ESC/POS Rasterizer (USB/BLE/LAN) + Nearpay / '
          'Namipay NFC SDKs',
      badge: '157ms Dispatch',
      isDark: true,
    ),
  ];

  static const String postMortemBadge = 'PRODUCTION POST-MORTEM';
  static const String postMortemTitle =
      'Solving Arabic Thermal Print Frame Drops & Duplicate Sync Receipts';
  static const List<PostMortemPoint> postMortemPoints = [
    PostMortemPoint(
      label: 'Symptom: ',
      text:
          'Under burst checkout loads on 2GB-RAM Android POS terminals, '
          'rendering mixed Arabic/English ESC/POS bitmaps caused dropped '
          'frames and occasional duplicate cloud orders when Wi-Fi flapped '
          'mid-request.',
    ),
    PostMortemPoint(
      label: 'Root Cause: ',
      text:
          'Synchronous canvas-to-byte conversion ran on the root isolate, '
          'while HTTP retries lacked client-generated idempotency keys.',
    ),
    PostMortemPoint(
      label: 'Fix & Verification: ',
      text:
          'Moved bitmap encoding into a pooled Isolate, added client-generated '
          'UUIDv4 idempotency keys in the SQLite outbox, and verified zero '
          'duplicates across 500+ simulated network drop cycles.',
    ),
  ];
  static const String postMortemResultLeft = 'Result: 0 Duplicate Orders';
  static const String postMortemResultRight = '157ms order-to-print';

  static const String aiTitle = 'How I use AI tools';
  static const String aiSubtitle =
      'I use AI assistants for prototyping, boilerplate and edge-case tests. '
      'Everything goes through the same review, analysis and testing checks '
      'before release.';

  static const List<WorkflowStep> aiWorkflow = [
    WorkflowStep(
      heading: '01 / Spec-First Rules',
      description:
          'Repository-level architectural contracts (AGENTS.md) enforcing Clean '
          'Architecture & SOLID patterns before code generation.',
    ),
    WorkflowStep(
      heading: '02 / Secret & Env Isolation',
      description:
          'Isolated feature branches, pre-commit secret scanning, and strict '
          'environment separation for payment & merchant keys.',
    ),
    WorkflowStep(
      heading: '03 / Automated Gates',
      description:
          'Zero-warning flutter analyze, unit/BLoC test verification, and '
          'Crashlytics/Sentry release monitoring.',
    ),
    WorkflowStep(
      heading: '04 / Performance Audit',
      description:
          'Manual DevTools profiling to maintain sub-160ms execution budgets '
          'and <70MB memory footprints on POS hardware.',
    ),
  ];
}
