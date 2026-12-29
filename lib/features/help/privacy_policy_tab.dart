import 'package:material_ui/material_ui.dart';

import '../../app/app_metadata.dart';

/// Privacy Policy sections shown inside the app (title, body). No network
/// request is made; the text is bundled with the app.
const List<(String, String)> privacyPolicySections = [
  (
    'Information Collection',
    'This app does not ask for an account or sign-in, and it uses no '
        'analytics, advertising, or third-party tracking.',
  ),
  (
    'Data Storage',
    'Your selected card back, last open tab, last wager amount, and Five Card '
        'progress are stored locally on your device. Draw, Stud, Stud7, and '
        "Hold'em start fresh when their page is recreated.",
  ),
  (
    'Third-Party Services',
    'On startup, the app posts only its app name, package name, developer '
        'name, and build date to the developer website. Contact sends the '
        'name, email, and message you submit, along with app and '
        'device-layout details, so the developer can reply. Inquiries '
        'downloads hosted submissions and shows entries matching this app '
        'package. Upload Data, available in Information, sends a CSV copy of '
        'saved local values (card back, last open tab, last wager amount, and '
        'Five Card snapshot) plus app identity to stefanronnkvist.com/appdata.csv, '
        'only after you confirm. No other third-party services are used.',
  ),
  (
    'Warranty Disclaimer',
    'The app and its content are provided as is, without warranties of any '
        'kind. All chips are virtual; there is no real-money wagering or '
        'prizes, and availability, accuracy, and fitness for a particular '
        'purpose are not guaranteed.',
  ),
  (
    'Policy Changes',
    'This policy may be updated periodically. Any changes will be shown on '
        'this page with a revised effective date.',
  ),
];

/// Opens the Privacy Policy inside the app as a dialog over the current tab.
Future<void> showPrivacyPolicy(BuildContext context) {
  return showDialog<void>(
    context: context,
    barrierDismissible: false,
    builder: (dialogContext) {
      final size = MediaQuery.sizeOf(dialogContext);
      return Dialog(
        clipBehavior: Clip.antiAlias,
        insetPadding: const EdgeInsets.all(12),
        child: ConstrainedBox(
          constraints: BoxConstraints(
            maxWidth: 720,
            maxHeight: size.height - 24,
            minWidth: 320,
            minHeight: 360,
          ),
          child: PrivacyPolicyPage(
            onClose: () => Navigator.of(dialogContext).pop(),
          ),
        ),
      );
    },
  );
}

/// Tile with the app's programmatic identity: who maintains it, its package
/// name, the published version and the date the build was produced.
class _PrivacyPolicyInfoTile extends StatelessWidget {
  const _PrivacyPolicyInfoTile({required this.colors, required this.theme});
  final ColorScheme colors;
  final ThemeData theme;
  @override
  Widget build(BuildContext context) {
    final rows = <(String, String)>[
      ('Programmer', appDeveloper),
      ('Package name', appPackageName),
      ('Version', appVersion),
      ('Date updated', resolveBuildDate()),
    ];
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: colors.surfaceContainerHighest.withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: colors.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.info_outline, size: 18, color: colors.primary),
              const SizedBox(width: 6),
              Text('App information', style: theme.textTheme.titleSmall),
            ],
          ),
          const SizedBox(height: 8),
          for (final (label, value) in rows)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 2),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    width: 110,
                    child: Text(label, style: theme.textTheme.labelMedium),
                  ),
                  Expanded(
                    child: SelectableText(
                      value,
                      style: theme.textTheme.bodySmall,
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

/// In-app Privacy Policy view with a header and scrollable text.
class PrivacyPolicyPage extends StatelessWidget {
  const PrivacyPolicyPage({super.key, required this.onClose});
  final VoidCallback onClose;
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    return Card(
      clipBehavior: Clip.antiAlias,
      margin: EdgeInsets.zero,
      child: Column(
        children: [
          Container(
            color: colors.surfaceContainerHighest,
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            child: Row(
              children: [
                Icon(Icons.privacy_tip_outlined, color: colors.primary),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'Privacy Policy',
                    style: theme.textTheme.titleMedium,
                  ),
                ),
                IconButton(
                  tooltip: 'Close and return to the app',
                  onPressed: onClose,
                  icon: const Icon(Icons.close),
                ),
              ],
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _PrivacyPolicyInfoTile(colors: colors, theme: theme),
                  const SizedBox(height: 18),
                  for (final (heading, body) in privacyPolicySections) ...[
                    Text(heading, style: theme.textTheme.titleMedium),
                    const SizedBox(height: 6),
                    Text(body, style: theme.textTheme.bodyMedium),
                    const SizedBox(height: 18),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
