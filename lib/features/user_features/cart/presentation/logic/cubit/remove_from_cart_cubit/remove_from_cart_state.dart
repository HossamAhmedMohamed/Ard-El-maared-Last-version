part of 'remove_from_cart_cubit.dart';

sealed class RemoveFromCartState {}

final class RemoveFromCartInitial extends RemoveFromCartState {}

final class RemoveFromCartLoading extends RemoveFromCartState {}

final class RemoveFromCartSuccess extends RemoveFromCartState {}

final class RemoveFromCartError extends RemoveFromCartState {
  final ApiErrorModel error;
  RemoveFromCartError({required this.error});
}
