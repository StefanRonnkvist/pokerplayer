# Simplified Project Structure and Code Review
This guide captures the useful Dart source boundaries and runtime paths. Native platform folders are build targets, not separate application layers.

## Simplified structure
```text
lib/
├── main.dart                  # Flutter entry point, fire-and-forget startup report
├── app/                       # Startup, splash, root tabs, shared table settings
├── features/
│   ├── card_backs/            # Card-back selection
│   ├── five_card/             # Five Card game and saved-game state
│   ├── draw/                  # Five-card Draw
│   ├── stud/                  # Shared Stud / Stud7 / Hold'em game controller
│   ├── holdem/                # Hold'em configuration entry point
│   ├── information/           # Contact submission, hosted Inquiries viewer, upload data
│   └── help/                  # Grouped, numbered in-app guidance (help_page.dart) and the Privacy Policy dialog (privacy_policy_tab.dart)
├── shared/                    # Poker rules, AI, widgets, betting, persistence
└── services/                  # Startup app-data report (appdata.php) and CSV upload (appdata.csv)

test/                          # Unit/widget tests following app/features/shared; privacy_policy_test.dart sits in test/features/help/ beside help_page_test.dart
assets/                        # Chip images, splash artwork, reporting handoff notes
store_listing/                 # Google Play descriptions
scripts/                       # Audits, versioning, release helpers
tool/                          # Release packaging and dependency utilities
android/ web/ windows/          # Flutter platform builds; this app ships Android, Web, and Windows
```

## Runtime and network flows
1. `main.dart` initializes Flutter, starts `postAppData()` without awaiting it, and runs `PlayPokerApp`.
2. `PlayPokerApp` loads the saved card back and tab index alongside a short splash delay, then creates `HomeTabsPage`.
3. `HomeTabsPage` owns the eight top-level tabs and shared table settings. The app bar also has a Privacy Policy button that calls `showPrivacyPolicy(context)` to open the policy dialog without changing the tab. Game widgets receive the selected card back and table configuration through constructor arguments.
4. Contact posts a URL-encoded form to `https://stefanronnkvist.com/contact.php` only after the user submits it. The request includes entered contact details/message and app, platform, and layout metadata.
5. Inquiries fetches `https://stefanronnkvist.com/submissions.csv`, parses quoted CSV, and filters rows by the current app package. These Information actions need internet; poker games work offline.
6. `SharedPreferencesAsync` persists the selected card back, last open tab, last wager amount, and Five Card snapshot. Other poker variants start fresh when their page is recreated.
7. Upload Data in Information calls `uploadCurrentAppData()`, which builds a CSV from the saved shared-preferences values plus app identity and POSTs it to `https://stefanronnkvist.com/appdata.csv` only after the user confirms. Startup reporting calls `postAppData()` once, fire-and-forget, and never blocks the UI.
8. None of the network calls are made at build time or required for play: Contact (`contact.php`), Inquiries (`submissions.csv`), Upload Data (`appdata.csv`), and the startup report (`appdata.php`) all use `package:http` at runtime and are the only internet fetches.

## Code and logic review
- `shared/poker_hand.dart` owns hand evaluation and tie breakers; `shared/computer_strategy.dart` contains computer betting decisions and estimates.
- `StudPage` is intentionally parameterized to share the multi-street controller across Stud, Stud7, and Hold'em. `HoldemPage` is a thin game-configuration wrapper.
- Game widgets combine presentation, round state, AI turn progression, and betting controls. The main large controllers are `five_card_page.dart`, `draw_page.dart`, and `stud_page.dart`; retain their game-specific rules when making focused changes.
- `FiveCardState` validates and version-checks serialized snapshots. Its persistence adapter is injectable for tests.
- `LastTabStore` and `LastWagerStore` encapsulate preference persistence.
- Inquiries normalizes older CSV rows before filtering, handles quoted fields, and has a request timeout. Contact reports server/connection errors in the UI. Preserve both live endpoints and their submit/fetch behavior when updating UI or copy.
- The Help tab keeps its content in a typed `HelpSection` list with a `group` field; `HelpPage` renders group headers, quick tips, and per-group numbering. Section titles must match the tab labels in `HomeTabsPage._tabLabels` for the audit to pass.
- `lib/app/app_metadata.dart` is the single source of app identity; `scripts/bump-version.ps1` keeps `appVersion` in sync with `pubspec.yaml`.
- The in-app Privacy Policy lives next to the Help feature in `lib/features/help/privacy_policy_tab.dart` (tested by `test/features/help/privacy_policy_test.dart`) and is opened from the app bar by `showPrivacyPolicy(context)`; `lib/app/home_tabs_page.dart` imports it from there. The old `lib/widgets/` folder and `test/widgets/` folder were removed when those files moved.
- Non-app leftovers were removed: a stray browser-probe text file at the repo root, `tool/_breakeven.ps1` (an unrelated airline fare script), and `scripts/probe-filepicker-migration.ps1` (unused probe). The unused `ios/`, `linux/`, and `macos/` Flutter scaffolds were also deleted because no release task builds them. Some cleanup scripts still list those paths and simply skip them.
- The documentation audit checks tab coverage, README version, and Google Play limits. Run it with `powershell -NoProfile -ExecutionPolicy Bypass -File scripts/audit-docs.ps1`.

## Safe simplification boundaries
- Keep navigation and app-wide settings in `lib/app/`, feature screens/state in `lib/features/`, and reusable rules/widgets in `lib/shared/`.
- Keep Contact and Inquiries networking and CSV parsing inside the Information feature. `http` and package metadata remain required for user-submitted contact and package-filtered inquiry downloads.
- Update Help, README, and store listing together when visible features or data flows change.
- Avoid moving platform projects, generated files, or artwork to simplify Dart code.
- If extracting betting logic, start with a tested domain abstraction and migrate one game at a time. Turn queues, raise responses, all-in limits, and street completion differ between variants.
- Split state/rules from widgets only when the boundary has a clear API and test value; avoid one-class folders and wrappers that add no useful separation.
