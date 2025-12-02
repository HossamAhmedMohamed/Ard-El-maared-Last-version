import 'dart:io';
import 'package:ardualmuearid/config/widgets/build_form_labeled.dart';
import 'package:ardualmuearid/config/widgets/custom_elevated_button.dart';
import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/features/merchant_features/auth_merchant/presentation/logic/cubit/setup_merchant_social_media_cubit/setup_merchant_social_media_cubit.dart';
import 'package:ardualmuearid/features/merchant_features/auth_merchant/presentation/widgets/upload_photo.dart';
import 'package:ardualmuearid/features/merchant_features/auth_merchant/presentation/widgets/uploading_caption.dart';
import 'package:ardualmuearid/routing/app_router.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:go_router/go_router.dart';

class MerchantSocialMediaAndImagesForm extends StatefulWidget {
  const MerchantSocialMediaAndImagesForm({super.key});

  @override
  State<MerchantSocialMediaAndImagesForm> createState() =>
      _MerchantSocialMediaAndImagesFormState();
}

class _MerchantSocialMediaAndImagesFormState
    extends State<MerchantSocialMediaAndImagesForm> {
  final formKey = GlobalKey<FormState>();
  final TextEditingController facebookController = TextEditingController();
  final TextEditingController instagramController = TextEditingController();
  final TextEditingController tiktokController = TextEditingController();

  File? commercialRecordImage;
  File? storeLogoImage;
  File? storeCoverImage;

  @override
  void dispose() {
    facebookController.dispose();
    instagramController.dispose();
    tiktokController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            children: [
              const UploadingCaption(
                uploadingCaption: "أرفع صورة السجل التجاري",
              ),
              SizedBox(height: 8.h),
              UploadScreen(
                text: "ارفع صورة السجل التجاري",
                imageType: 'commercial_record',
                selectedImage: commercialRecordImage,
                onImageSelected: (File? image) {
                  setState(() {
                    commercialRecordImage = image;
                  });
                },
              ),
            ],
          ),

          Column(
            children: [
              const UploadingCaption(uploadingCaption: "أرفع صورة لوجو المتجر"),
              SizedBox(height: 8.h),
              UploadScreen(
                text: "ارفع صورة لوجو المتجر",
                imageType: 'store_logo',
                selectedImage: storeLogoImage,
                onImageSelected: (File? image) {
                  setState(() {
                    storeLogoImage = image;
                  });
                },
              ),
            ],
          ),

          Column(
            children: [
              const UploadingCaption(uploadingCaption: "أرفع صورة غلاف المتجر"),
              SizedBox(height: 8.h),
              UploadScreen(
                text: "ارفع صورة غلاف المتجر",
                imageType: 'store_cover',
                selectedImage: storeCoverImage,
                onImageSelected: (File? image) {
                  setState(() {
                    storeCoverImage = image;
                  });
                },
              ),
            ],
          ),

          SizedBox(height: 10.h),

          BuildFormLabeled(
            controller: instagramController,
            isShownIcon: false,
            label: "لينك الانستجرام",
            hintText: "لينك الانستجرام الخاص بمتجرك",
          ),

          SizedBox(height: 25.h),

          BuildFormLabeled(
            isShownIcon: false,
            controller: facebookController,
            label: "لينك الفيس بوك",
            hintText: "لينك المتجر الخاص بمتجرك",
          ),

          SizedBox(height: 25.h),

          BuildFormLabeled(
            isShownIcon: false,
            label: "لينك التيك توك",
            controller: tiktokController,
            hintText: "لينك المتجر الخاص بمتجرك",
          ),

          SizedBox(height: 40.h),

          BlocConsumer<
            SetupMerchantSocialMediaCubit,
            SetupMerchantSocialMediaState
          >(
            listener: (context, state) {
              if (state is SetupMerchantAllSuccess) {
                GoRouter.of(
                  context,
                ).go(AppRouter.pendingMerchantRegisterScreen);
              }
              if (state is SetupMerchantSocialMediaError) {
                Fluttertoast.showToast(
                  gravity: ToastGravity.TOP,
                  backgroundColor: Colors.red,
                  textColor: Colors.white,
                  fontSize: 16.sp,
                  msg: state.error.message,
                );
              }

              if (state is SetupMerchantImagesError) {
                Fluttertoast.showToast(
                  gravity: ToastGravity.TOP,
                  backgroundColor: Colors.red,
                  textColor: Colors.white,
                  fontSize: 16.sp,
                  msg: state.error.message,
                );
              }
            },
            builder: (context, state) {
              return CustomElevatedButton(
                verticalPadding: 12.h,
                gradient: const LinearGradient(
                  colors: [AppColors.accentBlue, AppColors.accentBlue],
                ),
                onPressed:
                    state is SetupMerchantSocialMediaLoading ||
                        state is SetupMerchantImagesLoading
                    ? () {}
                    : () async {
                        if (!formKey.currentState!.validate()) {
                          return;
                        } else {
                          final formDatata = FormData.fromMap({
                            if (commercialRecordImage != null)
                              'crImage': await MultipartFile.fromFile(
                                commercialRecordImage!.path,
                              ),
                            if (storeLogoImage != null)
                              'logo': await MultipartFile.fromFile(
                                storeLogoImage!.path,
                              ),
                            if (storeCoverImage != null)
                              'cover': await MultipartFile.fromFile(
                                storeCoverImage!.path,
                              ),
                          });

                          final data = {
                            if (facebookController.text.isNotEmpty)
                              'facebook': facebookController.text,
                            if (instagramController.text.isNotEmpty)
                              'instagram': instagramController.text,
                            if (tiktokController.text.isNotEmpty)
                              'tiktok': tiktokController.text,
                          };

                          if (context.mounted) {
                            context
                                .read<SetupMerchantSocialMediaCubit>()
                                .setupAll(
                                  imagesData: formDatata,
                                  socialData: data,
                                );
                          }
                        }
                      },
                child:
                    state is SetupMerchantSocialMediaLoading ||
                        state is SetupMerchantImagesLoading
                    ? SizedBox(
                        width: 20.w,
                        height: 20.h,
                        child: const CircularProgressIndicator.adaptive(),
                      )
                    : Row(
                        children: [
                          Text(
                            "الخطوة التالي",
                            style: AppStyle.styleSemiBold20(
                              context,
                            ).copyWith(color: AppColors.white),
                          ),
                          SizedBox(width: 10.w),
                          Icon(
                            color: Colors.white,
                            Icons.arrow_forward_ios,
                            size: 20.sp,
                          ),
                        ],
                      ),
              );
            },
          ),

          SizedBox(height: 20.h),
        ],
      ),
    );
  }
}
