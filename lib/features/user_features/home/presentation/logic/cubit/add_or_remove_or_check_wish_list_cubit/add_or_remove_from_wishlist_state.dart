part of 'add_or_remove_from_wishlist_cubit.dart';

sealed class AddOrRemoveFromWishlistState {}

final class AddToWishlistInitial extends AddOrRemoveFromWishlistState {}

final class AddToWishlistLoading extends AddOrRemoveFromWishlistState {}

final class AddToWishlistLoaded extends AddOrRemoveFromWishlistState {
  final String productId;
  AddToWishlistLoaded({required this.productId});
}

final class AddToWishlistError extends AddOrRemoveFromWishlistState {
  final ApiErrorModel error;
  final String productId;
  AddToWishlistError({required this.error , required this.productId});
}


final class RemoveFromWishlistLoading extends AddOrRemoveFromWishlistState {}

final class RemoveFromWishlistLoaded extends AddOrRemoveFromWishlistState {
  final String productId;
  RemoveFromWishlistLoaded({required this.productId});
}

final class RemoveFromWishlistError extends AddOrRemoveFromWishlistState {
  final ApiErrorModel error;
  final String productId;
  RemoveFromWishlistError({required this.error , required this.productId});
}

final class CheckIsInWishListLoading extends AddOrRemoveFromWishlistState {}

final class CheckIsInWishListLoaded extends AddOrRemoveFromWishlistState {
  final bool isInWishlist;
  CheckIsInWishListLoaded({required this.isInWishlist});
}

final class CheckIsInWishListError extends AddOrRemoveFromWishlistState {
  final ApiErrorModel error;
  CheckIsInWishListError({required this.error});
}
