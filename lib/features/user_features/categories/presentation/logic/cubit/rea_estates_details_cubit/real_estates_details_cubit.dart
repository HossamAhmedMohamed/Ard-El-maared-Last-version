import 'package:ardualmuearid/core/api/api_error_model.dart';
import 'package:ardualmuearid/core/cache/secure_cache_storage.dart';
import 'package:ardualmuearid/core/services/service_locator.dart';
import 'package:ardualmuearid/features/user_features/categories/data/models/estates_details_model/real_estate_details_model.dart';
import 'package:ardualmuearid/features/user_features/categories/data/repository/categories_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
part 'real_estates_details_state.dart';

class RealEstatesDetailsCubit extends Cubit<RealEstatesDetailsState> {
  RealEstatesDetailsCubit(this.categoriesRepository)
    : super(RealEstatesDetailsInitial());
  final CategoriesRepository categoriesRepository;

  Future<void> getRealEstateDetails({required String id}) async {
    final token = await sl<SecureCacheHelper>().getData(key: 'accessToken');
    if (isClosed) return;
    emit(RealEstatesDetailsLoading());
    final result = await categoriesRepository.getSingleRealEstate(
      token: token ?? "",
      id: id,
    );
    if (isClosed) return;
    result.fold(
      (error) => emit(RealEstatesDetailsError(error: error)),
      (realEstate) =>
          emit(RealEstatesDetailsLoaded(realEstateDetailsItem: realEstate)),
    );
  }
}
