import 'package:ardualmuearid/core/api/api_error_model.dart';
import 'package:ardualmuearid/core/cache/secure_cache_storage.dart';
import 'package:ardualmuearid/core/services/service_locator.dart';
import 'package:ardualmuearid/features/user_features/profile/data/models/profile_response_model/profile_response_model.dart';
import 'package:ardualmuearid/features/user_features/profile/data/repository/profile_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'get_profile_state.dart';

class GetProfileCubit extends Cubit<GetProfileState> {
  GetProfileCubit(this.profileRepository) : super(GetProfileInitial());
  final ProfileRepository profileRepository;

  Future<void> getMyProfile() async {
    final token = await sl<SecureCacheHelper>().getData(key: 'accessToken');
    if (isClosed) return;
    emit(GetProfileLoading());
    final result = await profileRepository.getMyProfile(token: token ?? "");
    if (isClosed) return;
    result.fold(
      (error) => emit(GetProfileError(error: error)),
      (profile) => emit(GetProfileLoaded(profile: profile)),
    );
  }
}
