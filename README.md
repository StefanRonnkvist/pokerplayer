# Poker Player

Poker Player is a Flutter poker app with five game variants, configurable virtual-chip tables, and computer-controlled opponents. Player 1 is always you; the remaining seats are automated. The app supports Android, web, and Windows release builds. All play uses virtual chips only; there is no real-money wagering or prizes. See [docs/PROJECT_STRUCTURE.md](docs/PROJECT_STRUCTURE.md) for the simplified source structure, live Information data flows, code review, and safe simplification guidance.

## Poker Games

- **Five Card:** Deal five cards to each player, complete a betting round, tap your cards to reveal your hand (computer hands reveal automatically), and compare standard poker rankings. **Shuffle** deals a fresh deck order; **New Deal** starts the next hand.
- **Draw:** Complete a betting round, then tap the cards you want to replace and press **Draw N** (labeled with the number of tapped cards), or choose **Stand Pat** to keep all five cards. The Draw and Stand Pat controls stay visible on the felt with a gray fill while they are unavailable, and the remaining hands go to showdown.
- **Stud:** Five-card stud with the first and fifth cards down, cards two through four up, and betting after every card.
- **Stud7:** Seven-card stud with the first and seventh cards down, five cards up, and betting after every card. The best five-card combination wins.
- **Hold'em:** Texas Hold'em with two private hole cards, a shared flop, turn, and river, and four betting rounds. The table uses the configured ante rather than blinds, and the best five-card combination from seven available cards wins.

## Features

- Configure 2-5 players, starting bank, and ante for the poker tables.
- Set the maximum number of replacement cards for Draw.
- Bet, raise, call, check, or fold with computer opponents that consider hand strength and pot odds. Unavailable betting actions remain visible on the felt with a gray disabled fill so the control layout never changes; available actions show an up arrow.
- Prefill each bet or raise window with the last amount entered; the value persists across sessions.
- If you cannot cover a call, a dialog offers to add the starting bank or exactly enough to call.
- Reopen on the last tab that was open before the app was closed or restarted.
- See a playful random quip when a computer opponent wins two hands in a row outright; ties and Player 1 wins break the streak.
- Enable Teach Mode to see a suggested bet for Player 1 based on the current hand, opponents, pot, call cost, and available bank.
- Award the complete virtual-chip pot to the winner or split it between tied winners.
- Continue computer play automatically after Player 1 folds.
- Compare hands from High Card through Straight Flush with tie-break rules.
- Select from 10 card-back designs and retain the selection between sessions.
- Display bankrolls and table wagers as animated stacks of chip images.
- Use responsive tables and a tab bar that fills wide screens and scrolls on narrow screens.
- Zoom any game table from 75% to 200% with the zoom controls in the top-right corner of the table.

## App Tabs

- **Card Backs:** Select the design used by face-down cards in every game.
- **Five Card:** Play classic 5-card poker with a betting round, showdown, and persistent table state.
- **Draw:** Play five-card draw with configurable discard limits and stand-pat options.
- **Stud:** Play five-card stud with exposed cards and multi-street betting after every card.
- **Stud7:** Play seven-card stud where each player's best five cards from seven determine the winner.
- **Hold'em:** Play Texas Hold'em with private hole cards, shared community board (flop, turn, river), and four betting rounds.
- **Information:** Contact the developer, view submitted inquiries, or upload a CSV copy of saved app data. All three use the internet; Contact sends only when you submit and includes your message and app/device-layout details. Upload Data sends this device's saved card back, last open tab, last wager amount, and Five Card snapshot plus the app name, package name, developer, and version to `stefanronnkvist.com/appdata.csv` only after you confirm. The app also sends only app identity and build-date metadata to the developer website at startup.
- **Help:** Read in-app game rules and control guidance. The tab is grouped into Getting Started, Games, Table Options, Chips and Progress, and Information and Privacy, with quick tips at the top and numbered guidance entries for every tab.

Use the **Privacy Policy** button (shield icon) in the app bar to display the Privacy Policy in-app (no network request). The dialog can be closed to return to the app or left open to keep reading on the tab.

Use the Settings button in the app bar to configure 2-5 players, starting virtual-chip bank, ante, the maximum Draw replacements (1-5), and Teach Mode. Defaults are five players, a 1,000-chip bank, a 2-chip ante, up to five Draw replacements, and Teach Mode off. Settings apply to the game tables; **Reset funds to defaults** restores the 1,000-chip bank and 2-chip ante, sets the player count back to five, and clears the saved Five Card hand. Suggested bets are guidance rather than a guarantee of winning. Game tables adapt to the available screen size and include zoom controls.

Select **Deal** to begin a hand and post the ante. Available betting actions are highlighted: **Bet** opens the wagering, **Raise** increases it, **Call** matches it, **Check** passes when no call is required, and **Fold** leaves the hand. Wagers cannot exceed the player's available virtual-chip bank. Stud, Stud7, and Hold'em deal one street at a time with their own Deal buttons (Deal First Card / Deal Card N, or Deal Hole Cards / Deal Flop / Deal Turn / Deal River) and a betting round after each one; **Shuffle** resets the deck before the first card.

## State Restoration

The Five Card game restores its cards, bankrolls, wagers, player actions, folds, and result when the app reopens. The selected card back is also retained, and the app reopens on the last tab that was open. The last amount entered in a bet or raise window is saved and used to prefill the next wager window, even after restarting the app. Draw, Stud, Stud7, and Hold'em currently start fresh when their page is recreated.

All banks, antes, wagers, and pots are virtual. Poker Player does not support real-money wagering or prizes.

## Privacy

The **Privacy Policy** button in the app bar opens a dialog with the app's programmatic identity (programmer, package name, version, and date updated) and the policy sections: Information Collection, Data Storage, Third-Party Services, Warranty Disclaimer, and Policy Changes. The policy text lives in `privacyPolicySections` in `lib/features/help/privacy_policy_tab.dart`; the metadata comes from `lib/app/app_metadata.dart`, whose `appVersion` is kept in step with `pubspec.yaml` by `scripts/bump-version.ps1` and checked by `scripts/audit-docs.ps1`.

Poker Player has no account or sign-in and uses no analytics, advertising, or third-party tracking. The card back, last open tab, saved Five Card hand, and last wager amount are stored locally on the device; Draw, Stud, Stud7, and Hold'em start fresh when their page is recreated. On startup, the app posts only its app name, package name, developer name, and build date to the developer website. Contact sends the name, email, and message you submit, along with app and device-layout details, so the developer can reply. Inquiries downloads hosted submissions and shows entries matching this app package. Upload Data is optional and only sends a CSV copy of saved local values (card back, last open tab, last wager amount, and Five Card snapshot) plus app identity to `stefanronnkvist.com/appdata.csv` after you confirm.

## Dependencies

- `http` sends Contact messages, loads Inquiries, uploads app data, and posts the startup app-data report.
- `package_info_plus` supplies the package name and version shown in Contact and used to filter Inquiries.
- `shared_preferences` persists card back, tab, Five Card state, and wager settings.
- `playing_cards` provides card models; `material_ui` supplies the Material widget library used across the app.
- `msix` packages the Windows build.

## Requirements

- [Flutter](https://docs.flutter.dev/get-started/install) with Dart SDK 3.13.2 or later
- Platform tooling for each intended build target: Android (APK/AAB), Web, and Windows (MSIX). The `ios/`, `linux/`, and `macos/` scaffolds are not part of this project.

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

Run static analysis, tests, and the documentation audit before creating a release:

```powershell
flutter analyze
flutter test
powershell -NoProfile -ExecutionPolicy Bypass -File scripts/audit-docs.ps1
```

The documentation audit reads the facts out of the source (`pubspec.yaml`, the tab labels in `home_tabs_page.dart`, `app_metadata.dart`) and checks that this README, the in-app Help tab, and the Google Play copy describe the app that actually ships.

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

The current app version is **0.1.58+59**, defined in `pubspec.yaml` using Flutter's `major.minor.patch+build` format. `scripts/bump-version.ps1` bumps `pubspec.yaml`, `msix_config.msix_version`, `lib/app/app_metadata.dart`, and `android/local.properties` together; update the version in this README and re-run `scripts/audit-docs.ps1` when the app version changes. The MSIX package version is `major.minor.patch.0` (its revision must always be 0 for Microsoft Store acceptance); the build number is tracked in `pubspec.yaml`'s `+build` suffix instead.

## Store Listing

Google Play copy is maintained in `store_listing/`:

- `google_play_short_synopsis.txt` (short description, 80 characters maximum)
- `google_play_long_synopsis.txt` (full description, 4000 characters maximum)

## Project Layout

The concise source tree and feature boundaries are documented in [docs/PROJECT_STRUCTURE.md](docs/PROJECT_STRUCTURE.md). In brief, `lib/app/` owns startup and navigation; `lib/features/` contains the game screens, Information, Help, and the in-app Privacy Policy (`lib/features/help/privacy_policy_tab.dart`); `lib/services/` holds the startup report and CSV upload; `lib/shared/` holds reusable poker logic, table widgets, and persistence; and `test/` mirrors those boundaries. The `assets/` folder contains chip art and the splash icon, while `scripts/`, `tool/`, and `store_listing/` contain release utilities and publishing copy.
