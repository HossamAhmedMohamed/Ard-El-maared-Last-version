part of 'remove_from_wish_list_cubit.dart';


sealed class RemoveFromWishListState {}

final class RemoveFromWishListInitial extends RemoveFromWishListState {}

final class RemoveFromWishListLoading extends RemoveFromWishListState {}

final class RemoveFromWishListSuccess extends RemoveFromWishListState {
   
}

final class RemoveFromWishListError extends RemoveFromWishListState {
  final ApiErrorModel error;
  RemoveFromWishListError({required this.error});
}
