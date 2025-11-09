import 'package:ardualmuearid/core/api/api_error_model.dart';
import 'package:ardualmuearid/core/cache/secure_cache_storage.dart';
import 'package:ardualmuearid/core/services/service_locator.dart';
import 'package:ardualmuearid/features/user_features/cart/data/repository/cart_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
part 'update_cart_quantity_state.dart';

class UpdateCartQuantityCubit extends Cubit<UpdateCartQuantityState> {
  UpdateCartQuantityCubit(this.cartRepository)
    : super(UpdateCartQuantityInitial());
  final CartRepository cartRepository;

  Future<void> updateCartQuantity({
 
    required String productId,
    required int quantity,
  }) async {
    final token = await sl<SecureCacheHelper>().getData(key: 'accessToken');
    if (isClosed) return;
    emit(UpdateCartQuantityLoading(
      productId: productId,
    ));
    final result = await cartRepository.updateCartQuantity(
      token: token!,
      productId: productId,
      quantity: quantity,
    );
    result.fold(
      (error) => emit(UpdateCartQuantityError(error: error , productId: productId)),
      (data) => emit(UpdateCartQuantitySuccess(
        productId: productId,
        newQuantity: quantity,
      )),
    );
  }
}
