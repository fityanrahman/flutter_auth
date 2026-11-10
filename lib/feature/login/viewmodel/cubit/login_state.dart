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

  LoginState copyWith({
    LoginStatus? status,
    LoginModel? loginModel,
    String? message,
    bool clearMessage = false,
  }) {
    return LoginState(
      status: status ?? this.status,
      loginModel: loginModel ?? this.loginModel,
      message: clearMessage ? null : message ?? this.message,
    );
  }

  @override
  List<Object?> get props => [status, loginModel, message];
}
