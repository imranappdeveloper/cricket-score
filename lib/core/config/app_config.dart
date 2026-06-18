import 'package:flutter_dotenv/flutter_dotenv.dart';

class AppConfig {
  static const apiBaseUrl = 'https://api.cricapi.com/v1';
  static const _placeholderApiKey = 'your_api_key_from_cricketdata_org';

  static String get apiKey {
    const fromDefine = String.fromEnvironment('CRICKET_API_KEY');
    if (fromDefine.isNotEmpty) return fromDefine;
    return dotenv.env['CRICKET_API_KEY']?.trim() ?? '';
  }

  static bool get hasApiKey =>
      apiKey.isNotEmpty && apiKey != _placeholderApiKey;
}