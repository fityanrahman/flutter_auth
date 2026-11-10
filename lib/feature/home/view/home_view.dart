import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_auth/core/config/app_routes.dart';
import 'package:flutter_auth/core/network/api_client.dart';
import 'package:flutter_auth/core/provider/app_provider.dart';
import 'package:flutter_auth/core/routes/app_router.dart';
import 'package:flutter_auth/core/services/storage_services.dart';
import 'package:flutter_auth/feature/home/model/api/profile_api.dart';
import 'package:flutter_auth/feature/home/view/home_page.dart';
import 'package:flutter_auth/feature/home/viewmodel/cubit/profile_cubit.dart';
import 'package:flutter_auth/feature/login/viewmodel/cubit/login_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  // static final StorageServices storage = StorageServices();
  // static late final Dio dio;
  // static late final LoginCubit loginCubit;

  @override
  Widget build(BuildContext context) {
    // ProfileCubit is provided at the root level, together with LoginCubit.

    // loginCubit = context.read<LoginCubit>();
    // dio = ApiClient.authenticated(
    //   onRefreshToken: context.read<LoginCubit>().refreshToken,
    //   storage: storage,
    //   onSessionExpired: () async {
    //     await storage.clearSession();
    //     appRouter.goNamed(AppRoutes.login);
    //   },
    // );

    return BlocProvider(
      create: (_) => ProfileCubit(api: ProfileApi(dio: AppProvider.dio)),
      child: const HomePage(),
    );
  }
}
