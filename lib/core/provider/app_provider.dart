import 'package:flutter_auth/feature/login/model/api/login_api.dart';
import 'package:flutter_auth/feature/login/viewmodel/cubit/login_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AppProvider {
  AppProvider._();

  static List<BlocProvider> providers() => [
    BlocProvider<LoginCubit>(create: (context) => LoginCubit(api: LoginApi())),
  ];
}
