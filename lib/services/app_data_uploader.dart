import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import '../app/app_metadata.dart';

/// Endpoint that receives this app's persisted-data CSV.
final Uri appDataCsvUri = Uri.parse('https://stefanronnkvist.com/appdata.csv');

/// Uploads the current app data (all persisted shared-preferences values) to
/// [appDataCsvUri] as a CSV document.
///
/// The CSV carries a `Continue` header row followed by the app identity
/// (`appName`, `packageName`, `developer`, `appVersion`) and every saved
/// preference as `key,type,value`. The upload is explicit: call it only when
/// the user has chosen to upload, since it sends the device's saved card back,
/// last open tab, last wager amount, and Five Card snapshot.
///
/// Returns the HTTP response on success and throws [http.ClientException] on
/// a non-2xx status.
Future<http.Response> uploadCurrentAppData({http.Client? client}) async {
  final SharedPreferences preferences = await SharedPreferences.getInstance();
  final String csv = await buildAppDataCsv(preferences);
  final http.Client httpClient = client ?? http.Client();
  try {
    final http.Response response = await httpClient
        .post(
          appDataCsvUri,
          headers: const <String, String>{
            'Content-Type': 'text/csv; charset=UTF-8',
            'Accept': 'text/plain, application/json, */*',
          },
          body: utf8.encode(csv),
        )
        .timeout(const Duration(seconds: 20));
    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw http.ClientException(
        'App data upload failed with status ${response.statusCode}.',
        appDataCsvUri,
      );
    }
    return response;
  } finally {
    if (client == null) {
      httpClient.close();
    }
  }
}

/// Builds the CSV document uploaded by [uploadCurrentAppData].
Future<String> buildAppDataCsv(SharedPreferences preferences) async {
  final List<String> keys = preferences.getKeys().toList()..sort();
  final StringBuffer csv = StringBuffer('Continue\r\n');
  csv
    ..write('appName,${_escapeCsvField(appName)}\r\n')
    ..write('packageName,${_escapeCsvField(appPackageName)}\r\n')
    ..write('developer,${_escapeCsvField(appDeveloper)}\r\n')
    ..write('appVersion,${_escapeCsvField(appVersion)}\r\n')
    ..write('key,type,value\r\n');
  for (final String key in keys) {
    final Object? value = preferences.get(key);
    final String type;
    final String serializedValue;
    if (value is List<String>) {
      type = 'string-list';
      serializedValue = jsonEncode(value);
    } else if (value == null) {
      type = 'null';
      serializedValue = '';
    } else {
      type = value.runtimeType.toString();
      serializedValue = value.toString();
    }
    csv
      ..write(_escapeCsvField(key))
      ..write(',')
      ..write(_escapeCsvField(type))
      ..write(',')
      ..write(_escapeCsvField(serializedValue))
      ..write('\r\n');
  }
  return csv.toString();
}

String _escapeCsvField(String value) {
  final String quote = String.fromCharCode(34);
  final String escaped = value.replaceAll(quote, '$quote$quote');
  return '$quote$escaped$quote';
}
