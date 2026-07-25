class ApiConstants {
  ApiConstants._();

  static const String baseUrl =
      'https://jsonplaceholder.typicode.com/'; // Replace with your base URL

  // Auth endpoints
  static const String login = 'auth/login';
  static const String refreshToken = 'auth/refresh-token';

  // User endpoints
  static const String users = 'users';
  static const String profile = 'users/profile';

  static const Duration connectTimeout = Duration(seconds: 15);
  static const Duration receiveTimeout = Duration(seconds: 15);
  static const Duration sendTimeout = Duration(seconds: 15);

  static const String contentType = 'application/json';
  static const String accept = 'application/json';
  static const String authorizationHeader = 'Authorization';
  static const String bearerPrefix = 'Bearer ';
}
