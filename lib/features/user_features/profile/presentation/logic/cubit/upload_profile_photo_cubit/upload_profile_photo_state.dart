part of 'upload_profile_photo_cubit.dart';



sealed class UploadProfilePhotoState {}

final class UploadProfilePhotoInitial extends UploadProfilePhotoState {}

final class UploadProfilePhotoLoading extends UploadProfilePhotoState {}

final class UploadProfilePhotoLoaded extends UploadProfilePhotoState {}

final class UploadProfilePhotoPicked extends UploadProfilePhotoState {
  final File pickedImage;
  UploadProfilePhotoPicked({required this.pickedImage});
}

final class UploadProfilePhotoError extends UploadProfilePhotoState {
  final ApiErrorModel error;
  UploadProfilePhotoError({required this.error});
}
