/// Flagship portfolio case studies matching ahmed_khaled_portfolio.html.
enum CaseBadgeTone { neutral, accent, success }

class CaseStoreLink {
  const CaseStoreLink({
    required this.label,
    required this.url,
    this.isPrimary = false,
  });

  final String label;
  final String url;
  final bool isPrimary;
}

class CaseModalPoint {
  const CaseModalPoint({
    required this.heading,
    required this.body,
  });

  final String heading;
  final String body;
}

class CaseStudy {
  const CaseStudy({
    required this.id,
    required this.title,
    required this.scopeLine,
    required this.ownershipBadge,
    required this.highlightBadge,
    required this.ownershipTone,
    required this.highlightTone,
    required this.challengeLabel,
    required this.challengeText,
    required this.impactLabel,
    required this.impactText,
    required this.stack,
    required this.storeLinks,
    required this.modalButtonLabel,
    required this.modalTag,
    required this.modalTitle,
    required this.modalPoints,
    this.isArabicTitle = false,
  });

  final String id;
  final String title;
  final String scopeLine;
  final String ownershipBadge;
  final String highlightBadge;
  final CaseBadgeTone ownershipTone;
  final CaseBadgeTone highlightTone;
  final String challengeLabel;
  final String challengeText;
  final String impactLabel;
  final String impactText;
  final List<String> stack;
  final List<CaseStoreLink> storeLinks;
  final String modalButtonLabel;
  final String modalTag;
  final String modalTitle;
  final List<CaseModalPoint> modalPoints;
  final bool isArabicTitle;
}

abstract final class ProjectsData {
  static const List<CaseStudy> caseStudies = [
    CaseStudy(
      id: 'easacc_pos',
      title: 'Easacc POS — Unified Multi-Platform Terminal',
      scopeLine:
          'My Scope: Core POS Architecture, Offline Sync Engine, ESC/POS Print Bridge & SoftPOS NFC SDKs',
      ownershipBadge: 'Company Product • Team • NDA',
      highlightBadge: '157ms • <70MB RAM',
      ownershipTone: CaseBadgeTone.neutral,
      highlightTone: CaseBadgeTone.accent,
      challengeLabel: 'Challenge & Baseline: ',
      challengeText:
          'Main-thread Arabic receipt bitmap generation and sequential SQLite '
          'writes caused 600ms+ UI drops during peak cafe hours across low-RAM '
          'iMin/Sunmi terminals and Windows desktops.',
      impactLabel: 'Measured Impact: ',
      impactText:
          'Moved ESC/POS bitmap encoding to background Dart Isolates and batched '
          'SQLite transactions—cutting order-to-print latency to 157ms while '
          'holding memory under 70MB (verified via Flutter DevTools).',
      stack: [
        'Flutter Desktop/Mobile',
        'Dart Isolates',
        'iMin / Sunmi SDK',
        'Nearpay NFC',
      ],
      storeLinks: [
        CaseStoreLink(
          label: 'Google Play ↗',
          url:
              'https://play.google.com/store/apps/details?id=com.easacc.easacc_pos',
          isPrimary: true,
        ),
        CaseStoreLink(
          label: 'App Store ↗',
          url: 'https://apps.apple.com/us/app/easacc-pos/id6472719244',
        ),
      ],
      modalButtonLabel: 'Telemetry & Specs →',
      modalTag: 'Measurement Context • Android POS & Windows Desktop',
      modalTitle: 'Easacc POS — Telemetry & Hardware Isolation',
      modalPoints: [
        CaseModalPoint(
          heading: '1. How 157ms Was Measured: ',
          body:
              'Profiled using Flutter DevTools (Profile Mode) on entry-level '
              'Android POS hardware (2GB RAM), measuring end-to-end execution '
              'from checkout tap to SQLite commit and ESC/POS byte dispatch.',
        ),
        CaseModalPoint(
          heading: '2. How <70MB RSS Was Achieved: ',
          body:
              'Replaced high-resolution cached receipt widgets with pooled '
              'off-screen bitmap rendering inside a dedicated Dart Isolate and '
              'disposed printer buffers immediately after transmission.',
        ),
        CaseModalPoint(
          heading: '3. 24/7 Offline Queue: ',
          body:
              'Persisted local transactions with idempotency keys so branches '
              'operate uninterrupted during ISP outages and reconcile '
              'automatically on reconnect.',
        ),
      ],
    ),
    CaseStudy(
      id: 'easacc_mgmt',
      title: 'Easacc — Restaurant Operations & Payment Suite',
      scopeLine:
          'My Scope: Payment Gateway Abstraction Layer, Real-Time Order Telemetry & Store Release Pipeline',
      ownershipBadge: 'Company Product • Team • NDA',
      highlightBadge: '4 Regional Gateways',
      ownershipTone: CaseBadgeTone.neutral,
      highlightTone: CaseBadgeTone.success,
      challengeLabel: 'Challenge: ',
      challengeText:
          'Supporting distinct payment compliance and settlement flows across '
          'Egypt and Saudi Arabia without duplicating checkout state machines '
          'or risking orphaned transaction states on flaky cellular networks.',
      impactLabel: 'Engineering & Impact: ',
      impactText:
          'Implemented a unified payment adapter layer integrating Fawry '
          '(Egypt) and Nearpay, Surepay, & Namipay (KSA), paired with SignalR '
          'live order sync and Crashlytics monitoring.',
      stack: [
        'Clean Architecture',
        'BLoC / Cubit',
        'SignalR',
        'Fawry & Surepay',
      ],
      storeLinks: [
        CaseStoreLink(
          label: 'Google Play ↗',
          url:
              'https://play.google.com/store/apps/details?id=com.easacc.pos_mamagment',
          isPrimary: true,
        ),
        CaseStoreLink(
          label: 'App Store ↗',
          url: 'https://apps.apple.com/us/app/easacc/id6472909258',
        ),
      ],
      modalButtonLabel: 'Telemetry & Specs →',
      modalTag: 'My Scope • Payment Abstraction & Live Order Telemetry',
      modalTitle: 'Easacc — Multi-Gateway FinTech & Live Order Control',
      modalPoints: [
        CaseModalPoint(
          heading: '1. Payment Gateway Orchestration: ',
          body:
              'Designed the unified checkout interface supporting Fawry (Egypt) '
              'and Nearpay, Surepay, & Namipay (KSA) with deterministic failure '
              'recovery.',
        ),
        CaseModalPoint(
          heading: '2. Real-Time Branch Sync: ',
          body:
              'Built SignalR/WebSocket listeners for live order status '
              'transitions across kitchen displays and branch manager '
              'dashboards.',
        ),
        CaseModalPoint(
          heading: '3. Release Reliability: ',
          body:
              'Managed Play Store & App Store releases with Firebase '
              'Crashlytics and Sentry diagnostics.',
        ),
      ],
    ),
    CaseStudy(
      id: 'marketplace',
      title: 'CLINCO & EasyCare — Real-Time Service Dispatch Suites',
      scopeLine:
          'My Scope: Implemented Live Geo-Tracking Modules, FCM State Sync & Production Release Maintenance',
      ownershipBadge: 'Organization Scope • Team • NDA',
      highlightBadge: 'Module & Release Scope',
      ownershipTone: CaseBadgeTone.neutral,
      highlightTone: CaseBadgeTone.accent,
      challengeLabel: 'Challenge: ',
      challengeText:
          'Within multi-engineer product teams across KSA and Oman, customer '
          'booking apps (CLINCO, EasyCare) and provider apps (CLINCO Hero, '
          'EasyCare Provider) needed reliable background status transitions '
          'and map routing.',
      impactLabel: 'Engineering & Impact: ',
      impactText:
          'Engineered real-time location tracking modules (Google Maps API), '
          'resolved background FCM notification race conditions, and managed '
          'Play/App Store rollout stability.',
      stack: [
        'Google Maps API',
        'FCM & Sockets',
        'Store Rollouts',
      ],
      storeLinks: [
        CaseStoreLink(
          label: 'CLINCO Play ↗',
          url:
              'https://play.google.com/store/apps/details?id=com.easacc.wash_go',
          isPrimary: true,
        ),
        CaseStoreLink(
          label: 'EasyCare iOS ↗',
          url:
              'https://apps.apple.com/sa/app/%D8%A7%D9%8A%D8%B2%D9%8A-%D9%83%D9%8A%D8%B1-easycare/id1508243738',
        ),
      ],
      modalButtonLabel: 'Scope Details →',
      modalTag: 'Team & Maintenance Scope • CLINCO & EasyCare',
      modalTitle: 'Scoped Contributions in Dual-Sided Service Apps',
      modalPoints: [
        CaseModalPoint(
          heading: '1. Transparent Role Boundary: ',
          body:
              'Worked within cross-functional mobile teams to implement '
              'specific real-time modules and maintain production stability '
              'across customer (CLINCO, EasyCare) and provider (CLINCO Hero, '
              'EasyCare Provider) apps.',
        ),
        CaseModalPoint(
          heading: '2. Delivered Modules: ',
          body:
              'Built Google Maps live provider tracking, resolved background '
              'FCM state synchronization edge cases, and handled App Store / '
              'Play Store release updates.',
        ),
      ],
    ),
    CaseStudy(
      id: 'edtech',
      title: 'اشرحهالي (Eshrahly) & Vedu — Interactive Learning Platforms',
      scopeLine:
          'My Scope: End-to-End Mobile Architecture, Native Zoom SDK Bridge & Paymob Checkout Flow',
      ownershipBadge: 'Freelance / Client IP • Public Proof',
      highlightBadge: 'End-to-End Delivery',
      ownershipTone: CaseBadgeTone.accent,
      highlightTone: CaseBadgeTone.success,
      isArabicTitle: true,
      challengeLabel: 'Challenge: ',
      challengeText:
          'Connecting students and teachers for instant curriculum sessions '
          'demanded low-latency in-app video conferencing, secure session '
          'booking, and frictionless local payments.',
      impactLabel: 'Engineering & Impact: ',
      impactText:
          'Built native platform bridges for Zoom SDK live classrooms alongside '
          'Paymob webhook-verified checkout flows and Firebase Authentication.',
      stack: [
        'Zoom Native SDK',
        'Paymob Gateway',
        'Firebase Auth',
      ],
      storeLinks: [
        CaseStoreLink(
          label: 'اشرحهالي ↗',
          url:
              'https://play.google.com/store/apps/details?id=seer.explain.com',
          isPrimary: true,
        ),
        CaseStoreLink(
          label: 'Vedu ↗',
          url:
              'https://play.google.com/store/apps/details?id=com.vedu.platforms',
        ),
      ],
      modalButtonLabel: 'Scope Details →',
      modalTag: 'Client work • اشرحهالي & Vedu',
      modalTitle: 'Live Classroom Streaming & Instant Checkout',
      modalPoints: [
        CaseModalPoint(
          heading: '1. Native Zoom SDK Bridge: ',
          body:
              'Engineered platform channels to embed real-time video classrooms '
              'directly inside Flutter for seamless student-teacher sessions.',
        ),
        CaseModalPoint(
          heading: '2. Monetization Pipeline: ',
          body:
              'Integrated Paymob payment gateway with automated session unlock '
              'and Firebase Authentication.',
        ),
      ],
    ),
  ];
}
