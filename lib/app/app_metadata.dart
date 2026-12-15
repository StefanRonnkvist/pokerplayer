const String appName = 'Poker Player';

const String appPackageName = 'com.stefanronnkvist.paid.playpoker';

const String appDeveloper = 'Stefan Ronnkvist';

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
