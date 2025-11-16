import 'package:ardualmuearid/core/api/api_error_model.dart';
import 'package:ardualmuearid/core/cache/secure_cache_storage.dart';
import 'package:ardualmuearid/core/services/service_locator.dart';
import 'package:ardualmuearid/features/user_features/cart/data/models/cart_models/cart_response_model.dart';
import 'package:ardualmuearid/features/user_features/cart/data/repository/cart_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
part 'create_order_state.dart';

class CreateOrderCubit extends Cubit<CreateOrderState> {
  CreateOrderCubit(this.cartRepository) : super(CreateOrderInitial());
  final CartRepository cartRepository;

  Future<void> createOrder({
    required String fullName,
    required String phoneNumber,
    required String email,
    required String addressLine1,
    required String addressLine2,
    required String city,
    required String state,
    required String country,
    required String postalCode,
    required List<CartResponseModel> items,
  }) async {
    final token = await sl<SecureCacheHelper>().getData(key: 'accessToken');
    if (isClosed) return;
    emit(CreateOrderLoading());
    final result = await cartRepository.createOrder(
      token: token ?? "",
      fullName: fullName,
      phoneNumber: phoneNumber,
      email: email,
      addressLine1: addressLine1,
      addressLine2: addressLine2,
      city: city,
      state: state,
      country: country,
      postalCode: postalCode,
      items: items,
    );
    if (isClosed) return;
    result.fold(
      (error) => emit(CreateOrderError(error: error)),
      (data) => emit(CreateOrderSuccess()),
    );
  }
}
