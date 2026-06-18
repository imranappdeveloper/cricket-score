import 'dart:convert';

import 'package:http/http.dart' as http;

import '../../core/config/app_config.dart';
import '../../core/errors/app_exception.dart';

class CricketApiClient {
  CricketApiClient({http.Client? client}) : _client = client ?? http.Client();

  final http.Client _client;

  Future<List<Map<String, dynamic>>> fetchMatches() async {
    return _getList('matches', query: {'offset': '0'});
  }

  Future<List<Map<String, dynamic>>> fetchLiveScores() async {
    return _getList('cricScore');
  }

  /// Paginated country list from CricketData.org.
  /// Not called on home load — see ADR-0001.
  Future<List<Map<String, dynamic>>> fetchCountries({int offset = 0}) async {
    return _getList('countries', query: {'offset': offset.toString()});
  }

  Future<Map<String, dynamic>> fetchMatchInfo(String id) async {
    final payload = await _get('match_info', query: {'id': id});
    final data = payload['data'];
    if (data is! Map<String, dynamic>) {
      throw const ApiException('Match detail not found.');
    }
    return data;
  }

  Future<Map<String, dynamic>> _get(
    String path, {
    Map<String, String>? query,
  }) async {
    _ensureApiKey();
    final uri = Uri.parse('${AppConfig.apiBaseUrl}/$path').replace(
      queryParameters: {
        'apikey': AppConfig.apiKey,
        ...?query,
      },
    );

    final response = await _send(uri);
    final payload = jsonDecode(response.body) as Map<String, dynamic>;
    _ensureApiSuccess(payload);
    return payload;
  }

  void _ensureApiSuccess(Map<String, dynamic> payload) {
    final status = payload['status'];
    if (status != 'failure') return;

    final reason = payload['reason'];
    if (reason is String && reason.isNotEmpty) {
      if (reason.toLowerCase().contains('invalid api key')) {
        throw const MissingApiKeyException();
      }
      throw ApiException(reason);
    }

    throw const ApiException('Cricket API request failed.');
  }

  Future<List<Map<String, dynamic>>> _getList(
    String path, {
    Map<String, String>? query,
  }) async {
    final payload = await _get(path, query: query);
    final data = payload['data'];
    if (data is! List) return [];
    return data.whereType<Map<String, dynamic>>().toList();
  }

  Future<http.Response> _send(Uri uri) async {
    try {
      final response = await _client.get(uri).timeout(const Duration(seconds: 20));
      if (response.statusCode >= 500) {
        throw const ApiException('Cricket API is temporarily unavailable.');
      }
      if (response.statusCode >= 400) {
        throw ApiException('API request failed (${response.statusCode}).');
      }
      return response;
    } on AppException {
      rethrow;
    } catch (_) {
      throw const NetworkException();
    }
  }

  void _ensureApiKey() {
    if (!AppConfig.hasApiKey) {
      throw const MissingApiKeyException();
    }
  }

  void dispose() => _client.close();
}