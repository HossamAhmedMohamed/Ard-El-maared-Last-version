part of 'get_profile_cubit.dart';

sealed class GetProfileState {}

final class GetProfileInitial extends GetProfileState {}

final class GetProfileLoading extends GetProfileState {}


final class GetProfileLoaded extends GetProfileState {
  final ProfileResponseModel profile;
  GetProfileLoaded({required this.profile});
}


final class GetProfileError extends GetProfileState {
  final ApiErrorModel error;
  GetProfileError({required this.error});
}
