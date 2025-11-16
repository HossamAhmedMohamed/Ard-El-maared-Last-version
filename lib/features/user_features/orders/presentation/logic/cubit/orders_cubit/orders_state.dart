part of 'orders_cubit.dart';

sealed class OrdersState {}

final class OrdersInitial extends OrdersState {}


final class OrdersLoading extends OrdersState {}

final class OrdersLoaded extends OrdersState {
  final List<OrdersResponseModel> ordersList;
  OrdersLoaded(this.ordersList);
}

final class OrdersError extends OrdersState {
  final ApiErrorModel error;
  OrdersError(this.error);
}
