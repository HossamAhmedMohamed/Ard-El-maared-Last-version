import 'package:ardualmuearid/core/api/api_error_model.dart';
import 'package:ardualmuearid/core/cache/secure_cache_storage.dart';
import 'package:ardualmuearid/core/services/service_locator.dart';
import 'package:ardualmuearid/features/user_features/home/data/models/brands_home/brands_home_model.dart';
import 'package:ardualmuearid/features/user_features/home/data/repository/home_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
part 'home_brands_state.dart';

class HomeBrandsCubit extends Cubit<HomeBrandsState> {
  HomeBrandsCubit(this.homeBrandsRepository) : super(HomeBrandsInitial());
  final HomeRepository homeBrandsRepository;

  Future<void> fetchAllBrands() async {
    final token = await sl<SecureCacheHelper>().getData(key: 'accessToken');
    if (isClosed) return;
    emit(HomeBrandsLoading());
    final result = await homeBrandsRepository.getAllBrands(token: token ?? "");
    if (isClosed) return;
    result.fold(
      (error) {
        emit(HomeBrandsError(error: error));
      },
      (brands) {
        emit(HomeBrandsLoaded(brands: brands));
      },
    );
  }
}
