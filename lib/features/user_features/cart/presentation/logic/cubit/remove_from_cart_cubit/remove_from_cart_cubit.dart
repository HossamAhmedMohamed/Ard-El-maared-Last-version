import 'package:ardualmuearid/core/api/api_error_model.dart';
import 'package:ardualmuearid/core/cache/secure_cache_storage.dart';
import 'package:ardualmuearid/core/services/service_locator.dart';
import 'package:ardualmuearid/features/user_features/cart/data/repository/cart_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'remove_from_cart_state.dart';

class RemoveFromCartCubit extends Cubit<RemoveFromCartState> {
  RemoveFromCartCubit(this.cartRepository) : super(RemoveFromCartInitial());

  final CartRepository cartRepository;

  Future<void> removeFromCart({required String productId}) async {
    final token = await sl<SecureCacheHelper>().getData(key: 'accessToken');
    if (isClosed) return;
    emit(RemoveFromCartLoading());
    final response = await cartRepository.removeFromCart(
      token: token!,
      productId: productId,
    );
    if (isClosed) return;
    response.fold(
      (l) => emit(RemoveFromCartError(error: l)),
      (r) => emit(RemoveFromCartSuccess()),
    );
  }
}
