import 'dart:convert';

import 'package:cricket_score/core/errors/app_exception.dart';
import 'package:cricket_score/data/api/cricket_api_client.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

void main() {
  setUpAll(() {
    dotenv.testLoad(fileInput: 'CRICKET_API_KEY=test-key-for-unit-tests');
  });

  group('CricketApiClient', () {
    test('throws MissingApiKeyException when API returns invalid key', () async {
      final client = CricketApiClient(
        client: MockClient((_) async {
          return http.Response(
            jsonEncode({
              'status': 'failure',
              'reason': 'Invalid API Key',
            }),
            200,
          );
        }),
      );

      expect(
        () => client.fetchMatches(),
        throwsA(isA<MissingApiKeyException>()),
      );
    });

    test('returns match list when API succeeds', () async {
      final client = CricketApiClient(
        client: MockClient((_) async {
          return http.Response(
            jsonEncode({
              'status': 'success',
              'data': [
                {'id': 'm1', 'name': 'Team A vs Team B'},
              ],
            }),
            200,
          );
        }),
      );

      final matches = await client.fetchMatches();

      expect(matches, hasLength(1));
      expect(matches.first['id'], 'm1');
    });
  });
}