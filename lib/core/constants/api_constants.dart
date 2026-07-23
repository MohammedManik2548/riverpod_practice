class ApiConstants {
  ApiConstants._();

  static const String baseUrl = 'https://jsonplaceholder.typicode.com/'; // Replace with your base URL

  // Auth endpoints
  static const String login = 'auth/login';
  static const String refreshToken = 'auth/refresh-token';

  // User endpoints
  static const String users = 'users';
  static const String profile = 'users/profile';
}
