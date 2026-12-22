/// Experience and education cards matching ahmed_khaled_portfolio.html.
class TimelineEntry {
  const TimelineEntry({
    required this.period,
    required this.title,
    required this.subtitle,
    required this.description,
    this.isCurrent = false,
  });

  final String period;
  final String title;
  final String subtitle;
  final String description;
  final bool isCurrent;
}

abstract final class ExperienceData {
  static const List<TimelineEntry> entries = [
    TimelineEntry(
      period: '01/2024 – 10/2026',
      title: 'Senior Flutter Developer',
      subtitle: 'Easacc Company • Middle East SaaS',
      description:
          'Engineered cross-platform restaurant management & POS ecosystems '
          'across Android, iOS, and Windows with offline sync, thermal '
          'printing, and regional NFC/payment integrations.',
      isCurrent: true,
    ),
    TimelineEntry(
      period: '10/2021 – 12/2023',
      title: 'Flutter Developer',
      subtitle: 'Business Concept Company • Kuwait Group',
      description:
          'Delivered integrated IT solutions, fintech payment gateways, and '
          'high-scale mobile applications for a premier Kuwait-based '
          'technology and telecom group.',
    ),
    TimelineEntry(
      period: '2015 – 2019',
      title: 'B.Sc. in Computer Science',
      subtitle: 'Faculty of Computers & Information, Fayoum University',
      description:
          'Strong academic foundation in algorithms, data structures, '
          'operating systems, software architecture, and native C++/Java '
          'programming.',
    ),
  ];
}
