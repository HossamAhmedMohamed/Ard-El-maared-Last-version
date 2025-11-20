part of 'get_auctions_cubit.dart';

sealed class GetAuctionsState {}

final class GetAuctionsInitial extends GetAuctionsState {}

final class GetAuctionsLoading extends GetAuctionsState {}

final class GetAuctionsSuccess extends GetAuctionsState {
  final List<GetAuctionModel> auctions;
  GetAuctionsSuccess({required this.auctions});
}

final class GetAuctionsError extends GetAuctionsState {
  final ApiErrorModel error;
  GetAuctionsError({required this.error});
}
