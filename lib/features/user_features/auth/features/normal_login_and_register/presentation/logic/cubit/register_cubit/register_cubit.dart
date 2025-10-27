import 'package:ardualmuearid/core/api/api_error_model.dart';
import 'package:ardualmuearid/features/user_features/auth/features/normal_login_and_register/data/repository/login_and_register_repo.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
part 'register_state.dart';

class RegisterCubit extends Cubit<RegisterState> {
  RegisterCubit(this.loginAndRegisterRepo) : super(RegisterInitial());
  final LoginAndRegisterRepo loginAndRegisterRepo;

  Future<void> register({
    required String username,
    required String email,
    required String phone,
    required String password,
    required String confirmPassword,
  }) async {
    if (isClosed) return;
    emit(RegisterLoading());
    final result = await loginAndRegisterRepo.register(
      username,
      email,
      phone,
      password,
      confirmPassword,
    );
    if (isClosed) return;
    result.fold(
      (error) => emit(RegisterFailure(error: error)),
      (data) => emit(RegisterSuccess(data: data)),
    );
  }
}
