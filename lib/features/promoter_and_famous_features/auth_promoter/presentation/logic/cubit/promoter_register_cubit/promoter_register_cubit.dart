import 'package:ardualmuearid/core/api/api_error_model.dart';
import 'package:ardualmuearid/features/promoter_and_famous_features/auth_promoter/data/models/promoter_register_response_model/promoter_register_response_model.dart';
import 'package:ardualmuearid/features/promoter_and_famous_features/auth_promoter/data/repository/auth_promoter_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'promoter_register_state.dart';

class PromoterRegisterCubit extends Cubit<PromoterRegisterState> {
  PromoterRegisterCubit(this.authPromoterRepository)
    : super(PromoterRegisterInitial());
  final AuthPromoterRepository authPromoterRepository;

  Future<void> registerPromoter({
    required final String fullName,
    required final String email,
    required final String phone,
    required final String password,
    required final String confirmPassword,
    required final String countryCode,
    required final String cityCode,
    required final String instagramHandle,
    required final String tiktokHandle,
    required final String facebookHandle,
  }) async {
    if (isClosed) return;
    emit(PromoterRegisterLoading());
    final result = await authPromoterRepository.registerPromoter(
      fullName: fullName,
      email: email,
      phone: phone,
      password: password,
      confirmPassword: confirmPassword,
      countryCode: countryCode,
      cityCode: cityCode,
      instagramHandle: instagramHandle,
      tiktokHandle: tiktokHandle,
      facebookHandle: facebookHandle,
    );
    if (isClosed) return;
    result.fold(
      (error) => emit(PromoterRegisterError(error)),
      (data) => emit(PromoterRegisterSuccess(data)),
    );
  }
}
