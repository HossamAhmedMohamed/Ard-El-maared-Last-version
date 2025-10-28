part of 'verify_code_cubit.dart';

sealed class VerifyCodeState {}

final class VerifyCodeInitial extends VerifyCodeState {}

final class VerifyCodeLoading extends VerifyCodeState {}

final class VerifyCodeSuccess extends VerifyCodeState {
  final String message;
  VerifyCodeSuccess({required this.message});
}

final class VerifyCodeFailure extends VerifyCodeState {
  final ApiErrorModel error;
  VerifyCodeFailure({required this.error});
}
