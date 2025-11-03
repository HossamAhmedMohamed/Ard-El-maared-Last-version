part of 'get_wish_list_cubit.dart';

sealed class GetWishListState {}

final class GetWishListInitial extends GetWishListState {}

final class GetWishListLoading extends GetWishListState {}

final class GetWishListSuccess extends GetWishListState {
  final List<WishListResponseModel> wishListItems;
  GetWishListSuccess({required this.wishListItems});
}

final class GetWishListError extends GetWishListState {
  final ApiErrorModel error;
  GetWishListError({required this.error});
}



