part of 'get_cart_items_cubit.dart';

sealed class GetCartItemsState {}

final class GetCartItemsInitial extends GetCartItemsState {}

final class GetCartItemsLoading extends GetCartItemsState {}

final class GetCartItemsSuccess extends GetCartItemsState {
  final List<CartResponseModel> cartItems;
  GetCartItemsSuccess({required this.cartItems});
}

final class GetCartItemsError extends GetCartItemsState {
  final ApiErrorModel error;
  GetCartItemsError({required this.error});
}
