import 'package:dio/dio.dart';
import 'package:flutter_auth/core/network/auth_interceptor.dart';
import 'package:flutter_auth/core/services/storage_services.dart';

class ApiClient {
  ApiClient._();

  /// Dio instance for endpoints that require authentication.
  ///
  /// The access token is attached automatically and a `401` response triggers
  /// the refresh flow before the request is retried.
  static Dio authenticated({
    required StorageServices storage,
    required RefreshTokenCallback onRefreshToken,
    SessionExpiredCallback? onSessionExpired,
  }) {
    final dio = Dio(
      BaseOptions(
        connectTimeout: const Duration(seconds: 20),
        receiveTimeout: const Duration(seconds: 20),
        headers: {'Content-Type': 'application/json'},
      ),
    );

    dio.interceptors.add(
      AuthInterceptor(
        dio: dio,
        storage: storage,
        onRefreshToken: onRefreshToken,
        onSessionExpired: onSessionExpired,
      ),
    );

    return dio;
  }
}
