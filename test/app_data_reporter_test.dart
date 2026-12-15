import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:playpoker/app/app_metadata.dart';
import 'package:playpoker/services/app_data_reporter.dart';

void main() {
  test('posts the four camelCase fields', () async {
    late http.Request captured;
    final client = MockClient((request) async {
      captured = request;
      return http.Response('Success', 200);
    });

    final ok = await postAppData(client: client);

    expect(ok, isTrue);
    expect(captured.method, 'POST');
    expect(captured.url.toString(), appDataEndpoint);
    final body = Uri.splitQueryString(captured.body);
    expect(body.keys.toSet(), {
      'developer',
      'appName',
      'packageName',
      'buildDate',
    });
    expect(body['developer'], appDeveloper);
    expect(body['appName'], appName);
    expect(body['packageName'], appPackageName);
    expect(body['buildDate'], matches(RegExp(r'^\d{4}-\d{2}-\d{2}$')));
  });

  test('returns false on a server error', () async {
    final failing = MockClient((_) async => http.Response('nope', 500));
    expect(await postAppData(client: failing), isFalse);
  });

  test('returns false on a thrown exception', () async {
    final throwing = MockClient(
      (_) async => throw const SocketException('offline'),
    );
    expect(await postAppData(client: throwing), isFalse);
  });
}
