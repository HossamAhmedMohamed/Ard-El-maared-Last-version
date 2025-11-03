import 'package:ardualmuearid/core/api/api_error_model.dart';
import 'package:ardualmuearid/core/cache/secure_cache_storage.dart';
import 'package:ardualmuearid/core/services/service_locator.dart';
import 'package:ardualmuearid/features/user_features/favourite/data/repository/wish_list_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'remove_from_wish_list_state.dart';

class RemoveFromWishListCubit extends Cubit<RemoveFromWishListState> {
  RemoveFromWishListCubit(this.wishListRepository) : super(RemoveFromWishListInitial());
    final WishListRepository wishListRepository;


    Future<void> removeFromWishList({required String id, required String type}) async {
    final token = await sl<SecureCacheHelper>().getData(key: 'accessToken');
    if (isClosed) return;
    emit(RemoveFromWishListLoading());
    final result = await wishListRepository.removeFromWishList(
      token: token!,
      id: id,
      type: type,
    );
    if (isClosed) return;
    result.fold(
      (error) => emit(RemoveFromWishListError(error: error)),
      (data) => emit(RemoveFromWishListSuccess()),
    );
  }
}
