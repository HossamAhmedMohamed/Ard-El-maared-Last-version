import 'dart:io';

import 'package:ardualmuearid/config/widgets/custom_cached_network_image.dart';
import 'package:ardualmuearid/config/widgets/custom_elevated_button_without_gradient.dart';
import 'package:ardualmuearid/config/widgets/custom_sliver_app_bar.dart';
import 'package:ardualmuearid/config/widgets/custom_text_form_field.dart';
import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_images.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/features/user_features/profile/presentation/logic/cubit/get_profile_cubit/get_profile_cubit.dart';
import 'package:ardualmuearid/features/user_features/profile/presentation/logic/cubit/update_profile_cubit/update_profile_cubit.dart';
import 'package:ardualmuearid/features/user_features/profile/presentation/logic/cubit/upload_profile_photo_cubit/upload_profile_photo_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';

class EditPersonalInformationScreen extends StatefulWidget {
  const EditPersonalInformationScreen({
    super.key,
    required this.fullName,
    required this.phone,
    required this.email,
    required this.photo,
  });
  final String? photo;
  final String fullName;
  final String phone;
  final String email;
  @override
  State<EditPersonalInformationScreen> createState() =>
      _EditPersonalInformationScreenState();
}

class _EditPersonalInformationScreenState
    extends State<EditPersonalInformationScreen> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  // final TextEditingController emailController = TextEditingController();

  late String currentFullName;
  late String currentPhone;
  // late String currentEmail;
  late String currentPhoto;

  @override
  void initState() {
    currentFullName = widget.fullName;
    currentPhone = widget.phone;
    // currentEmail = widget.email;
    currentPhoto = widget.photo ?? "";

    nameController.text = currentFullName;
    phoneController.text = currentPhone;
    // emailController.text = currentEmail;
    super.initState();
  }

  bool isEnabled = false;

  File? _newlyPickedImageFile;

  void _showImageSourceDialog(BuildContext context) {
  final cubit = context.read<UploadProfilePhotoCubit>(); 
  showDialog(
    context: context,
    builder: (BuildContext dialogContext) {
      return BlocProvider.value(
        value: cubit,
        child: Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20.0),
          ),
          elevation: 5,
          backgroundColor: Colors.white,
          child: _buildDialogContent(dialogContext, cubit), 
        ),
      );
    },
  );
}

Widget _buildDialogContent(BuildContext context, UploadProfilePhotoCubit cubit) {    
  return Container(
    padding: const EdgeInsets.all(24.0),
    child: Column(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        Text(
          'اختر مصدر الصورة',
          style: AppStyle.styleBold16(context)
              .copyWith(color: const Color(0xFF3F3D56), fontFamily: "Almarai"),
        ),
        SizedBox(height: 50.h),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: <Widget>[
            GestureDetector(
              onTap: () {
                GoRouter.of(context).pop();
                cubit.pickAndUploadProfilePhoto(ImageSource.gallery); 
              },
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.photo_library, color: Color(0xFF3F3D56)),
                  SizedBox(width: 8.w),
                  Text(
                    "المعرض",
                    style: AppStyle.styleRegular14(context).copyWith(
                      fontFamily: "Almarai",
                      color: const Color(0xFF3F3D56),
                    ),
                  ),
                ],
              ),
            ),
            GestureDetector(
              onTap: () {
                GoRouter.of(context).pop();
                cubit.pickAndUploadProfilePhoto(ImageSource.camera); 
              },
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.photo_camera, color: Color(0xFF3F3D56)),
                  SizedBox(width: 8.w),
                  Text(
                    "الكاميرا",
                    style: AppStyle.styleRegular14(context).copyWith(
                      fontFamily: "Almarai",
                      color: const Color(0xFF3F3D56),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ],
    ),
  );
}

  void checkIfValuesChanged() {
    bool hasChanged =
        (nameController.text.isNotEmpty &&
            nameController.text != currentFullName) ||
        // (emailController.text.isNotEmpty &&
        //     emailController.text != currentEmail) ||
        (phoneController.text.isNotEmpty &&
            phoneController.text != currentPhone);

    setState(() {
      isEnabled = hasChanged;
    });
  }

  @override
  void dispose() {
    nameController.dispose();
    phoneController.dispose();
    // emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAFAFA),
      resizeToAvoidBottomInset: false,
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(child: SizedBox(height: 10.h)),
          CustomSliverAppBar(
            appBarHeight: 60.h,
            title: Text(
              "تعديل بياناتك",
              style: AppStyle.styleRegular14(
                context,
              ).copyWith(color: AppColors.black, fontWeight: FontWeight.w500),
            ),

            leading: const SizedBox(),
            actions: [
              GestureDetector(
                onTap: () {
                  GoRouter.of(context).pop(context);
                },
                child: Icon(
                  Icons.arrow_forward,
                  color: const Color(0xFF292D32),
                  size: 24.sp,
                ),
              ),
            ],
          ),

          SliverToBoxAdapter(child: SizedBox(height: 25.h)),

          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "تعديل الصورة الشخصية",
                    style: AppStyle.styleBold16(context).copyWith(
                      color: Colors.black,
                      fontWeight: FontWeight.w600,
                    ),
                  ),

                  SizedBox(height: 20.h),

                  BlocConsumer<
                    UploadProfilePhotoCubit,
                    UploadProfilePhotoState
                  >(
                    listener: (context, state) {
                      if (state is UploadProfilePhotoPicked) {
                        setState(() {
                          _newlyPickedImageFile = state.pickedImage;
                          // checkIfValuesChanged();
                        });
                      }
                      if (state is UploadProfilePhotoError) {
                        Fluttertoast.showToast(
                          gravity: ToastGravity.TOP,
                          backgroundColor: Colors.red,
                          toastLength: Toast.LENGTH_LONG,
                          textColor: Colors.white,
                          msg: state.error.message,
                        );
                      } else if (state is UploadProfilePhotoLoaded) {
                        Fluttertoast.showToast(
                          gravity: ToastGravity.TOP,
                          backgroundColor: Colors.blue,
                          textColor: Colors.white,
                          msg: "تم تحديث الصورة بنجاح!",
                        );

                        context.read<GetProfileCubit>().getMyProfile();
                      }
                    },
                    builder: (context, state) {
                      final isLoading = state is UploadProfilePhotoLoading;

                      return Center(
                        child: Stack(
                          alignment: Alignment.bottomRight,
                          children: [
                            Container(
                                padding: EdgeInsets.all(3.r),
                              height: 148.h,
                              width: 148.w,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: AppColors.accentBlue,
                                  width: 1.w,
                                ),
                              ),
                              child: ClipOval(
                                child: isLoading
                                    ? const Center(
                                        child: CircularProgressIndicator(),
                                      )
                                    : _newlyPickedImageFile != null
                                    ? Image.file(
                                        _newlyPickedImageFile!,
                                        fit: BoxFit.cover,
                                        height: 148.h,
                                        width: 148.w,
                                      )
                                    : widget.photo == null ||
                                          widget.photo!.isEmpty
                                    ? Image.asset(
                                        Assets.imagesProfilePhoto,
                                        height: 148.h,
                                        width: 148.w,
                                        fit: BoxFit.cover,
                                      )
                                    : CustomCachedNetworkImage(
                                        height: 148.h,
                                        width: 148.w,
                                        fit: BoxFit.cover,
                                        imageUrl: widget.photo!,
                                      ),
                              ),
                            ),
                            Positioned(
                              bottom: 0,
                              right: 5.w,
                              child: GestureDetector(
                                onTap: isLoading
                                    ? null
                                    : () => _showImageSourceDialog(context),
                                child: Container(
                                  padding: EdgeInsets.all(8.sp),
                                  decoration: const BoxDecoration(
                                    color: AppColors.accentBlue,
                                    shape: BoxShape.circle,
                                  ),
                                  child: Icon(
                                    Icons.camera_alt,
                                    color: Colors.white,
                                    size: 20.sp,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),

                  SizedBox(height: 20.h),

                  Text(
                    "تعديل البيانات الشخصية",
                    style: AppStyle.styleBold16(context).copyWith(
                      color: Colors.black,
                      fontWeight: FontWeight.w600,
                    ),
                  ),

                  SizedBox(height: 20.h),

                  Row(
                    children: [
                      Text(
                        "الاسم",
                        style: AppStyle.styleRegular14(
                          context,
                        ).copyWith(color: Colors.black),
                      ),

                      SizedBox(width: 15.w),

                      SvgPicture.asset(Assets.imagesEditInfo),
                    ],
                  ),

                  SizedBox(height: 8.h),

                  CustomTextFormField(
                    controller: nameController,
                    onChanged: (value) {
                      checkIfValuesChanged();
                    },
                  ),

                  SizedBox(height: 25.h),

                  // Row(
                  //   children: [
                  //     Text(
                  //       "البريد الالكتروني",
                  //       style: AppStyle.styleRegular14(
                  //         context,
                  //       ).copyWith(color: Colors.black),
                  //     ),

                  //     SizedBox(width: 15.w),

                  //     SvgPicture.asset(Assets.imagesEditInfo),
                  //   ],
                  // ),

                  // SizedBox(height: 8.h),

                  // CustomTextFormField(
                  //   controller: emailController,
                  //   onChanged: (value) {
                  //     checkIfValuesChanged();
                  //   },
                  // ),

                  // SizedBox(height: 25.h),

                  Row(
                    children: [
                      Text(
                        "رقم الهاتف",
                        style: AppStyle.styleRegular14(
                          context,
                        ).copyWith(color: Colors.black),
                      ),

                      SizedBox(width: 15.w),

                      SvgPicture.asset(Assets.imagesEditInfo),
                    ],
                  ),

                  SizedBox(height: 8.h),

                  CustomTextFormField(
                    controller: phoneController,
                    onChanged: (value) {
                      checkIfValuesChanged();
                    },
                  ),

                  SizedBox(height: 50.h),

                  BlocConsumer<UpdateProfileCubit, UpdateProfileState>(
                    listener: (context, state) {
                      if (state is UpdateProfileLoaded) {
                        currentFullName = nameController.text;
                        // currentEmail = emailController.text;
                        currentPhone = phoneController.text;

                        setState(() {
                          isEnabled = false;
                        });

                        Fluttertoast.showToast(
                          gravity: ToastGravity.TOP,
                          textColor: Colors.white,
                          backgroundColor: Colors.blue,
                          msg: "تم التعديل بنجاح",
                        );
                        context.read<GetProfileCubit>().getMyProfile();
                      }
                      if (state is UpdateProfileError) {
                        Fluttertoast.showToast(
                          gravity: ToastGravity.TOP,
                          toastLength: Toast.LENGTH_LONG,
                          backgroundColor: Colors.red,
                          msg: state.error.message,
                        );
                      }
                    },
                    builder: (context, state) {
                      return CustomElevatedButtonWithoutGradient(
                        verticalPadding: 12.h,
                        backgroundColor: isEnabled
                            ? AppColors.accentBlue
                            : Colors.grey,

                        onPressed: !isEnabled
                            ? () {}
                            : () {
                                context
                                    .read<UpdateProfileCubit>()
                                    .updateProfile({
                                      "username": nameController.text,
                                      // "email": emailController.text,
                                      "phone": phoneController.text,
                                    });
                              },

                        child: state is UpdateProfileLoading
                            ? SizedBox(
                                width: 20.w,
                                height: 20.h,
                                child: const CircularProgressIndicator(
                                  color: Colors.white,
                                ),
                              )
                            : Text(
                                "حفظ",
                                style: AppStyle.styleRegular16(context)
                                    .copyWith(
                                      fontWeight: FontWeight.w500,
                                      color: Colors.white,
                                    ),
                              ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ),

          SliverToBoxAdapter(
            child: SizedBox(height: MediaQuery.of(context).viewInsets.bottom),
          ),
        ],
      ),
    );
  }
}
