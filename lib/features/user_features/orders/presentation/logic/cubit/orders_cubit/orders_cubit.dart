import 'package:ardualmuearid/core/api/api_error_model.dart';
import 'package:ardualmuearid/core/cache/secure_cache_storage.dart';
import 'package:ardualmuearid/core/services/service_locator.dart';
import 'package:ardualmuearid/features/user_features/orders/data/models/orders_response_model/order_response_model.dart';
import 'package:ardualmuearid/features/user_features/orders/data/repository/orders_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
part 'orders_state.dart';

class OrdersCubit extends Cubit<OrdersState> {
  OrdersCubit(this.ordersRepository) : super(OrdersInitial());
  final OrdersRepository ordersRepository;

  Future<void> getAllOrders() async {
    final token = await sl<SecureCacheHelper>().getData(key: 'accessToken');
    if (isClosed) return;
    emit(OrdersLoading());
    final response = await ordersRepository.getAllOrders(token: token ?? "");
    if (isClosed) return;
    response.fold(
      (error) => emit(OrdersError(error)),
      (orders) => emit(OrdersLoaded(orders)),
    );
  }
}
