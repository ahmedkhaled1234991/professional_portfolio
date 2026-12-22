/// Complete published store directory matching ahmed_khaled_portfolio.html.
class PublishedApp {
  const PublishedApp({
    required this.name,
    required this.roleTag,
    required this.description,
    required this.links,
    this.isArabic = false,
  });

  final String name;
  final String roleTag;
  final String description;
  final List<AppStoreLink> links;
  final bool isArabic;
}

class AppStoreLink {
  const AppStoreLink({
    required this.label,
    required this.url,
  });

  final String label;
  final String url;
}

abstract final class AppsData {
  static const String playCountLabel = '7 Google Play';
  static const String appStoreCountLabel = '6 App Store';

  static const List<PublishedApp> apps = [
    PublishedApp(
      name: 'Easacc POS',
      roleTag: 'Lead Architecture & Hardware',
      description:
          'Built offline SQLite sync, 157ms ESC/POS print engine & '
          'Nearpay/Namipay NFC integration.',
      links: [
        AppStoreLink(
          label: 'Play Store ↗',
          url:
              'https://play.google.com/store/apps/details?id=com.easacc.easacc_pos',
        ),
        AppStoreLink(
          label: 'App Store ↗',
          url: 'https://apps.apple.com/us/app/easacc-pos/id6472719244',
        ),
      ],
    ),
    PublishedApp(
      name: 'Easacc',
      roleTag: 'Payments & Live Sync',
      description:
          'Implemented Fawry, Nearpay, Surepay & Namipay flows + SignalR '
          'real-time order dashboard.',
      links: [
        AppStoreLink(
          label: 'Play Store ↗',
          url:
              'https://play.google.com/store/apps/details?id=com.easacc.pos_mamagment',
        ),
        AppStoreLink(
          label: 'App Store ↗',
          url: 'https://apps.apple.com/us/app/easacc/id6472909258',
        ),
      ],
    ),
    PublishedApp(
      name: 'CLINCO',
      roleTag: 'Feature Modules & Release',
      description:
          'Delivered booking status sync, Google Maps tracking & Play/App '
          'Store production builds.',
      links: [
        AppStoreLink(
          label: 'Play Store ↗',
          url:
              'https://play.google.com/store/apps/details?id=com.easacc.wash_go',
        ),
        AppStoreLink(
          label: 'App Store ↗',
          url: 'https://apps.apple.com/om/app/clinco/id6767379846',
        ),
      ],
    ),
    PublishedApp(
      name: 'CLINCO Hero',
      roleTag: 'Dispatch & FCM Sync',
      description:
          'Implemented provider dispatch notifications, live route updates & '
          'stability fixes.',
      links: [
        AppStoreLink(
          label: 'Play Store ↗',
          url:
              'https://play.google.com/store/apps/details?id=com.easacc.wash_go_team',
        ),
        AppStoreLink(
          label: 'App Store ↗',
          url: 'https://apps.apple.com/us/app/clinco-hero/id6768424669',
        ),
      ],
    ),
    PublishedApp(
      name: 'Bellezza',
      roleTag: 'UI & Booking Flow',
      description:
          'Contributed responsive booking flows, state refactoring & Google '
          'Play release maintenance.',
      links: [
        AppStoreLink(
          label: 'Play Store ↗',
          url:
              'https://play.google.com/store/apps/details?id=com.easacc.bellezza',
        ),
      ],
    ),
    PublishedApp(
      name: 'EasyCare & Provider',
      roleTag: 'Team Maintenance & iOS Releases',
      description:
          'Maintained KSA customer/provider iOS apps, resolved production '
          'issues & shipped App Store updates.',
      links: [
        AppStoreLink(
          label: 'Customer iOS ↗',
          url:
              'https://apps.apple.com/sa/app/%D8%A7%D9%8A%D8%B2%D9%8A-%D9%83%D9%8A%D8%B1-easycare/id1508243738',
        ),
        AppStoreLink(
          label: 'Provider iOS ↗',
          url:
              'https://apps.apple.com/sa/app/easy-care-provider/id6739202875',
        ),
      ],
    ),
    PublishedApp(
      name: 'اشرحهالي (Eshrahly)',
      roleTag: 'Solo End-to-End Build',
      description:
          'Sole architect & developer: integrated Zoom Native SDK classrooms '
          '& Paymob checkout.',
      isArabic: true,
      links: [
        AppStoreLink(
          label: 'Play Store ↗',
          url:
              'https://play.google.com/store/apps/details?id=seer.explain.com',
        ),
      ],
    ),
    PublishedApp(
      name: 'Vedu',
      roleTag: 'Mobile Engineering',
      description:
          'Engineered core learning modules, API integration & Android '
          'production deployment.',
      links: [
        AppStoreLink(
          label: 'Play Store ↗',
          url:
              'https://play.google.com/store/apps/details?id=com.vedu.platforms',
        ),
      ],
    ),
  ];
}
