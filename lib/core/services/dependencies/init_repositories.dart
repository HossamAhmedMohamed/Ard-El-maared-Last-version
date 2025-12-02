import 'package:ardualmuearid/core/services/service_locator.dart';
import 'package:ardualmuearid/features/merchant_features/auth_merchant/data/repository/merchant_auth_repo.dart';
import 'package:ardualmuearid/features/merchant_features/products_merchant/data/repository/product_merchant_repository.dart';
import 'package:ardualmuearid/features/promoter_and_famous_features/auth_promoter/data/repository/auth_promoter_repository.dart';
import 'package:ardualmuearid/features/promoter_and_famous_features/tarweeg_promoter/data/repository/tarweej_promoter_repository.dart';
import 'package:ardualmuearid/features/user_features/advertisement/data/repository/advertisements_repository.dart';
import 'package:ardualmuearid/features/user_features/auctions/data/repository/auctions_repository.dart';
import 'package:ardualmuearid/features/user_features/auth/features/forget_password/data/repository/forget_password_user_repo.dart';
import 'package:ardualmuearid/features/user_features/auth/features/normal_login_and_register/data/repository/login_and_register_repo.dart';
import 'package:ardualmuearid/features/user_features/cart/data/repository/cart_repository.dart';
import 'package:ardualmuearid/features/user_features/categories/data/repository/categories_repository.dart';
import 'package:ardualmuearid/features/user_features/competitions/data/repository/competitions_repository.dart';
import 'package:ardualmuearid/features/user_features/favourite/data/repository/wish_list_repository.dart';
import 'package:ardualmuearid/features/user_features/home/data/repository/home_repository.dart';
import 'package:ardualmuearid/features/user_features/orders/data/repository/orders_repository.dart';
import 'package:ardualmuearid/features/user_features/profile/data/repository/profile_repository.dart';
import 'package:ardualmuearid/features/user_features/searching/data/repository/search_repository.dart';

Future<void> initRepositories() async {
  sl.registerLazySingleton<LoginAndRegisterRepo>(
    () => LoginAndRegisterRepo(remoteDataSource: sl()),
  );

  sl.registerLazySingleton<ForgetPasswordUserRepository>(
    () => ForgetPasswordUserRepository(remoteDataSource: sl()),
  );

  sl.registerLazySingleton<HomeRepository>(
    () => HomeRepository(remoteDataSource: sl()),
  );

  sl.registerLazySingleton<CategoriesRepository>(
    () => CategoriesRepository(remoteDataSource: sl()),
  );

  sl.registerLazySingleton<CartRepository>(
    () => CartRepository(remoteDataSource: sl()),
  );

  sl.registerLazySingleton<WishListRepository>(
    () => WishListRepository(remoteDataSource: sl()),
  );

  sl.registerLazySingleton<AuthPromoterRepository>(
    () => AuthPromoterRepository(remoteDataSource: sl()),
  );

  sl.registerLazySingleton<TarweejPromoterRepository>(
    () => TarweejPromoterRepository(remoteDataSource: sl()),
  );

  sl.registerLazySingleton<SearchRepository>(
    () => SearchRepository(remoteDataSource: sl()),
  );

  sl.registerLazySingleton<OrdersRepository>(
    () => OrdersRepository(remoteDataSource: sl()),
  );

  sl.registerLazySingleton<ProfileRepository>(
    () => ProfileRepository(remoteDataSource: sl()),
  );

  sl.registerLazySingleton<CompetitionsRepository>(
    () => CompetitionsRepository(remoteDataSource: sl()),
  );

  sl.registerLazySingleton<AdvertisementsRepository>(
    () => AdvertisementsRepository(remoteDataSource: sl()),
  );

  sl.registerLazySingleton<AuctionsRepository>(
    () => AuctionsRepository(remotedataSource: sl()),
  );

    sl.registerLazySingleton<MerchantAuthRepo>(
    () => MerchantAuthRepo(remoteDataSource: sl()),
  );

    sl.registerLazySingleton<ProductMerchantRepository>(
    () => ProductMerchantRepository(remoteDataSource: sl()),
  );
}
