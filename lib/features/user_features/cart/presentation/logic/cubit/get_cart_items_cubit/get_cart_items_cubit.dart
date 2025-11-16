import 'package:ardualmuearid/core/api/api_error_model.dart';
import 'package:ardualmuearid/core/cache/secure_cache_storage.dart';
import 'package:ardualmuearid/core/services/service_locator.dart';
import 'package:ardualmuearid/features/user_features/cart/data/models/cart_models/cart_response_model.dart';
import 'package:ardualmuearid/features/user_features/cart/data/repository/cart_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
part 'get_cart_items_state.dart';

class GetCartItemsCubit extends Cubit<GetCartItemsState> {
  GetCartItemsCubit(this.cartRepository) : super(GetCartItemsInitial());
  final CartRepository cartRepository;


  Future<void> getCartItems() async {
    final token = await sl<SecureCacheHelper>().getData(key: 'accessToken');
    if (isClosed) return;
    emit(GetCartItemsLoading());
    final response = await cartRepository.getCartItems(token: token ?? "");
    if (isClosed) return;
    response.fold(
      (l) => emit(GetCartItemsError(error: l)),
      (r) => emit(GetCartItemsSuccess(cartItems: r)),
    );
  }
}
