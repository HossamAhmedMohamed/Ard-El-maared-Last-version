import 'package:ardualmuearid/core/api/api_error_model.dart';
import 'package:ardualmuearid/core/cache/secure_cache_storage.dart';
import 'package:ardualmuearid/core/services/service_locator.dart';
import 'package:ardualmuearid/features/user_features/favourite/data/models/wishlist_response_model.dart';
import 'package:ardualmuearid/features/user_features/favourite/data/repository/wish_list_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
part 'get_wish_list_state.dart';

class GetWishListCubit extends Cubit<GetWishListState> {
  GetWishListCubit(this.wishListRepository) : super(GetWishListInitial());
  final WishListRepository wishListRepository;

  Future<void> getWishList({required String type}) async {
    final token = await sl<SecureCacheHelper>().getData(key: 'accessToken');
    if (isClosed) return;
    emit(GetWishListLoading());
    final result = await wishListRepository.getWishList(
      token: token ?? "",
      type: type,
    );
    if (isClosed) return;
    result.fold(
      (error) => emit(GetWishListError(error: error)),
      (data) => emit(GetWishListSuccess(wishListItems: data)),
    );
  }


  
}
