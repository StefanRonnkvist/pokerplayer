import 'package:shared_preferences/shared_preferences.dart';

/// Persists the most recently opened tab index so a game can reopen on the
/// same table after the app is closed, restarted, or reset.
class LastTabStore {
  LastTabStore({this.preferences});

  static const _key = 'last_open_tab';

  /// Tab position the Help tab occupied before the Privacy tab was added.
  static const _legacyHelpIndex = 7;

  /// Current position of the Help tab, which moved when Privacy was inserted.
  static const _helpIndex = 8;

  /// Injectable backing store; defaults to `SharedPreferencesAsync`.
  final SharedPreferencesAsync? preferences;

  bool _platformUnavailable = false;

  SharedPreferencesAsync get _instance =>
      preferences ?? SharedPreferencesAsync();

  /// Reads the saved tab index, or `null` when nothing valid is stored.
  Future<int?> read() async {
    if (_platformUnavailable) {
      return null;
    }
    try {
      final index = await _instance.getInt(_key);
      if (index == null || index < 0) {
        return null;
      }
      // Indexes saved before Privacy existed would now open Privacy instead of
      // the tab the player was actually on, so shift the Help tab forward.
      return index == _legacyHelpIndex ? _helpIndex : index;
    } on StateError {
      // No shared-preferences platform is configured (e.g. widget tests).
      _platformUnavailable = true;
      return null;
    }
  }

  /// Replaces the saved tab index.
  Future<void> write(int index) async {
    if (index < 0 || _platformUnavailable) {
      return;
    }
    try {
      await _instance.setInt(_key, index);
    } on StateError {
      // Persistence is unavailable; the tab switch itself still succeeds.
      _platformUnavailable = true;
    }
  }
}
