const String appName = 'Poker Player';

const String appPackageName = 'com.stefanronnkvist.paid.playpoker';

const String appDeveloper = 'Stefan Ronnkvist';

/// Version from pubspec.yaml, kept in sync by scripts/bump-version.ps1.
const String appVersion = '0.1.56+57';

/// Parses a pubspec.yaml `version:` line into a `major.minor.patch+build`
/// string, or returns null when the line does not hold a valid version.
String? parsePubspecVersion(String line) {
  final RegExpMatch? match = RegExp(
    r'^version:\s*(\d+\.\d+\.\d+\+\d+)\s*$',
  ).firstMatch(line);
  return match?.group(1);
}

/// Returns the build date as YYYY-MM-DD.
///
/// CI or release tooling can override this with
/// `--dart-define=BUILD_DATE=YYYY-MM-DD`.
String resolveBuildDate() {
  const override = String.fromEnvironment('BUILD_DATE');
  if (override.isNotEmpty) {
    return override;
  }

  final now = DateTime.now();
  final month = now.month.toString().padLeft(2, '0');
  final day = now.day.toString().padLeft(2, '0');
  return '${now.year}-$month-$day';
}
