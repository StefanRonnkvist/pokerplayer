# Poker Player

Poker Player is a Flutter poker app with five game variants, configurable virtual-chip tables, and computer-controlled opponents. Player 1 is always you; the remaining seats are automated. The app supports Android, web, and Windows release builds. All play uses virtual chips only; there is no real-money wagering or prizes. See [docs/PROJECT_STRUCTURE.md](docs/PROJECT_STRUCTURE.md) for runtime flows, code-review findings, and safe simplification guidance.

## Poker Games

- **Five Card:** Deal five cards to each player, complete a betting round, reveal active hands, and compare standard poker rankings.
- **Draw:** Complete a betting round, then tap the cards you want to replace and press **Draw N** (labeled with the number of tapped cards), or choose **Stand Pat** to keep all five cards. Buttons on the felt stay visible when disabled, and the remaining hands go to showdown.
- **Stud:** Five-card stud with the first and fifth cards down, cards two through four up, and betting after every card.
- **Stud7:** Seven-card stud with the first and seventh cards down, five cards up, and betting after every card. The best five-card combination wins.
- **Hold'em:** Texas Hold'em with two private hole cards, a shared flop, turn, and river, and four betting rounds. The table uses the configured ante rather than blinds, and the best five-card combination from seven available cards wins.

## Features

- Configure 2-5 players, starting bank, and ante for the poker tables.
- Set the maximum number of replacement cards for Draw.
- Bet, raise, call, check, or fold with computer opponents that consider hand strength and pot odds. Unavailable actions remain visible on the felt with a gray disabled fill so the control layout never changes.
- Prefill each bet or raise window with the last amount entered; the value persists across sessions.
- Reopen on the last tab that was open before the app was closed or restarted.
- See a playful random quip when a computer opponent wins two hands in a row outright; ties and Player 1 wins break the streak.
- Enable Teach Mode to see a suggested bet for Player 1 based on the current hand, opponents, pot, call cost, and available bank.
- Award the complete virtual-chip pot to the winner or split it between tied winners.
- Continue computer play automatically after Player 1 folds.
- Compare hands from High Card through Straight Flush with tie-break rules.
- Select from 10 card-back designs and retain the selection between sessions.
- Display bankrolls and table wagers as animated stacks of chip images.
- Use responsive tables and a tab bar that fills wide screens and scrolls on narrow screens.

## App Tabs

- **Card Backs:** Select the design used by face-down cards in every game.
- **Five Card:** Play classic 5-card poker with a betting round, showdown, and persistent table state.
- **Draw:** Play five-card draw with configurable discard limits and stand-pat options.
- **Stud:** Play five-card stud with exposed cards and multi-street betting after every card.
- **Stud7:** Play seven-card stud where each player's best five cards from seven determine the winner.
- **Hold'em:** Play Texas Hold'em with private hole cards, shared community board (flop, turn, river), and four betting rounds.
- **Information:** Use the Contact and Inquiries sub-tabs to contact the developer and review submitted inquiries. These features require an internet connection.
- **Privacy:** Read the privacy policy and warranty disclaimer for this and the other StefanRonnkvist.com apps, including the list of covered package names. The policy is bundled with the app and works offline. The current hosted project list and this installation's metadata load when online. At startup, the app reports its developer, app name, package name, build date, and version for the published app list; it does not include your contact details or game state.
- **Help:** Read in-app game rules and control guidance.

Use the Settings button in the app bar to configure 2-5 players, starting virtual-chip bank, ante, the maximum Draw replacements (1-5), and Teach Mode. Defaults are five players, a 1,000-chip bank, a 2-chip ante, and up to five Draw replacements. Settings apply to the game tables; **Reset funds to defaults** also resets the player count, bank, and ante and clears the saved Five Card hand. Suggested bets are guidance rather than a guarantee of winning. Game tables adapt to the available screen size and include zoom controls.

Select **Deal** to begin a hand and post the ante. Available betting actions are highlighted: **Bet** opens the wagering, **Raise** increases it, **Call** matches it, **Check** passes when no call is required, and **Fold** leaves the hand. Wagers cannot exceed the player's available virtual-chip bank.

## State Restoration

The Five Card game restores its cards, bankrolls, wagers, player actions, folds, and result when the app reopens. The selected card back is also retained, and the app reopens on the last tab that was open. The last amount entered in a bet or raise window is saved and used to prefill the next wager window, even after restarting the app. Draw, Stud, Stud7, and Hold'em currently start fresh when their page is recreated.

All banks, antes, wagers, and pots are virtual. Poker Player does not support real-money wagering or prizes.

## Privacy

Poker Player has no account or sign-in and uses no analytics, advertising, or third-party tracking. The card back, last open tab, saved Five Card hand, and last wager amount are stored locally on the device; Draw, Stud, Stud7, and Hold'em start fresh when their page is recreated. At startup, the app sends its developer, app name, package name, build date, and version to maintain the published app list; this report does not include your name, email, or game state. Contact messages are sent over the network and include the name, email, and message you provide, along with app and device-layout details, so the developer can reply. The **Privacy** tab includes the policy and warranty disclaimer published at [privacy.stefanronnkvist.com](https://privacy.stefanronnkvist.com), which covers every app in the same package family, plus the app's current hosted project list and metadata.

## Dependencies

- `http` sends the startup app-data report and Contact messages, and loads the hosted app list and inquiries.
- `package_info_plus` supplies the app version attached to inquiries.
- `shared_preferences` persists card back, tab, Five Card state, and wager settings.
- `playing_cards` provides card models; `material_ui` supplies the widget theme.
- `msix` packages the Windows build.

## Requirements

- [Flutter](https://docs.flutter.dev/get-started/install) with Dart SDK 3.13.2 or later
- Platform tooling for each intended build target

## Getting Started

Install dependencies:

```powershell
flutter pub get
```

Run the app on an available device:

```powershell
flutter run
```

List connected devices when selecting a specific target:

```powershell
flutter devices
flutter run -d <device-id>
```

## Quality Checks

Run static analysis and tests before creating a release:

```powershell
flutter analyze
flutter test
```

## Release Builds

Standard Flutter release commands:

```powershell
flutter build apk --release
flutter build appbundle --release
flutter build web --release
flutter build windows --release
```

PowerShell helpers are also available for versioned Android and Windows builds:

```powershell
./scripts/build-release.ps1 -Target apk
./scripts/build-release.ps1 -Target appbundle
./scripts/build-release.ps1 -Target msix
```

For an Android APK build that first clears common locked build outputs:

```powershell
./scripts/build-apk-release.ps1 -KillFlutterProcesses
```

The current app version is **0.1.45+46**, defined in `pubspec.yaml` using Flutter's `major.minor.patch+build` format. Update this README version when the app version changes.

## Store Listing

Google Play copy is maintained in `store_listing/`:

- `google_play_short_synopsis.txt` (short description)
- `google_play_long_synopsis.txt` (full description)

## Project Layout

- `lib/main.dart` is the application entry point.
- `lib/app/` contains startup state, splash presentation, and the root navigation shell (`HomeTabsPage`).
- `lib/features/card_backs/` contains the card-back selection experience.
- `lib/features/five_card/` contains Five Card poker and persisted game state.
- `lib/features/draw/` contains the Five-Card Draw game.
- `lib/features/stud/` contains the shared Stud and Stud7 multi-street betting controller.
- `lib/features/holdem/` contains the Texas Hold'em game entry point.
- `lib/features/information/` contains the Information tab, Contact form, and Inquiries views.
- `lib/features/privacy/` contains the privacy policy, app identity reporting, hosted app-data CSV client/parser, and warranty tab.
- `lib/features/help/` contains in-app gameplay guidance and table controls.
- `lib/shared/` contains consolidated poker hand evaluation, AI betting strategy, chip stack rendering, table wagers, action controls, felt surfaces, card widgets, responsive layouts, and persistence stores.
- `test/` contains unit and widget tests for app navigation, game features, hand evaluation, and shared domain behavior.
- `scripts/` contains maintenance, documentation audit, versioning, and release helpers.
- `tool/` contains release packaging and dependency tooling.
- `store_listing/` contains publishing copy for the app stores.
- `docs/PROJECT_STRUCTURE.md` summarizes runtime flows, feature boundaries, code-review findings, and safe simplification areas.
