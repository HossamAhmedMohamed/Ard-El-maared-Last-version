part of 'add_or_remove_from_wishlist_cubit.dart';

sealed class AddOrRemoveFromWishlistState {}

final class AddToWishlistInitial extends AddOrRemoveFromWishlistState {}

final class AddToWishlistLoading extends AddOrRemoveFromWishlistState {}

final class AddToWishlistLoaded extends AddOrRemoveFromWishlistState {}

final class AddToWishlistError extends AddOrRemoveFromWishlistState {
  final ApiErrorModel error;
  AddToWishlistError({required this.error});
}


final class RemoveFromWishlistLoading extends AddOrRemoveFromWishlistState {}

final class RemoveFromWishlistLoaded extends AddOrRemoveFromWishlistState {}

final class RemoveFromWishlistError extends AddOrRemoveFromWishlistState {
  final ApiErrorModel error;
  RemoveFromWishlistError({required this.error});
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
