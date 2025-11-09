part of 'update_cart_quantity_cubit.dart';

sealed class UpdateCartQuantityState {}

final class UpdateCartQuantityInitial extends UpdateCartQuantityState {}

final class UpdateCartQuantityLoading extends UpdateCartQuantityState {
  final String productId;
  UpdateCartQuantityLoading({required this.productId});
}


final class UpdateCartQuantitySuccess extends UpdateCartQuantityState {
   final String productId;
  final int newQuantity;  
  UpdateCartQuantitySuccess({required this.productId, required this.newQuantity});
}

final class UpdateCartQuantityError extends UpdateCartQuantityState {
  final ApiErrorModel error;
  final String productId;
  UpdateCartQuantityError({required this.error , required this.productId});
}
