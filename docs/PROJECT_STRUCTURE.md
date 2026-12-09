# Project Structure and Code Review
This document describes the smallest useful mental model for the repository. It intentionally separates the app into navigation, feature screens, shared game components, and persistence. Platform folders are build targets, not additional Dart application layers.

## Simplified runtime structure
```text
lib/
├── main.dart                  # Initialize Flutter, capture/report app identity
├── app/
│   ├── playpoker_app.dart     # Load saved preferences and show the app shell
│   ├── home_tabs_page.dart    # Tabs, shared table settings, settings dialog
│   └── splash_screen.dart
├── features/                  # One user-facing area per folder
│   ├── card_backs/
│   ├── five_card/             # Five Card screen + serialized saved game
│   ├── draw/
│   ├── stud/                  # Shared Stud / Stud7 / Hold'em game controller
│   ├── holdem/                # Hold'em entry point configured on StudPage
│   ├── information/           # Contact form and hosted inquiries CSV
│   ├── privacy/               # Policy, app metadata report, hosted app-data CSV
│   └── help/
└── shared/                    # Reusable UI, poker rules, betting and small stores

test/                          # Tests grouped by the same app/feature/shared areas
assets/                        # Chip images, app icon and other bundled artwork
store_listing/                 # Google Play descriptions
scripts/                       # Documentation audit, versioning and release commands
tool/                          # Build and dependency utilities
android/ web/ windows/ ...     # Flutter platform projects and native configuration
```

## Main flows
1. `main.dart` initializes Flutter and captures app identity; its best-effort startup report is sent independently of rendering the UI.
2. `PlayPokerApp` reads the selected card back and last open tab, then creates `HomeTabsPage`.
3. `HomeTabsPage` owns shared table configuration and hosts the nine tabs. Game pages receive settings as constructor arguments.
4. Each feature owns its game-specific screen and rules. Shared card, chip, table, betting, and hand-evaluation widgets/logic live in `lib/shared/`.
5. `SharedPreferencesAsync` backs the saved card back, last tab, last wager, and Five Card snapshot. The other poker variants start fresh when their page is recreated.
6. Contact, Inquiries, and the app-data project list are network-backed; the privacy policy body and Help content are bundled and available offline. The Privacy tab also fetches the current hosted project list and this installation's metadata.

## Code and logic review
- Poker hand ranking is centralized in `shared/poker_hand.dart`; computer betting estimates and decisions are in `shared/computer_strategy.dart`.
- `StudPage` is deliberately parameterized to share multi-street betting between Stud, Stud7, and Hold'em. `HoldemPage` is a thin configuration wrapper, not a separate game engine.
- The game widgets currently combine state transitions, AI turn progression, wager dialogs, and presentation. This keeps feature boundaries clear, but the largest controllers (`five_card_page.dart`, `draw_page.dart`, and `stud_page.dart`) are substantial and repeat some betting orchestration.
- `FiveCardState` version-checks and validates persisted JSON; stores are injectable, which supports widget/unit testing.
- `LastTabStore` contains a migration for the Help tab index after Privacy was inserted. Preserve this behavior if tab order changes again.
- In-app Help, README, and store copy should be updated together when gameplay or network data handling changes. The `scripts/audit-docs.ps1` command checks tab coverage, versions, and Google Play text limits.

## Safe simplification boundaries
Keep feature screens and their tests together. Prefer changes within these boundaries:

- Keep app-wide configuration/navigation in `lib/app/` and reusable game rules/UI in `lib/shared/`.
- Keep a feature's screen, state model, and persistence adapter in its feature folder; keep remote CSV parsing near the feature that consumes it unless a second feature needs the same schema.
- Avoid moving native platform projects, generated files, or assets to simplify the Dart source tree.
- If extracting repeated betting logic, first define and test a small domain-level betting-round model, then migrate one game at a time. The turn queues, raise-response rules, all-in limits, and different street completion behavior make a wholesale shared-controller rewrite high risk.
- Consider splitting game controllers into state/rules and widgets only when the split has clear APIs and tests; avoid creating many one-class folders or abstractions that only wrap one call.

The current tree already has a reasonable top-level separation. The main opportunity is reducing duplication inside the large game controllers—not flattening or relocating the project folders.
