/// Primary profile metadata, contact links, and headline metrics.
abstract final class ProfileData {
  static const String fullName = 'Ahmed Khaled Gamal';
  static const String displayName = 'Ahmed Khaled';
  static const String initials = 'AK';
  static const String role = 'Senior Flutter Developer';
  static const String location = 'Cairo, Egypt';
  static const String availability =
      'Available immediately for senior or lead roles: remote, hybrid in Cairo, or relocation to the GCC.';
  static const String profileImageAsset = 'assets/images/profile.jpg';
  static const String profileImageSemanticLabel =
      'Portrait photo of Ahmed Khaled Gamal, Senior Flutter Developer';

  static const String headline =
      'Senior Flutter Developer for POS, payments and native integrations';
  static const String summary =
      'Over five years building production apps for Android, iOS and Windows: '
      'offline-first checkout, thermal printing and regional payment gateways '
      'for businesses in Egypt and the GCC.';

  static const String ndaNote =
      'Company and client code is private. I can walk through the architecture '
      'in an interview.';
  static const String publicCodeSampleUrl =
      'https://github.com/ahmedkhaled1234991/E-Commerce';

  // Exact links required by the portfolio implementation plan.
  static const String linkedInUrl =
      'https://www.linkedin.com/in/ahmed-khaled-64712b184/';
  static const String whatsAppUrl =
      'https://wa.me/201020735224?text=Hi%20Ahmed%2C%20I%20saw%20your%20portfolio.';
  static const String emailAddress = 'ahmedkhaled1234991@gmail.com';
  static const String emailUrl =
      'mailto:ahmedkhaled1234991@gmail.com?subject=Senior%20Flutter%20Developer%20Opportunity';
  static const String phoneDisplay = '+20 102 073 5224';
  static const String gitHubUrl = 'https://github.com/ahmedkhaled1234991';
  static const String cvFileName = 'Ahmed_Khaled_CV.pdf';

  static const List<HeroMetric> metrics = [
    HeroMetric(value: '5+ years', label: 'Production Flutter development'),
    HeroMetric(
      value: '9 apps',
      label: '13 listings on Google Play and the App Store',
    ),
    HeroMetric(
      value: '157ms',
      label: 'Order-to-print latency, profiled on a 2GB Android POS',
    ),
    HeroMetric(
      value: '<70MB',
      label: 'Memory footprint during active POS sessions',
    ),
  ];

  static const List<String> navTabs = [
    'Case studies',
    'Experience',
    'Skills',
    'Architecture',
    'Apps',
    'Contact',
  ];
}

class HeroMetric {
  const HeroMetric({
    required this.value,
    required this.label,
  });

  final String value;
  final String label;
}
