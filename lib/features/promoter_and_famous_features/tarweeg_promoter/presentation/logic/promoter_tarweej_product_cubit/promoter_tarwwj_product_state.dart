part of 'promoter_tarwwj_product_cubit.dart';

sealed class PromoterTarwwjProductState {}

final class PromoterTarwwjProductInitial extends PromoterTarwwjProductState {}


final class PromoterTarwwjProductLoading extends PromoterTarwwjProductState {}


final class PromoterTarwwjProductSuccess extends PromoterTarwwjProductState {
  final TarweejPromoterEarningModel tarweejPromoterEarningModel;
  PromoterTarwwjProductSuccess(this.tarweejPromoterEarningModel);
}

final class PromoterTarwwjProductError extends PromoterTarwwjProductState {
  final ApiErrorModel error;
  PromoterTarwwjProductError(this.error);
}
