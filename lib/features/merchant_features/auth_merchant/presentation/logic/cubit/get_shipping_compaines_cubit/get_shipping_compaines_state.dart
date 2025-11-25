part of 'get_shipping_compaines_cubit.dart';

sealed class GetShippingCompainesState {}

final class GetShippingCompainesInitial extends GetShippingCompainesState {}

final class GetShippingCompainesLoading extends GetShippingCompainesState {}

final class GetShippingCompainesLoaded extends GetShippingCompainesState {
  final List<GetAllShippingCompainesResponseModel> shippingCompainesList;
  GetShippingCompainesLoaded(this.shippingCompainesList);
}

final class GetShippingCompainesError extends GetShippingCompainesState {
  final ApiErrorModel error;
  GetShippingCompainesError(this.error);
}
