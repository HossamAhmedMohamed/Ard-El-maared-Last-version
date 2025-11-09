import 'package:ardualmuearid/core/api/api_error_model.dart';
import 'package:ardualmuearid/core/cache/secure_cache_storage.dart';
import 'package:ardualmuearid/core/services/service_locator.dart';
import 'package:ardualmuearid/features/user_features/cart/data/repository/cart_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
part 'cart_items_total_and_count_state.dart';

class CartItemsTotalAndCountCubit extends Cubit<CartItemsTotalAndCountState> {
  CartItemsTotalAndCountCubit(this.cartRepository)
    : super(CartItemsTotalAndCountInitial());
  final CartRepository cartRepository;

  Future<void> getCartItemsTotalAndCount() async {
    final token = await sl<SecureCacheHelper>().getData(key: 'accessToken');
    if (isClosed) return;
    emit(CartItemsTotalAndCountLoading());
    final response = await cartRepository.getCartItemsTotalAndCount(
      token: token!,
    );
    if (isClosed) return;
    response.fold(
      (l) => emit(CartItemsTotalAndCountError(error: l)),
      (r) => emit(CartItemsTotalAndCountSuccess(cartItemsTotalAndCount: r)),
    );
  }
}
