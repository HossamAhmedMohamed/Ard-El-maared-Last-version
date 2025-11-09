import 'package:ardualmuearid/core/api/api_error_model.dart';
import 'package:ardualmuearid/core/cache/secure_cache_storage.dart';
import 'package:ardualmuearid/core/services/service_locator.dart';
import 'package:ardualmuearid/features/user_features/home/data/repository/home_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
part 'add_or_remove_from_wishlist_state.dart';

class AddOrRemoveFromWishlistCubit extends Cubit<AddOrRemoveFromWishlistState> {
  AddOrRemoveFromWishlistCubit(this.homeRepository) : super(AddToWishlistInitial());

  final HomeRepository homeRepository;

  Future<void> addToWishList(
    String productId,
    String type,
  ) async {
    final token = await sl<SecureCacheHelper>().getData(key: 'accessToken');
    if (isClosed) return;
    emit(AddToWishlistLoading());
    final result = await homeRepository.addToWishList(
      token: token!,
      productId: productId,
      type: type,
    );
    if (isClosed) return;
    result.fold(
      (error) => emit(AddToWishlistError(error: error , productId: productId)),
      (data) => emit(AddToWishlistLoaded(
        productId: productId
      )),
    );
  }


  Future<void> removeFromWishList(
    String productId,
    String type
  ) async {
    final token = await sl<SecureCacheHelper>().getData(key: 'accessToken');
    if (isClosed) return;
    emit(RemoveFromWishlistLoading());
    final result = await homeRepository.removeFromWishList(
      token: token!,
      productId: productId,
      type: type
    );
    if (isClosed) return;
    result.fold(
      (error) => emit(RemoveFromWishlistError(error: error , productId: productId)),
      (data) => emit(RemoveFromWishlistLoaded(productId: productId)),
    );
  }


  Future<void> checkIsInWishList(
    String productId,
    String type
  ) async {
    final token = await sl<SecureCacheHelper>().getData(key: 'accessToken');
    if (isClosed) return;
    emit(CheckIsInWishListLoading());
    final result = await homeRepository.checkIsInWishList(
      token: token!,
      productId: productId,
      type: type
    );
    if (isClosed) return;
    result.fold(
      (error) => emit(CheckIsInWishListError(error: error)),
      (data) { emit(CheckIsInWishListLoaded(isInWishlist: data));},
    );
  }
}
