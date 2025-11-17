part of 'update_profile_cubit.dart';
sealed class UpdateProfileState {}

final class UpdateProfileInitial extends UpdateProfileState {}

final class UpdateProfileLoading extends UpdateProfileState {}

final class UpdateProfileLoaded extends UpdateProfileState {}



final class UpdateProfileError extends UpdateProfileState {
  final ApiErrorModel error;
  UpdateProfileError({required this.error});
}
