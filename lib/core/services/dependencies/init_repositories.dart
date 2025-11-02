import 'package:ardualmuearid/core/services/service_locator.dart';
import 'package:ardualmuearid/features/user_features/auth/features/forget_password/data/repository/forget_password_user_repo.dart';
import 'package:ardualmuearid/features/user_features/auth/features/normal_login_and_register/data/repository/login_and_register_repo.dart';
import 'package:ardualmuearid/features/user_features/categories/data/repository/categories_repository.dart';
import 'package:ardualmuearid/features/user_features/home/data/repository/home_repository.dart';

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
}
