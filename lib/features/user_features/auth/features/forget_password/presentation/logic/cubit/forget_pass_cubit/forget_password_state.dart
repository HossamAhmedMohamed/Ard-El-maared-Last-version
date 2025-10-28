part of 'forget_password_cubit.dart';

sealed class ForgetPasswordState {}

final class ForgetPasswordInitial extends ForgetPasswordState {}

final class ForgetPasswordLoading extends ForgetPasswordState {}

final class ForgetPasswordSuccess extends ForgetPasswordState {
  final String message;
  ForgetPasswordSuccess({required this.message});
}

final class ForgetPasswordFailure extends ForgetPasswordState {
  final ApiErrorModel error;
  ForgetPasswordFailure({required this.error});
}
