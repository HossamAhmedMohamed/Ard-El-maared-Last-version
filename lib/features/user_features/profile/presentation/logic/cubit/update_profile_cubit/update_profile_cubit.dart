import 'dart:io';

import 'package:ardualmuearid/core/api/api_error_model.dart';
import 'package:ardualmuearid/core/cache/secure_cache_storage.dart';
import 'package:ardualmuearid/core/services/service_locator.dart';
import 'package:ardualmuearid/features/user_features/profile/data/repository/profile_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'update_profile_state.dart';

class UpdateProfileCubit extends Cubit<UpdateProfileState> {
  UpdateProfileCubit(this.profileRepository) : super(UpdateProfileInitial());
  final ProfileRepository profileRepository;

  Future<void> updateProfile(Map<String, dynamic> data) async {
    final token = await sl<SecureCacheHelper>().getData(key: 'accessToken');
    if (isClosed) return;
    emit(UpdateProfileLoading());
    final result = await profileRepository.updateProfile(
      token: token ?? "",
      data: data,
    );
    if (isClosed) return;
    result.fold(
      (error) => emit(UpdateProfileError(error: error)),
      (profile) => emit(UpdateProfileLoaded()),
    );
  }
}
