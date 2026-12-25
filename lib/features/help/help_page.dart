import 'package:material_ui/material_ui.dart';

class HelpPage extends StatelessWidget {
  const HelpPage({super.key});

  static const _sections = [
    (
      icon: Icons.style_outlined,
      title: 'Card Backs',
      description:
          'Choose one of 10 card-back designs. Your selection is used by the '
          'poker games and remembered when you reopen the app.',
    ),
    (
      icon: Icons.casino_outlined,
      title: 'Five Card',
      description:
          'Select Deal to give every player five cards and post the ante. '
          'After the betting round settles, tap your cards to reveal your '
          'hand; computer hands reveal automatically. Select New Deal for '
          'another hand, or Shuffle to start with a fresh deck order. This '
          'game restores the current hand and bankrolls when you return.',
    ),
    (
      icon: Icons.swap_horiz,
      title: 'Draw',
      description:
          'Complete the betting round, then tap the cards you want to replace '
          'and select Draw N (labeled with the number of tapped cards). You '
          'can select up to the replacement limit in Settings, or choose '
          'Stand Pat to keep all five cards. Disabled buttons stay visible on '
          'the felt with a gray fill until betting settles. Computer players '
          'choose their own discards before showdown.',
    ),
    (
      icon: Icons.style_outlined,
      title: 'Stud',
      description:
          'Play five-card stud with betting after every card. The first and '
          'fifth cards are down; cards two through four are visible. Tap your '
          'first or fifth card to view it. The pot is awarded after the fifth '
          'betting round or when only one player remains.',
    ),
    (
      icon: Icons.filter_7_outlined,
      title: 'Stud7',
      description:
          'Play seven-card stud with betting after every card. The first and '
          'seventh cards are down and the five middle cards are visible. At '
          'showdown, each active player is ranked by the best five-card hand '
          'available from all seven cards.',
    ),
    (
      icon: Icons.table_restaurant_outlined,
      title: "Hold'em",
      description:
          "Play Texas Hold'em with two private hole cards per player and five "
          'shared community cards. Betting occurs pre-flop, after the '
          'three-card flop, after the turn, and after the river. The best '
          "five-card hand from each player's seven available cards wins. "
          'This table uses the configured ante rather than blinds.',
    ),
    (
      icon: Icons.emoji_events_outlined,
      title: 'Hand Rankings',
      description:
          'From strongest to weakest: Straight Flush, Four of a Kind, Full '
          'House, Flush, Straight, Three of a Kind, Two Pair, One Pair, and '
          'High Card. Hands in the same category use their card ranks as '
          'tie-breakers; equal hands split the pot.',
    ),
    (
      icon: Icons.settings_outlined,
      title: 'Settings and Betting',
      description:
          'Use Settings to choose 2-5 players, the starting bank, the ante, '
          'and the maximum Draw replacements (1-5). Defaults are five '
          'players, a 1,000-chip bank, a 2-chip ante, and five replacements. '
          'Reset funds to defaults restores five players, a 1,000-chip bank, '
          'and a 2-chip ante, and clears the saved Five Card hand. Player 1 is '
          'you. Bet opens the wagering, Raise increases it, Call matches it, '
          'and Fold leaves the hand. Check passes without wagering when no '
          'call is required. Unavailable actions are disabled, and computer '
          'play continues if you fold. Bet and raise windows prefill with the '
          'last amount you entered.',
    ),
    (
      icon: Icons.school_outlined,
      title: 'Teach Mode',
      description:
          'Turn on Teach Mode in Settings to show Player 1 a recommended bet '
          'during betting turns. The estimate uses hand strength, opponents, '
          'the pot, call cost, and your available bank. It is guidance, not a '
          'guarantee of winning.',
    ),
    (
      icon: Icons.paid_outlined,
      title: 'Virtual Chips and Progress',
      description:
          'All banks, antes, bets, and pots use virtual chips only; there is '
          'no real-money wagering or prizes. A wager cannot exceed the '
          'available bank. Balances and wagers are visualized with realistic '
          'stacked chips across 13 denominations from \$1 to \$100k. The last '
          'amount you entered in a bet or raise window is saved and used to '
          'prefill the next window, even after restarting the app. The last '
          'open tab is restored on startup. Five Card progress and the selected '
          'card back are remembered between sessions; the other games start '
          'fresh.',
    ),
    (
      icon: Icons.psychology_outlined,
      title: 'Opponent Quips and Streaks',
      description:
          'Computer opponents celebrate when winning two consecutive hands '
          'outright with a playful random quip on the table felt. Ties and '
          'Player 1 victories break their streak.',
    ),
    (
      icon: Icons.info_outline,
      title: 'Information',
      description:
          'Contact, Inquiries, and Upload Data require an internet connection. '
          'Contact only sends when you submit the form: it includes the name, '
          'return email, and message you enter, plus app version, package, '
          'platform, orientation, and screen layout so the developer can '
          'respond. Inquiries downloads the hosted submissions list and shows '
          'entries for this app package. Upload Data sends a CSV copy of this '
          'device\'s saved card back, last open tab, last wager amount, and Five '
          'Card snapshot, plus the app name, package name, developer, and '
          'version, to stefanronnkvist.com/appdata.csv only after you confirm. '
          'On startup, the app posts only the app name, package name, '
          'developer name, and build date to the developer website; it does '
          'not send personal data.',
    ),
    (
      icon: Icons.privacy_tip_outlined,
      title: 'Privacy Policy',
      description:
          'Use the Privacy Policy icon in the app bar to view the policy '
          'inside the app without changing the current tab. It shows the app '
          'name, developer, package name, version, and date updated. No '
          'network request is made.',
    ),
    (
      icon: Icons.help_outline,
      title: 'Help',
      description:
          'Review the purpose and controls of every tab in the app. Game '
          'tables use virtual chips only and do not offer real-money wagering '
          'or prizes.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return ColoredBox(
      color: colors.surface,
      child: ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
        itemCount: _sections.length + 1,
        separatorBuilder: (context, index) => const Divider(height: 1),
        itemBuilder: (context, index) {
          if (index == 0) {
            return Padding(
              padding: const EdgeInsets.fromLTRB(8, 0, 8, 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Poker Player Help',
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Choose a game tab and select Deal to start. Player 1 is '
                    'you; the remaining seats are computer players. Use the '
                    'highlighted betting actions when it is your turn. Open '
                    'Settings from the app bar to configure the table or reset '
                    'funds, or open the Privacy Policy from the same bar. The '
                    'last open tab is remembered and restored when '
                    'the app reopens. Contact, Inquiries, and Upload Data in '
                    'Information need an internet connection; other game tabs '
                    'work offline. '
                    'Swipe the tab bar horizontally when a tab is outside the '
                    'visible area; use the zoom in, zoom out, and reset zoom '
                    'controls in the top-right corner of the table to resize '
                    'the game display (75% to 200%).',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ],
              ),
            );
          }

          final section = _sections[index - 1];
          return ListTile(
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 8,
              vertical: 8,
            ),
            leading: Icon(section.icon, color: colors.primary),
            title: Text(
              section.title,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            subtitle: Padding(
              padding: const EdgeInsets.only(top: 4),
              child: Text(section.description),
            ),
          );
        },
      ),
    );
  }
}
