import 'dart:io';

import 'package:ardualmuearid/core/api/api_error_model.dart';
import 'package:ardualmuearid/core/cache/secure_cache_storage.dart';
import 'package:ardualmuearid/core/services/service_locator.dart';
import 'package:ardualmuearid/features/user_features/profile/data/repository/profile_repository.dart';
import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:permission_handler/permission_handler.dart';
part 'upload_profile_photo_state.dart';

class UploadProfilePhotoCubit extends Cubit<UploadProfilePhotoState> {
  UploadProfilePhotoCubit(this.profileRepository)
    : super(UploadProfilePhotoInitial());
  final ProfileRepository profileRepository;
  final ImagePicker _picker = ImagePicker();

  Future<void> _requestPermissions() async {
    if (Platform.isAndroid) {
      await Permission.storage.request();
      await Permission.camera.request();
    } else if (Platform.isIOS) {
      await Permission.photos.request();
      await Permission.camera.request();
    }
  }

  Future<void> pickAndUploadProfilePhoto(ImageSource source) async {
    // PermissionStatus status;
    await _requestPermissions();
    if (await Permission.storage.isDenied && await Permission.camera.isDenied) {
        if (isClosed) return;
        emit(
        UploadProfilePhotoError(
          error: ApiErrorModel(message: 'يجب منح الإذن للوصول إلى الصور.'),
        ),
      );
         return;
    }

    // if (!status.isGranted) {
    //   if (isClosed) return;
    //   emit(
    //     UploadProfilePhotoError(
    //       error: ApiErrorModel(message: 'يجب منح الإذن للوصول إلى الصور.'),
    //     ),
    //   );
    //   return;
    // }

    final XFile? pickedFile = await _picker.pickImage(
      source: source,
      imageQuality: 80,
    );

    if (pickedFile == null) {
      return;
    }

    final File imageFile = File(pickedFile.path);

    if (isClosed) return;
    emit(UploadProfilePhotoPicked(pickedImage: imageFile));

    if (isClosed) return;
    emit(UploadProfilePhotoLoading());

    try {
      final token = await sl<SecureCacheHelper>().getData(key: 'accessToken');
      String fileName = imageFile.path.split('/').last;
      FormData data = FormData.fromMap({
        "profilePicture": await MultipartFile.fromFile(
          imageFile.path,
          filename: fileName,
        ),
      });

      final result = await profileRepository.uploadProfilePhoto(
        token: token ?? "",
        data: data,
      );

      if (isClosed) return;
      result.fold(
        (error) => emit(UploadProfilePhotoError(error: error)),
        (profile) => emit(UploadProfilePhotoLoaded()),
      );
    } catch (e) {
      if (isClosed) return;
      emit(
        UploadProfilePhotoError(
          error: ApiErrorModel(message: 'حدث خطأ غير متوقع: $e'),
        ),
      );
    }
  }
}
