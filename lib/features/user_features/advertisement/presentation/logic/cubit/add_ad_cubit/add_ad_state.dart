part of 'add_ad_cubit.dart';

sealed class AddAdState {}

final class AddAdInitial extends AddAdState {}

final class AddAdLoading extends AddAdState {}

final class AddAdSuccess extends AddAdState {}

final class AddAdError extends AddAdState {
  final ApiErrorModel error;

  AddAdError(this.error);
}
