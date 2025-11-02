import 'package:ardualmuearid/core/api/api_error_model.dart';
import 'package:ardualmuearid/core/cache/secure_cache_storage.dart';
import 'package:ardualmuearid/core/services/service_locator.dart';
import 'package:ardualmuearid/features/user_features/categories/data/models/sub_categories_model/sub_categories_model.dart';
import 'package:ardualmuearid/features/user_features/categories/data/repository/categories_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
part 'sub_categories_state.dart';

class SubCategoriesCubit extends Cubit<SubCategoriesState> {
  SubCategoriesCubit(this.categoriesRepository) : super(SubCategoriesInitial());
  final CategoriesRepository categoriesRepository;

  Future<void> getSubCategoriesByCategoryId({
   
    required String id,
  }) async {
    final token = await sl<SecureCacheHelper>().getData(key: 'accessToken');
    if (isClosed) return;
    emit(SubCategoriesLoading());
    final response = await categoriesRepository.getSubCategoriesByCategoryId(
      token: token!,
      id: id,
    );
    if (isClosed) return;
    response.fold(
      (error) => emit(SubCategoriesError(error: error)),
      (subCategories) =>
          emit(SubCategoriesLoaded(subCategoriesList: subCategories)),
    );
  }
}
