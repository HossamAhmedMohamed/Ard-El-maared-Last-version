import 'package:ardualmuearid/core/api/api_error_model.dart';
import 'package:ardualmuearid/core/cache/secure_cache_storage.dart';
import 'package:ardualmuearid/core/services/service_locator.dart';
import 'package:ardualmuearid/features/user_features/auth/features/normal_login_and_register/data/models/login_models/login_model.dart';
import 'package:ardualmuearid/features/user_features/auth/features/normal_login_and_register/data/repository/login_and_register_repo.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
part 'login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  LoginCubit(this.loginAndRegisterRepo) : super(LoginInitial());
  final LoginAndRegisterRepo loginAndRegisterRepo;

  Future<void> login({required String email, required String password}) async {
    if (isClosed) return;
    emit(LoginLoading());
    final result = await loginAndRegisterRepo.login(email, password);
    if (isClosed) return;
    result.fold((error) => emit(LoginFailure(error: error)), (data) async {
      Future.wait([
        sl<SecureCacheHelper>().saveData(
          key: "accessToken",
          value: data.accessToken,
        ),
        sl<SecureCacheHelper>().saveData(key: "role", value: data.role!),
        sl<SecureCacheHelper>().saveData(
          key: "accountType",
          value: data.accountType!,
        ),
      ]);
      emit(LoginSuccess(data: data));
    });
  }
}
