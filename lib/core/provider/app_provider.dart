import 'package:dio/dio.dart';
import 'package:flutter_auth/core/config/app_routes.dart';
import 'package:flutter_auth/core/network/api_client.dart';
import 'package:flutter_auth/core/routes/app_router.dart';
import 'package:flutter_auth/core/services/storage_services.dart';
import 'package:flutter_auth/feature/home/model/api/profile_api.dart';
import 'package:flutter_auth/feature/home/viewmodel/cubit/profile_cubit.dart';
import 'package:flutter_auth/feature/login/model/api/login_api.dart';
import 'package:flutter_auth/feature/login/viewmodel/cubit/login_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AppProvider {
  AppProvider._();

  static final StorageServices storage = StorageServices();

  static late final LoginCubit loginCubit;
  static late final ProfileCubit profileCubit;
  static late final Dio dio;

  static bool _initialized = false;

  /// Builds the shared dependencies once, before the widget tree is created.
  static void init() {
    if (_initialized) return;
    _initialized = true;

    loginCubit = LoginCubit(api: LoginApi(), storage: storage);

    // The authenticated client uses LoginCubit to refresh the token when an
    // API response is 401. Login/refresh calls use LoginApi's own plain Dio so
    // they never trigger this interceptor (and cannot loop).
    dio = ApiClient.authenticated(
      storage: storage,
      onRefreshToken: loginCubit.refreshToken,
      onSessionExpired: () async {
        await storage.clearSession();
        appRouter.goNamed(AppRoutes.login);
      },
    );

    // profileCubit = ProfileCubit(api: ProfileApi(dio: dio));
  }

  static List<BlocProvider> providers() {
    init();

    return [
      BlocProvider<LoginCubit>.value(value: loginCubit),
      // BlocProvider<ProfileCubit>.value(value: profileCubit),
    ];
  }
}
