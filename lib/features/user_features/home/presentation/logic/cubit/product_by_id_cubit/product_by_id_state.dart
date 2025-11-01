part of 'product_by_id_cubit.dart';

sealed class ProductByIdState {}

final class ProductByIdInitial extends ProductByIdState {}

final class ProductByIdLoading extends ProductByIdState {}

final class ProductByIdLoaded extends ProductByIdState {
  final ProductResponseModel productResponseModel;
  ProductByIdLoaded({required this.productResponseModel});
}

final class ProductByIdError extends ProductByIdState {
  final ApiErrorModel error;
  ProductByIdError({required this.error});
}
