part of 'cart_items_total_and_count_cubit.dart';

sealed class CartItemsTotalAndCountState {}

final class CartItemsTotalAndCountInitial extends CartItemsTotalAndCountState {}

final class CartItemsTotalAndCountLoading extends CartItemsTotalAndCountState {}

final class CartItemsTotalAndCountSuccess extends CartItemsTotalAndCountState {
  final dynamic cartItemsTotalAndCount;
  CartItemsTotalAndCountSuccess({required this.cartItemsTotalAndCount});
}

final class CartItemsTotalAndCountError extends CartItemsTotalAndCountState {
  final ApiErrorModel error;
  CartItemsTotalAndCountError({required this.error});
}
