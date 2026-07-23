import 'package:dio/dio.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../constants/api_constants.dart';
import '../storage/secure_storage_provider.dart';

part 'dio_provider.g.dart';

@riverpod
Dio dio(DioRef ref) {
  final dio = Dio(
    BaseOptions(
      baseUrl: ApiConstants.baseUrl,
      connectTimeout: const Duration(seconds: 30),
      receiveTimeout: const Duration(seconds: 30),
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      },
    ),
  );

  final tokenService = ref.watch(tokenServiceProvider);

  // Add Auth Interceptor
  dio.interceptors.add(
    InterceptorsWrapper(
      onRequest: (options, handler) async {
        // Skip adding token if 'no-auth' is set in extra
        if (options.extra['no-auth'] == true) {
          return handler.next(options);
        }

        final token = await tokenService.getToken();
        if (token != null) {
          options.headers['Authorization'] = 'Bearer $token';
        }
        return handler.next(options);
      },
      onError: (DioException e, handler) async {
        if (e.response?.statusCode == 401) {
          // Token expired, try to refresh
          final success = await _refreshToken(ref);
          if (success) {
            // Retry the original request
            final token = await tokenService.getToken();
            e.requestOptions.headers['Authorization'] = 'Bearer $token';
            
            // Create a new request with the updated options
            final response = await dio.fetch(e.requestOptions);
            return handler.resolve(response);
          }
        }
        return handler.next(e);
      },
    ),
  );

  // Add Pretty Dio Logger
  dio.interceptors.add(
    PrettyDioLogger(
      requestHeader: true,
      requestBody: true,
      responseBody: true,
      responseHeader: false,
      error: true,
      compact: true,
      maxWidth: 90,
    ),
  );

  return dio;
}

Future<bool> _refreshToken(DioRef ref) async {
  final tokenService = ref.read(tokenServiceProvider);
  final refreshToken = await tokenService.getRefreshToken();

  if (refreshToken == null) return false;

  try {
    // We create a new Dio instance to avoid interceptor loop
    final dio = Dio(BaseOptions(baseUrl: ApiConstants.baseUrl));
    final response = await dio.post(
      ApiConstants.refreshToken,
      data: {'refresh_token': refreshToken},
    );

    if (response.statusCode == 200) {
      final newToken = response.data['token'];
      final newRefreshToken = response.data['refresh_token'];
      
      await tokenService.saveToken(newToken);
      if (newRefreshToken != null) {
        await tokenService.saveRefreshToken(newRefreshToken);
      }
      return true;
    }
  } catch (e) {
    // Refresh failed, logout user or clear tokens
    await tokenService.clearTokens();
  }
  return false;
}
