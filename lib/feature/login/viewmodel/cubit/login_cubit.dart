import 'package:equatable/equatable.dart';
import 'package:flutter_auth/core/network/api_exception.dart';
import 'package:flutter_auth/core/services/jwt_utils.dart';
import 'package:flutter_auth/core/services/storage_services.dart';
import 'package:flutter_auth/feature/login/model/api/login_api.dart';
import 'package:flutter_auth/feature/login/model/login_model.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  LoginCubit({required this.api, required this.storage})
    : super(const LoginState());

  final LoginApi api;
  final StorageServices storage;

  Future<void> login({
    required String username,
    required String password,
  }) async {
    emit(state.copyWith(status: LoginStatus.loading, clearMessage: true));

    try {
      final result = await api.login(username: username, password: password);

      final accessToken = result.token?.accessToken;
      final refreshToken = result.token?.refreshToken;

      if (accessToken == null ||
          accessToken.isEmpty ||
          refreshToken == null ||
          refreshToken.isEmpty) {
        emit(
          state.copyWith(
            status: LoginStatus.failure,
            message: 'Login response did not include the required tokens.',
          ),
        );
        return;
      }

      // Store the user without duplicating the tokens inside it.
      final user = result.toJson()
        ..remove('accessToken')
        ..remove('refreshToken');

      await storage.saveSession(
        accessToken: accessToken,
        refreshToken: refreshToken,
        user: user,
      );

      emit(
        state.copyWith(
          status: LoginStatus.success,
          loginModel: result,
          message: 'Login successful.',
        ),
      );
    } on ApiException catch (e) {
      emit(state.copyWith(status: LoginStatus.failure, message: e.message));
    } catch (_) {
      emit(
        state.copyWith(
          status: LoginStatus.failure,
          message: 'Unable to login. Please try again.',
        ),
      );
    }
  }

  /// Exchanges the stored refresh token for a new access token.
  ///
  /// `AuthInterceptor` calls this whenever an API returns `401`. It returns
  /// `null` when the session cannot be refreshed so the caller can log the
  /// user out.
  Future<String?> refreshToken() async {
    final refresh = await storage.readRefreshToken();
    if (refresh == null || refresh.isEmpty) return null;

    try {
      final result = await api.refreshToken(refreshToken: refresh);

      final accessToken = result.accessToken;
      if (accessToken == null || accessToken.isEmpty) return null;

      await storage.write(StorageKeys.token, accessToken);

      // dummyjson rotates the refresh token as well; persist it when present.
      final newRefreshToken = result.refreshToken;
      if (newRefreshToken != null && newRefreshToken.isNotEmpty) {
        await storage.write(StorageKeys.refreshToken, newRefreshToken);
      }

      return accessToken;
    } catch (_) {
      await storage.clearSession();
      return null;
    }
  }

  /// Restores a previous session on app start.
  ///
  /// When the access token is missing or already expired, the refresh token is
  /// exchanged for a new one. Any other expired-token case is handled later by
  /// `AuthInterceptor` when the first authenticated request is made.
  Future<bool> restoreSession() async {
    final token = await storage.readToken();
    if (token != null && token.isNotEmpty && !JwtUtils.isExpired(token)) {
      return true;
    }

    return (await refreshToken()) != null;
  }

  Future<void> logout() async {
    await storage.clearSession();
    emit(const LoginState());
  }
}
