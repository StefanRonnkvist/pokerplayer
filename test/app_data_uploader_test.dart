import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:playpoker/app/app_metadata.dart';
import 'package:playpoker/services/app_data_uploader.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues(<String, Object>{
      'last_wager_amount': 25,
      'selected_card_back': 'blue',
    });
  });

  test(
    'builds a CSV with Continue header, app identity, and saved values',
    () async {
      final SharedPreferences prefs = await SharedPreferences.getInstance();
      final String csv = await buildAppDataCsv(prefs);
      final List<String> lines = csv.split('\r\n');
      expect(lines.first, 'Continue');
      expect(lines, contains('appName,"$appName"'));
      expect(lines, contains('packageName,"$appPackageName"'));
      expect(lines, contains('developer,"$appDeveloper"'));
      expect(lines, contains('appVersion,"$appVersion"'));
      expect(lines, contains('"last_wager_amount","int","25"'));
      expect(lines, contains('"selected_card_back","String","blue"'));
    },
  );

  test('uploads the CSV to appdata.csv as text/csv', () async {
    late http.Request captured;
    final MockClient client = MockClient((http.Request request) async {
      captured = request;
      return http.Response('Success', 200);
    });

    final http.Response response = await uploadCurrentAppData(client: client);

    expect(response.statusCode, 200);
    expect(captured.method, 'POST');
    expect(captured.url.toString(), 'https://stefanronnkvist.com/appdata.csv');
    expect(captured.headers['Content-Type'], contains('text/csv'));
    expect(utf8.decode(captured.bodyBytes), startsWith('Continue\r\n'));
  });

  test('throws ClientException on a non-2xx status', () async {
    final MockClient failing = MockClient(
      (_) async => http.Response('nope', 500),
    );
    await expectLater(
      uploadCurrentAppData(client: failing),
      throwsA(isA<http.ClientException>()),
    );
  });
}
