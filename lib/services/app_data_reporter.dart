import 'package:http/http.dart' as http;

import '../app/app_metadata.dart';

/// Endpoint that receives this app's build metadata.
const String appDataEndpoint = 'https://stefanronnkvist.com/appdata.php';

/// Posts the app identity at startup.
///
/// Reporting is best-effort: network errors, timeouts, and non-success HTTP
/// responses return false and never prevent the app from starting.
Future<bool> postAppData({http.Client? client}) async {
  final payload = <String, String>{
    'developer': appDeveloper,
    'appName': appName,
    'packageName': appPackageName,
    'buildDate': resolveBuildDate(),
  };

  final httpClient = client ?? http.Client();
  try {
    final response = await httpClient
        .post(Uri.parse(appDataEndpoint), body: payload)
        .timeout(const Duration(seconds: 10));
    return response.statusCode >= 200 && response.statusCode < 300;
  } catch (_) {
    return false;
  } finally {
    if (client == null) {
      httpClient.close();
    }
  }
}
