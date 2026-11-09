import 'package:dio/dio.dart';
import 'package:flutter_auth/core/network/api_exception.dart';
import 'package:flutter_auth/feature/login/model/login_model.dart';

class LoginApi {
  final Dio _dio;

  LoginApi({Dio? dio}) : _dio = dio ?? Dio();

  Future<LoginModel> login({
    required String username,
    required String password,
  }) async {
    final uri = Uri.https('dummyjson.com', '/auth/login');
    try {
      final response = await _dio.post(
        uri.toString(),
        data: {'username': username, 'password': password, 'expiresInMins': 1},
      );
      return LoginModel.fromJson(response.data);
    } on DioException catch (e) {
      throw ApiException.fromDio(e);
    }
  }

  Future<RefreshTokenModel> refreshToken({
    required String refreshToken,
  }) async {
    final uri = Uri.https('dummyjson.com', '/auth/refresh');
    try {
      final response = await _dio.post(
        uri.toString(),
        data: {'refreshToken': refreshToken, 'expiresInMins': 1},
      );
      return RefreshTokenModel.fromJson(response.data);
    } on DioException catch (e) {
      throw ApiException.fromDio(e);
    }
  }
}
