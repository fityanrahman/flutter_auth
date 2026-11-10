import 'package:dio/dio.dart';
import 'package:flutter_auth/core/services/storage_services.dart';

/// Returns a new access token, or `null` when the refresh failed.
typedef RefreshTokenCallback = Future<String?> Function();

/// Called once a session can no longer be restored (e.g. the refresh token
/// itself is invalid or expired).
typedef SessionExpiredCallback = Future<void> Function();

/// Adds the access token to every request and transparently refreshes it when
/// an API answers with `401 Unauthorized`.
class AuthInterceptor extends Interceptor {
  AuthInterceptor({
    required this.dio,
    required this.storage,
    required this.onRefreshToken,
    this.onSessionExpired,
  });

  final Dio dio;
  final StorageServices storage;
  final RefreshTokenCallback onRefreshToken;
  final SessionExpiredCallback? onSessionExpired;

  /// Marks a request that was already replayed after a refresh, so a second
  /// 401 does not trigger an infinite retry loop.
  static const String _retriedKey = 'auth_retried';

  /// Shared by all concurrent 401 responses so only one refresh request runs
  /// at a time.
  Future<String?>? _refreshFuture;

  bool _expiringSession = false;

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    _attachToken(options, handler);
  }

  Future<void> _attachToken(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final token = await storage.readToken();
    if (token != null && token.isNotEmpty) {
      options.headers['Authorization'] = 'Bearer $token';
    }
    handler.next(options);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    _handleError(err, handler);
  }

  Future<void> _handleError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    if (err.response?.statusCode != 401) {
      handler.next(err);
      return;
    }

    final request = err.requestOptions;

    // The retried request also returned 401: the session is no longer valid.
    if (request.extra[_retriedKey] == true) {
      await _expireSession();
      handler.next(err);
      return;
    }

    final newToken = await _refreshToken();
    if (newToken == null || newToken.isEmpty) {
      await _expireSession();
      handler.next(err);
      return;
    }

    // Retry the original request once with the fresh token.
    request.extra[_retriedKey] = true;
    request.headers['Authorization'] = 'Bearer $newToken';

    try {
      final response = await dio.fetch<dynamic>(request);
      handler.resolve(response);
    } on DioException catch (error) {
      handler.next(error);
    }
  }

  Future<String?> _refreshToken() {
    final pending = _refreshFuture;
    if (pending != null) return pending;

    final future = onRefreshToken().whenComplete(() {
      _refreshFuture = null;
    });
    _refreshFuture = future;
    return future;
  }

  Future<void> _expireSession() async {
    if (_expiringSession) return;
    _expiringSession = true;

    try {
      await storage.clearSession();
      await onSessionExpired?.call();
    } finally {
      _expiringSession = false;
    }
  }
}
