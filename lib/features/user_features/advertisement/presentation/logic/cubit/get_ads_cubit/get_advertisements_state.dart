part of 'get_advertisements_cubit.dart';

sealed class GetAdvertisementsState {}

final class GetAdvertisementsInitial extends GetAdvertisementsState {}

final class GetAdvertisementsLoading extends GetAdvertisementsState {}

final class GetAdvertisementsSuccess extends GetAdvertisementsState {
  final List<AdvertisementsModel> advertisementsModelList;
  GetAdvertisementsSuccess({required this.advertisementsModelList});
}

final class GetAdvertisementsError extends GetAdvertisementsState {
  final ApiErrorModel error;
  GetAdvertisementsError({required this.error});
}
