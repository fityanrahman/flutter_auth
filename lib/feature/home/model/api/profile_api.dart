import 'package:dio/dio.dart';
import 'package:flutter_auth/core/network/api_exception.dart';
import 'package:flutter_auth/feature/home/model/profile_model.dart';

class ProfileApi {
  final Dio _dio;

  ProfileApi({Dio? dio}) : _dio = dio ?? Dio();

  /// The `Authorization` header is added by the authenticated Dio client.
  Future<ProfileModel> getProfile() async {
    final uri = Uri.https('dummyjson.com', '/auth/me');

    try {
      final response = await _dio.get(uri.toString());
      return ProfileModel.fromJson(
        Map<String, dynamic>.from(response.data as Map),
      );
    } on DioException catch (e) {
      throw ApiException.fromDio(e);
    }
  }
}
