import 'package:equatable/equatable.dart';
import 'package:flutter_auth/feature/login/model/api/login_api.dart';
import 'package:flutter_auth/feature/login/model/login_model.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  final LoginApi api;

  LoginCubit({required this.api}) : super(const LoginState());
}
