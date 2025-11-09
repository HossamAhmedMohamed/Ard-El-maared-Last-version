part of 'promoter_register_cubit.dart';

sealed class PromoterRegisterState {}

final class PromoterRegisterInitial extends PromoterRegisterState {}

final class PromoterRegisterLoading extends PromoterRegisterState {}

final class PromoterRegisterSuccess extends PromoterRegisterState {
  final PromoteRegisterResponse response;
  PromoterRegisterSuccess(this.response);
}

final class PromoterRegisterError extends PromoterRegisterState {
  final ApiErrorModel error;
  PromoterRegisterError(this.error);
}
