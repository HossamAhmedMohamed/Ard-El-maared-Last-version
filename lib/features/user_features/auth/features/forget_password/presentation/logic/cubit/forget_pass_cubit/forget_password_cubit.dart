import 'package:ardualmuearid/core/api/api_error_model.dart';
import 'package:ardualmuearid/core/cache/secure_cache_storage.dart';
import 'package:ardualmuearid/core/services/service_locator.dart';
import 'package:ardualmuearid/features/user_features/auth/features/forget_password/data/repository/forget_password_user_repo.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
part 'forget_password_state.dart';

class ForgetPasswordCubit extends Cubit<ForgetPasswordState> {
  ForgetPasswordCubit(this.forgetPasswordUserRepository)
    : super(ForgetPasswordInitial());
  final ForgetPasswordUserRepository forgetPasswordUserRepository;

  Future<void> sendForgetPasswordEmail({required String email}) async {
    if (isClosed) return;
    emit(ForgetPasswordLoading());
    final result = await forgetPasswordUserRepository.sendForgetPasswordEmail(
      email: email,
    );
    if (isClosed) return;
    result.fold((error) => emit(ForgetPasswordFailure(error: error)),
     (  message,) async{
      await sl<SecureCacheHelper>().saveData(key: 'email', value: email);
      emit(ForgetPasswordSuccess(message: message));
    });
  }
}
