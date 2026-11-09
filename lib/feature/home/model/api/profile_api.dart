import 'package:dio/dio.dart';
import 'package:flutter_auth/feature/home/model/profile_model.dart';
// ignore: unused_import
import 'package:flutter_auth/feature/login/model/api/login_api.dart';

class ProfileApi {
  final Dio _dio;

  ProfileApi({Dio? dio}) : _dio = dio ?? Dio();

  Future<ProfileModel> getProfile({required String token}) async {
    final uri = Uri.https('dummyjson.com','/auth/me');

    try {
        final response = await _dio.get(
      uri.toString(),
      options: Options(headers: {'Authorization': 'Bearer $token'}),
    );
          return ProfileModel.fromJson(response.data);
    } on DioException catch (e) {
        throw Exception('Error getting profile: ${e.message}');
    }

  }
}
