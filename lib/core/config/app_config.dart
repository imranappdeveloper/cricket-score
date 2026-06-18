import 'package:flutter_dotenv/flutter_dotenv.dart';

class AppConfig {
  static const apiBaseUrl = 'https://api.cricapi.com/v1';

  static String get apiKey => dotenv.env['CRICKET_API_KEY']?.trim() ?? '';

  static bool get hasApiKey => apiKey.isNotEmpty;
}