import 'package:ardualmuearid/core/api/api_error_model.dart';
import 'package:ardualmuearid/core/cache/secure_cache_storage.dart';
import 'package:ardualmuearid/core/services/service_locator.dart';
import 'package:ardualmuearid/features/user_features/home/data/models/products_response_model/product_response_model.dart';
import 'package:ardualmuearid/features/user_features/home/data/repository/home_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'product_by_id_state.dart';

class ProductByIdCubit extends Cubit<ProductByIdState> {
  ProductByIdCubit(this.homeRepository) : super(ProductByIdInitial());

  final HomeRepository homeRepository;

  Future<void> getProductById(String id) async {
    final token = await sl<SecureCacheHelper>().getData(key: 'accessToken');
    if (isClosed) return;
    emit(ProductByIdLoading());
    final result = await homeRepository.getProductById(token: token ?? "", id: id);
    if (isClosed) return;
    result.fold(
      (error) => emit(ProductByIdError(error: error)),
      (data) => emit(ProductByIdLoaded(productResponseModel: data)),
    );
  }
}
