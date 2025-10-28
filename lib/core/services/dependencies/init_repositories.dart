import 'package:ardualmuearid/core/services/service_locator.dart';
import 'package:ardualmuearid/features/user_features/auth/features/forget_password/data/repository/forget_password_user_repo.dart';
import 'package:ardualmuearid/features/user_features/auth/features/normal_login_and_register/data/repository/login_and_register_repo.dart';

Future<void> initRepositories() async {
  sl.registerLazySingleton<LoginAndRegisterRepo>(
    () => LoginAndRegisterRepo(remoteDataSource: sl()),
  );

  sl.registerLazySingleton<ForgetPasswordUserRepository>(
    () => ForgetPasswordUserRepository(remoteDataSource: sl()),
  );
}
