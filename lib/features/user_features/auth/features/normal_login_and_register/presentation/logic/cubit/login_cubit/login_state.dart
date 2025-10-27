part of 'login_cubit.dart';

sealed class LoginState {}

final class LoginInitial extends LoginState {}

final class LoginLoading extends LoginState {}

final class LoginSuccess extends LoginState {
  final LoginResponseModel data;
  LoginSuccess({required this.data});
}

final class LoginFailure extends LoginState {
  final ApiErrorModel error;
  LoginFailure({required this.error});
}
