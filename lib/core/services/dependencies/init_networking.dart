import 'package:ardualmuearid/core/api/api_consumer.dart';
import 'package:ardualmuearid/core/api/dio_consumer.dart';
import 'package:ardualmuearid/core/services/service_locator.dart';
import 'package:ardualmuearid/features/merchant_features/auth_merchant/data/data_source/merchant_auth_somte_data_source.dart';
import 'package:ardualmuearid/features/merchant_features/products_merchant/data/data_source/products_merchant_remote_data_source.dart';
import 'package:ardualmuearid/features/promoter_and_famous_features/auth_promoter/data/data_source/auth_promote_remote_data_source.dart';
import 'package:ardualmuearid/features/promoter_and_famous_features/tarweeg_promoter/data/data_source/tarweeg_promoter_remote_data_source.dart';
import 'package:ardualmuearid/features/user_features/advertisement/data/data_source/remote_data_source.dart';
import 'package:ardualmuearid/features/user_features/auctions/data/data_source/remote_data_source.dart';
import 'package:ardualmuearid/features/user_features/auth/features/forget_password/data/data_source/forget_password_user_remote_data_source.dart';
import 'package:ardualmuearid/features/user_features/auth/features/normal_login_and_register/data/data_source/login_and_register_remote_data_source.dart';
import 'package:ardualmuearid/features/user_features/cart/data/data_source/cart_remote_data_source.dart';
import 'package:ardualmuearid/features/user_features/categories/data/data_source/categories_remote_data_source.dart';
import 'package:ardualmuearid/features/user_features/competitions/data/data_source/remote_data_source.dart';
import 'package:ardualmuearid/features/user_features/favourite/data/data_source/wish_list_remote_data_source.dart';
import 'package:ardualmuearid/features/user_features/home/data/data_source/home_remote_data_source.dart';
import 'package:ardualmuearid/features/user_features/orders/data/data_source/orders_remote_data_source.dart';
import 'package:ardualmuearid/features/user_features/profile/data/remote_data_source/remote_data_source.dart';
import 'package:ardualmuearid/features/user_features/searching/data/data_source/search_remote_data_source.dart';

Future<void> initNetworking() async {
  sl.registerSingleton<ApiConsumer>(DioConsumer(dio: sl()));

  sl.registerLazySingleton<LoginAndRegisterRemoteDataSource>(
    () => LoginAndRegisterRemoteDataSource(apiConsumer: sl()),
  );

  sl.registerLazySingleton<ForgetPasswordUserRemoteDataSource>(
    () => ForgetPasswordUserRemoteDataSource(apiConsumer: sl()),
  );

  sl.registerLazySingleton<HomeRemoteDataSource>(
    () => HomeRemoteDataSource(apiConsumer: sl()),
  );

    sl.registerLazySingleton<CategoriesRemoteDataSource>(
    () => CategoriesRemoteDataSource(apiConsumer: sl()),
  );

    sl.registerLazySingleton<CartRemoteDataSource>(
    () => CartRemoteDataSource(apiConsumer: sl()),
  );


    sl.registerLazySingleton<WishListRemoteDataSource>(
    () => WishListRemoteDataSource(apiConsumer: sl()),
  );

    sl.registerLazySingleton<AuthPromoteRemoteDataSource>(
    () => AuthPromoteRemoteDataSource(apiConsumer: sl()),
  );

  sl.registerLazySingleton<TarweegPromoterRemoteDataSource>(
    () => TarweegPromoterRemoteDataSource(apiConsumer: sl()),
  );

    sl.registerLazySingleton<SearchRemoteDataSource>(
    () => SearchRemoteDataSource(apiConsumer: sl()),
  );

    sl.registerLazySingleton<OrdersRemoteDataSource>(
    () => OrdersRemoteDataSource(apiConsumer: sl()),
  );

    sl.registerLazySingleton<ProfileRemoteDataSource>(
    () => ProfileRemoteDataSource(apiConsumer: sl()),
  );

    sl.registerLazySingleton<CompetitionsRemoteDataSource>(
    () => CompetitionsRemoteDataSource(apiConsumer: sl()),
  );

    sl.registerLazySingleton<AdvertisementsRemoteDataSource>(
    () => AdvertisementsRemoteDataSource(apiConsumer: sl()),
  );

    sl.registerLazySingleton<AuctionsRemotedataSource>(
    () => AuctionsRemotedataSource(apiConsumer: sl()),
  );

  sl.registerLazySingleton<MerchantAuthSomteDataSource>(
    () => MerchantAuthSomteDataSource(apiConsumer: sl()),
  );

  sl.registerLazySingleton<ProductsMerchantRemoteDataSource>(
    () => ProductsMerchantRemoteDataSource(apiConsumer: sl()),
  );
}
