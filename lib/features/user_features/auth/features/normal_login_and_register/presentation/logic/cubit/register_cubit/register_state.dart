part of 'register_cubit.dart';

sealed class RegisterState {}

final class RegisterInitial extends RegisterState {}

final class RegisterLoading extends RegisterState {}

final class RegisterSuccess extends RegisterState {
  final dynamic data;
  RegisterSuccess({required this.data});
}

final class RegisterFailure extends RegisterState {
  final ApiErrorModel error;
  RegisterFailure({required this.error});
}
