import 'package:ardualmuearid/core/api/api_error_model.dart';
import 'package:ardualmuearid/core/cache/secure_cache_storage.dart';
import 'package:ardualmuearid/core/services/service_locator.dart';
import 'package:ardualmuearid/features/user_features/auth/features/forget_password/data/repository/forget_password_user_repo.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
part 'verify_code_state.dart';

class VerifyCodeCubit extends Cubit<VerifyCodeState> {
  VerifyCodeCubit(this.forgetPasswordUserRepository)
    : super(VerifyCodeInitial());
  final ForgetPasswordUserRepository forgetPasswordUserRepository;

  Future<void> verifyCode({ required String code}) async {
    final email = await sl<SecureCacheHelper>().getData(key: 'email');
    if (isClosed) return;
    emit(VerifyCodeLoading());
    final result = await forgetPasswordUserRepository.verifyCode(
      email: email!,
      code: code,
    );
    if (isClosed) return;
    result.fold(
      (error) => emit(VerifyCodeFailure(error: error)),
      (message) => emit(VerifyCodeSuccess(message: message)),
    );
  }

  Future<void> resendCode() async {
    final email = await sl<SecureCacheHelper>().getData(key: 'email');
      await forgetPasswordUserRepository.sendForgetPasswordEmail(
      email: email!,
    );
   
  }
}
