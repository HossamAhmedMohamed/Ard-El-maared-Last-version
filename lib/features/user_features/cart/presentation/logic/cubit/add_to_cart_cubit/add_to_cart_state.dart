part of 'add_to_cart_cubit.dart';

sealed class AddToCartState {}

final class AddToCartInitial extends AddToCartState {}

final class AddToCartLoading extends AddToCartState {
  final String productId;
  AddToCartLoading({required this.productId});
}

final class AddToCartSuccess extends AddToCartState {
  final String productId;
  AddToCartSuccess({required this.productId});
}

final class AddToCartError extends AddToCartState {
  final ApiErrorModel error;
  AddToCartError({required this.error});
}
