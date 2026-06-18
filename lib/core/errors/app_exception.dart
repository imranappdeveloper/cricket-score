sealed class AppException implements Exception {
  const AppException(this.message);

  final String message;

  @override
  String toString() => message;
}

final class MissingApiKeyException extends AppException {
  const MissingApiKeyException()
      : super(
          'Add your free API key to .env (see .env.example). '
          'Sign up at cricketdata.org.',
        );
}

final class NetworkException extends AppException {
  const NetworkException([super.message = 'Network error. Check your connection.']);
}

final class ApiException extends AppException {
  const ApiException(super.message);
}