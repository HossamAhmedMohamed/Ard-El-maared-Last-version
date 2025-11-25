part of 'create_store_cubit.dart';

sealed class CreateStoreState {}

final class CreateStoreInitial extends CreateStoreState {}

final class CreateStoreLoading extends CreateStoreState {}

final class CreateStoreSuccess extends CreateStoreState {
  final dynamic data;
  CreateStoreSuccess(this.data);
}

final class CreateStoreError extends CreateStoreState {
  final ApiErrorModel error;
  CreateStoreError(this.error);
}
