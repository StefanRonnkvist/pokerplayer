import 'package:material_ui/material_ui.dart';

/// The privacy policy and warranty disclaimer published at
/// privacy.stefanronnkvist.com, laid out as title, effective date, then a
/// heading and paragraph for each section. The text is bundled with the app so
/// it stays readable without a network connection.
class PrivacyPage extends StatelessWidget {
  const PrivacyPage({super.key});

  /// Effective date as stamped on the published policy (dd/MM/yyyy).
  static const effectiveDate = '12/02/2026';

  static const _sections = [
    (
      title: 'Information Collection',
      body:
          'This website may collect information that you provide directly, '
          'such as your name, email address, and the contents of messages you '
          'send through a contact form.',
    ),
    (
      title: 'Data Storage',
      body:
          'Game preferences and Five Card progress are stored locally on your '
          'device. Contact messages and app identity details are sent to the '
          'developer over the network when you submit a message or when the '
          'app starts. The app identity report contains the developer, app '
          'name, package name, build date, and version; it does not include '
          'your contact details or game state.',
    ),
    (
      title: 'How Information Is Used',
      body:
          'Information you provide is used to respond to inquiries, maintain '
          'the website, and improve its content and functionality.',
    ),
    (
      title: 'Information Sharing',
      body:
          'Personal information is not sold or rented. It may be disclosed '
          'when required by law or when necessary to protect the website and '
          'its users.',
    ),
    (
      title: 'Third-Party Services',
      body:
          'No third-party services are used. Because no third-party services '
          'are involved, no data is collected by or shared with third parties.',
    ),
    (
      title: 'Projects',
      body:
          'This policy applies to each of the following projects. Package '
          'names are derived from the first web address of each project.',
    ),
    (
      title: 'Warranty Disclaimer',
      body:
          'The website and its content are provided as is, without warranties '
          'of any kind. Availability, accuracy, and fitness for a particular '
          'purpose are not guaranteed.',
    ),
    (
      title: 'Policy Changes',
      body:
          'This policy may be updated periodically. Any changes will be shown '
          'on this page with a revised effective date.',
    ),
  ];

  /// Projects covered by the policy, in the order the policy lists them.
  static const _projects = [
    (name: 'Grammar Study', package: 'com.stefanronnkvist.grammarstudy'),
    (name: 'Math Simple', package: 'com.stefanronnkvist.mathsimple'),
    (name: 'Number Pick', package: 'com.stefanronnkvist.numberpick'),
    (name: 'Airline Investor', package: 'com.stefanronnkvist.airlineinvestor'),
    (name: 'Poker Player', package: 'com.stefanronnkvist.playpoker'),
    (name: 'Square Number', package: 'com.stefanronnkvist.squarenumber'),
    (name: 'Shuffle Master', package: 'com.stefanronnkvist.shufflemaster'),
    (
      name: 'Maintenance Manager',
      package: 'com.stefanronnkvist.maintenancemanager',
    ),
    (name: 'Image Resize', package: 'com.stefanronnkvist.imageresize'),
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final headingStyle = theme.textTheme.titleMedium?.copyWith(
      fontWeight: FontWeight.w700,
    );

    return ColoredBox(
      color: colors.surface,
      child: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Privacy Policy and Warranty for StefanRonnkvist.com',
                  style: theme.textTheme.headlineSmall,
                ),
                const SizedBox(height: 6),
                Text(
                  'Effective Date: $effectiveDate',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: colors.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          for (final section in _sections) ...[
            const SizedBox(height: 24),
            _PolicySection(
              title: section.title,
              body: section.body,
              headingStyle: headingStyle,
              bodyStyle: theme.textTheme.bodyMedium,
            ),
            if (section.title == 'Projects') _ProjectsList(projects: _projects),
          ],
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}

/// A policy heading followed by its paragraph.
class _PolicySection extends StatelessWidget {
  const _PolicySection({
    required this.title,
    required this.body,
    required this.headingStyle,
    required this.bodyStyle,
  });

  final String title;
  final String body;
  final TextStyle? headingStyle;
  final TextStyle? bodyStyle;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: headingStyle),
          const SizedBox(height: 8),
          Text(body, style: bodyStyle),
        ],
      ),
    );
  }
}

/// The apps the policy covers, each shown with its package name.
class _ProjectsList extends StatelessWidget {
  const _ProjectsList({required this.projects});

  final List<({String name, String package})> projects;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Padding(
      padding: const EdgeInsets.fromLTRB(8, 12, 8, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (final project in projects)
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    project.name,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Text(
                    'Package: ${project.package}',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: colors.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
