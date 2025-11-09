import 'package:ardualmuearid/core/api/api_error_model.dart';
import 'package:ardualmuearid/core/cache/secure_cache_storage.dart';
import 'package:ardualmuearid/core/services/service_locator.dart';
import 'package:ardualmuearid/features/user_features/cart/data/repository/cart_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'add_to_cart_state.dart';

class AddToCartCubit extends Cubit<AddToCartState> {
  AddToCartCubit(this.cartRepository) : super(AddToCartInitial());
  final CartRepository cartRepository;

  Future<void> addToCart({
    required String productId,
    required int quantity,
    List<String?>? variationsId,
  }) async {
    final token = await sl<SecureCacheHelper>().getData(key: 'accessToken');
    if (isClosed) return;
    emit(AddToCartLoading(productId: productId));
    final response = await cartRepository.addToCart(
      token: token!,
      productId: productId,
      quantity: quantity,
      variationsId: variationsId,
    );
    if (isClosed) return;
    response.fold(
      (l) => emit(AddToCartError(error: l)),
      (r) => emit(AddToCartSuccess(productId: productId)),
    );
  }
}
