import 'package:material_ui/material_ui.dart';

/// Groups the Help entries so the tab reads as a short guide instead of a
/// flat list of unrelated tiles.
enum HelpGroup { gettingStarted, games, tableOptions, progress, internet }

/// One numbered Help entry. The section titles deliberately reuse the app tab
/// labels so `scripts/audit-docs.ps1` can confirm every tab is covered.
class HelpSection {
  const HelpSection({
    required this.group,
    required this.icon,
    required this.title,
    required this.description,
  });

  final HelpGroup group;
  final IconData icon;
  final String title;
  final String description;
}

const _helpSections = <HelpSection>[
  HelpSection(
    group: HelpGroup.gettingStarted,
    icon: Icons.style_outlined,
    title: 'Card Backs',
    description:
        'Choose one of 10 card-back designs. Your selection is used by the '
        'poker games and remembered when you reopen the app.',
  ),
  HelpSection(
    group: HelpGroup.games,
    icon: Icons.casino_outlined,
    title: 'Five Card',
    description:
        'Select Deal to give every player five cards and post the ante. '
        'After the betting round settles, tap your five cards to reveal your '
        'hand; computer hands reveal automatically and the pot is awarded once '
        'every active hand is face up. Select New Deal for a finished hand, or '
        'Shuffle to start with a fresh deck order. This game restores the '
        'current hand and bankrolls when you return.',
  ),
  HelpSection(
    group: HelpGroup.games,
    icon: Icons.swap_horiz,
    title: 'Draw',
    description:
        'Select Deal to get five cards and post the ante. After the betting '
        'round settles, the Draw N and Stand Pat buttons appear; both stay '
        'on the felt with a gray fill while they are unavailable. Tap the '
        'cards you want to replace and select Draw N (labeled with the number '
        'of tapped cards); the status line shows Select up to N cards. You can '
        'replace up to the limit set in Settings, or choose Stand Pat to keep '
        'all five cards. Computer players choose their own discards before '
        'showdown.',
  ),
  HelpSection(
    group: HelpGroup.games,
    icon: Icons.style_outlined,
    title: 'Stud',
    description:
        'Select Deal First Card to start and post the ante. Use the Deal Card '
        'N button to bring in each new card, with one betting round after '
        'every card. The first and fifth cards are down; cards two through '
        'four are visible. Tap your first or fifth card to view it. The pot '
        'is awarded after the fifth betting round or when only one player '
        'remains. Shuffle resets the deck before the first card.',
  ),
  HelpSection(
    group: HelpGroup.games,
    icon: Icons.filter_7_outlined,
    title: 'Stud7',
    description:
        'Seven-card stud uses the same controls as Stud, with betting after '
        'every card. The first and seventh cards are down and the five middle '
        'cards are visible. At showdown, each active player is ranked by the '
        'best five-card hand available from all seven cards.',
  ),
  HelpSection(
    group: HelpGroup.games,
    icon: Icons.table_restaurant_outlined,
    title: "Hold'em",
    description:
        "Play Texas Hold'em with two private hole cards per player and five "
        'shared community cards. Select Deal Hole Cards for the pre-flop '
        'round, then Deal Flop, Deal Turn, and Deal River, with a betting '
        'round after each new card. The best five-card hand from each '
        'player\'s seven available cards wins. This table uses the configured '
        'ante rather than blinds.',
  ),
  HelpSection(
    group: HelpGroup.games,
    icon: Icons.emoji_events_outlined,
    title: 'Hand Rankings',
    description:
        'From strongest to weakest: Straight Flush, Four of a Kind, Full '
        'House, Flush, Straight, Three of a Kind, Two Pair, One Pair, and '
        'High Card. Hands in the same category use their card ranks as '
        'tie-breakers; equal hands split the pot.',
  ),
  HelpSection(
    group: HelpGroup.tableOptions,
    icon: Icons.settings_outlined,
    title: 'Settings and Betting',
    description:
        'Use the Settings button in the app bar to choose 2-5 players, the '
        'starting bank, the ante, the maximum Draw replacements (1-5), and '
        'Teach Mode. Defaults are five players, a 1,000-chip bank, a 2-chip '
        'ante, up to five Draw replacements, and Teach Mode turned off. Reset '
        'funds to defaults restores the bank and ante and clears the saved '
        'Five Card hand. Player 1 is you. Bet opens the wagering, Raise '
        'increases it, Call matches it, and Fold leaves the hand. Check passes '
        'without wagering when no call is required. Unavailable actions stay '
        'visible with a gray fill; available ones show an up arrow, and '
        'computer play continues if you fold. Bet and raise dialogs open '
        'prefilled with the last amount you entered. If you cannot cover a '
        'call, a dialog offers to add the starting bank or exactly enough to '
        'call.',
  ),
  HelpSection(
    group: HelpGroup.tableOptions,
    icon: Icons.school_outlined,
    title: 'Teach Mode',
    description:
        'Turn on Teach Mode in Settings to show Player 1 a recommended bet '
        'line during betting turns on every table. The estimate uses hand '
        'strength, opponents, the pot, call cost, and your available bank. It '
        'is guidance, not a guarantee of winning.',
  ),
  HelpSection(
    group: HelpGroup.progress,
    icon: Icons.paid_outlined,
    title: 'Virtual Chips and Progress',
    description:
        'All banks, antes, bets, and pots use virtual chips only; there is '
        'no real-money wagering or prizes. A wager cannot exceed the '
        'available bank. Balances and wagers are visualized with stacked chip '
        'images across 13 denominations from \$1 to \$100k. The last amount '
        'you entered in a bet or raise window is saved and used to prefill '
        'the next window, even after restarting the app. The last open tab '
        'is restored on startup. Five Card progress and the selected card '
        'back are remembered between sessions; the other games start fresh.',
  ),
  HelpSection(
    group: HelpGroup.progress,
    icon: Icons.psychology_outlined,
    title: 'Opponent Quips and Streaks',
    description:
        'Computer opponents celebrate when winning two consecutive hands '
        'outright with a playful random quip on the table felt. Ties and '
        'Player 1 victories break their streak.',
  ),
  HelpSection(
    group: HelpGroup.internet,
    icon: Icons.info_outline,
    title: 'Information',
    description:
        'Contact, Inquiries, and Upload Data require an internet connection. '
        'Contact only sends when you submit the form: it includes the name, '
        'return email, and message you enter, plus app version, package, '
        'platform, orientation, and screen layout so the developer can '
        'respond. Inquiries downloads the hosted submissions list and shows '
        'entries for this app package. Upload Data sends a CSV copy of this '
        'device\'s saved card back, last open tab, last wager amount, and '
        'Five Card snapshot, plus the app name, package name, developer, and '
        'version, to stefanronnkvist.com/appdata.csv only after you confirm. '
        'On startup, the app posts only the app name, package name, '
        'developer name, and build date to the developer website; it does '
        'not send personal data.',
  ),
  HelpSection(
    group: HelpGroup.internet,
    icon: Icons.privacy_tip_outlined,
    title: 'Privacy Policy',
    description:
        'Use the Privacy Policy icon in the app bar to view the policy '
        'inside the app without changing the current tab. It shows the app '
        'name, developer, package name, version, and date updated. No '
        'network request is made.',
  ),
  HelpSection(
    group: HelpGroup.internet,
    icon: Icons.help_outline,
    title: 'Help',
    description:
        'Review the purpose and controls of every tab in the app. Game '
        'tables use virtual chips only and do not offer real-money wagering '
        'or prizes.',
  ),
];

/// Quick-reference cards shown above the section list.
const _quickTips = <({IconData icon, String title, String text})>[
  (
    icon: Icons.touch_app_outlined,
    title: 'Your turn',
    text:
        'When it is your turn, the available betting actions are highlighted '
        'with an up arrow.',
  ),
  (
    icon: Icons.view_sidebar_outlined,
    title: 'Tabs',
    text:
        'Swipe the tab bar sideways when a tab is off screen, or tap any tab '
        'label to switch.',
  ),
  (
    icon: Icons.zoom_in,
    title: 'Zoom',
    text:
        'The zoom in, reset zoom, and zoom out controls in the top-right '
        'corner of each table resize cards from 75% to 200%.',
  ),
  (
    icon: Icons.wifi_off_outlined,
    title: 'Offline play',
    text:
        'Poker games, Card Backs, and Help work without a connection; only '
        'the Information actions need the internet.',
  ),
];

/// Text for the numbered procedure under each group heading.
const _groupGuidance = <HelpGroup, String>{
  HelpGroup.gettingStarted: 'Pick a card back, then choose a game tab.',
  HelpGroup.games: 'Each table follows its own dealing and betting rules.',
  HelpGroup.tableOptions: 'Most tables use the same settings and controls.',
  HelpGroup.progress: 'How chips, saved state, and opponent streaks behave.',
  HelpGroup.internet: 'Optional features that use the developer website.',
};

/// In-app guide for every tab. Consecutive sections are numbered within their
/// group so the list reads as a step-by-step walkthrough.
class HelpPage extends StatelessWidget {
  const HelpPage({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final groups = HelpGroup.values;

    return ColoredBox(
      color: colors.surface,
      // A single child keeps the short list scrollable while building every
      // section eagerly, so the whole guide is available at once.
      child: SingleChildScrollView(
        key: const ValueKey('help-list'),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(8, 0, 8, 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Poker Player Help', style: textTheme.headlineSmall),
                  const SizedBox(height: 6),
                  Text(
                    'Choose a game tab and select Deal to start. Player 1 is '
                    'you; the remaining seats are computer players. Open '
                    'Settings from the app bar to configure the table or reset '
                    'funds, or open the Privacy Policy from the same bar. The '
                    'last open tab is remembered and restored when the app '
                    'reopens.',
                    style: textTheme.bodyMedium,
                  ),
                  const SizedBox(height: 14),
                  _QuickTips(colors: colors, textTheme: textTheme),
                ],
              ),
            ),
            for (final group in groups) ...[
              _GroupHeader(
                title: _groupTitle(group),
                guidance: _groupGuidance[group]!,
                colors: colors,
                textTheme: textTheme,
              ),
              for (final entry in _numberedSections(group))
                _SectionTile(
                  number: entry.$1,
                  section: entry.$2,
                  colors: colors,
                  textTheme: textTheme,
                ),
            ],
          ],
        ),
      ),
    );
  }

  /// Pairs each section in [group] with its position (1-based) inside the
  /// group, resetting when the next group starts.
  Iterable<(int, HelpSection)> _numberedSections(HelpGroup group) sync* {
    var number = 0;
    for (final section in _helpSections.where((s) => s.group == group)) {
      number += 1;
      yield (number, section);
    }
  }

  static String _groupTitle(HelpGroup group) => switch (group) {
    HelpGroup.gettingStarted => 'Getting Started',
    HelpGroup.games => 'Games',
    HelpGroup.tableOptions => 'Table Options',
    HelpGroup.progress => 'Chips and Progress',
    HelpGroup.internet => 'Information and Privacy',
  };
}

class _QuickTips extends StatelessWidget {
  const _QuickTips({required this.colors, required this.textTheme});

  final ColorScheme colors;
  final TextTheme textTheme;

  @override
  Widget build(BuildContext context) {
    return Column(
      key: const ValueKey('help-quick-tips'),
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text('Quick tips', style: textTheme.titleSmall),
        const SizedBox(height: 8),
        Wrap(
          spacing: 10,
          runSpacing: 10,
          children: [
            for (final tip in _quickTips)
              ConstrainedBox(
                constraints: const BoxConstraints(minWidth: 220, maxWidth: 300),
                child: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: colors.surfaceContainerHighest.withValues(
                      alpha: 0.5,
                    ),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: colors.outlineVariant),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(tip.icon, size: 20, color: colors.primary),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(tip.title, style: textTheme.labelLarge),
                            const SizedBox(height: 2),
                            Text(tip.text, style: textTheme.bodySmall),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ],
    );
  }
}

class _GroupHeader extends StatelessWidget {
  const _GroupHeader({
    required this.title,
    required this.guidance,
    required this.colors,
    required this.textTheme,
  });

  final String title;
  final String guidance;
  final ColorScheme colors;
  final TextTheme textTheme;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(8, 18, 8, 6),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: textTheme.titleLarge?.copyWith(color: colors.primary),
          ),
          const SizedBox(height: 2),
          Text(guidance, style: textTheme.bodySmall),
        ],
      ),
    );
  }
}

class _SectionTile extends StatelessWidget {
  const _SectionTile({
    required this.number,
    required this.section,
    required this.colors,
    required this.textTheme,
  });

  final int number;
  final HelpSection section;
  final ColorScheme colors;
  final TextTheme textTheme;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      leading: SizedBox(
        width: 64,
        child: Row(
          mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            CircleAvatar(
              radius: 12,
              backgroundColor: colors.primaryContainer,
              child: Text(
                '$number',
                textAlign: TextAlign.center,
                style: textTheme.labelSmall?.copyWith(
                  color: colors.onPrimaryContainer,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            const SizedBox(width: 6),
            Icon(section.icon, color: colors.primary),
          ],
        ),
      ),
      title: Text(section.title, style: textTheme.titleMedium),
      subtitle: Padding(
        padding: const EdgeInsets.only(top: 4),
        child: Text(section.description),
      ),
    );
  }
}
