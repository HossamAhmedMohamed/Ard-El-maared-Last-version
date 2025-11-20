import 'package:ardualmuearid/core/api/api_error_model.dart';
import 'package:ardualmuearid/core/cache/secure_cache_storage.dart';
import 'package:ardualmuearid/core/services/service_locator.dart';
import 'package:ardualmuearid/features/user_features/advertisement/data/repository/advertisements_repository.dart';
import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'add_ad_state.dart';

class AddAdCubit extends Cubit<AddAdState> {
  AddAdCubit(this.advertisementsRepository) : super(AddAdInitial());
  final AdvertisementsRepository advertisementsRepository;

  Future<void> addAd({required FormData data}) async {
    final token = await sl<SecureCacheHelper>().getData(key: "accessToken");
    if (isClosed) return;
    emit(AddAdLoading());
    final response = await advertisementsRepository.addAd(
      token: token ?? "",
      data: data,
    );
    response.fold(
      (error) => emit(AddAdError(error)),
      (data) => emit(AddAdSuccess()),
    );
  }
}
