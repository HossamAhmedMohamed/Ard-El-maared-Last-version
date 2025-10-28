import 'package:ardualmuearid/core/api/api_error_model.dart';
import 'package:ardualmuearid/core/cache/secure_cache_storage.dart';
import 'package:ardualmuearid/core/services/service_locator.dart';
import 'package:ardualmuearid/features/user_features/auth/features/forget_password/data/repository/forget_password_user_repo.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
part 'reset_password_state.dart';

class ResetPasswordCubit extends Cubit<ResetPasswordState> {
  ResetPasswordCubit(this.forgetPasswordUserRepository) : super(ResetPasswordInitial());
  final ForgetPasswordUserRepository forgetPasswordUserRepository;

  Future<void> resetPassword({
    required String newPassword,
    required String confirmPassword,
  }) async {
    final email = await sl<SecureCacheHelper>().getData(key: 'email');
    if (isClosed) return;
    emit(ResetPasswordLoading());
    final result = await forgetPasswordUserRepository.resetPassword(
      email: email!,
      newPassword: newPassword,
      confirmPassword: confirmPassword,
    );
    if (isClosed) return;
    result.fold(
      (error) => emit(ResetPasswordFailure(error: error)),
      (message) => emit(ResetPasswordSuccess(message: message)),
    );
  }
}
