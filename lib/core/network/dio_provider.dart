import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:dio/dio.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../constants/api_constants.dart';
import '../storage/secure_storage_provider.dart';

part 'dio_provider.g.dart';

@riverpod
Dio dio(Ref ref) {
  final dio = Dio(
    BaseOptions(
      baseUrl: ApiConstants.baseUrl,
      connectTimeout: ApiConstants.connectTimeout,
      receiveTimeout: ApiConstants.receiveTimeout,
      sendTimeout: ApiConstants.sendTimeout,
      headers: {
        'Content-Type': ApiConstants.contentType,
        'Accept': ApiConstants.accept,
      },
    ),
  );

  final tokenService = ref.watch(tokenServiceProvider);

  // Add Auth Interceptor
  dio.interceptors.add(
    InterceptorsWrapper(
      onRequest: (options, handler) async {
        if (options.extra['no-auth'] == true) {
          return handler.next(options);
        }

        final token = await tokenService.getToken();
        if (token != null) {
          options.headers[ApiConstants.authorizationHeader] =
              '${ApiConstants.bearerPrefix}$token';
        }
        return handler.next(options);
      },
      onResponse: (response, handler) {
        return handler.next(response);
      },
      onError: (DioException e, handler) async {
        if (e.response?.statusCode == 401) {
          final success = await _refreshToken(ref);
          if (success) {
            final token = await tokenService.getToken();
            e.requestOptions.headers[ApiConstants.authorizationHeader] =
                '${ApiConstants.bearerPrefix}$token';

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

Future<bool> _refreshToken(Ref ref) async {
  final tokenService = ref.read(tokenServiceProvider);
  final refreshToken = await tokenService.getRefreshToken();

  if (refreshToken == null) return false;

  try {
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
    await tokenService.clearTokens();
  }
  return false;
}
