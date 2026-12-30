abstract class ApiConstants {
  // Base URLs - Configure according to environment
  static const String baseUrlDev = 'https://api-dev.example.com/v1';
  static const String baseUrlStaging = 'https://api-staging.example.com/v1';
  static const String baseUrlProd = 'https://api.example.com/v1';

  // Default Base URL
  static const String baseUrl = baseUrlDev;

  // Timeouts in milliseconds
  static const Duration connectTimeout = Duration(seconds: 15);
  static const Duration sendTimeout = Duration(seconds: 15);
  static const Duration receiveTimeout = Duration(seconds: 15);

  // Endpoints
  static const String login = '/auth/login';
  static const String refreshToken = '/auth/refresh';
  static const String profile = '/auth/profile';

  // Header Keys
  static const String authorizationHeader = 'Authorization';
  static const String bearerPrefix = 'Bearer ';
  static const String contentTypeHeader = 'Content-Type';
  static const String applicationJson = 'application/json';
  static const String acceptHeader = 'Accept';
}
