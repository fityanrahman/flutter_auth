part of 'login_cubit.dart';

enum LoginStatus { initial, loading, success, failure }

class LoginState extends Equatable {
  const LoginState({
    this.status = LoginStatus.initial,
    this.loginModel,
    this.message,
  });

  final LoginStatus status;
  final LoginModel? loginModel;
  final String? message;

  @override
  List<Object> get props => [];
}
