import 'dart:developer';
import 'dart:io';

import 'package:ardualmuearid/config/widgets/build_form_labeled.dart';
import 'package:ardualmuearid/config/widgets/custom_elevated_button.dart';
import 'package:ardualmuearid/config/widgets/custom_text_form_field.dart';
import 'package:ardualmuearid/config/widgets/phone_form_field.dart';
import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_images.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/features/merchant_features/auth_merchant/presentation/widgets/store_address_form.dart';
import 'package:ardualmuearid/features/merchant_features/auth_merchant/presentation/widgets/upload_photo.dart';
import 'package:ardualmuearid/features/merchant_features/auth_merchant/presentation/widgets/uploading_caption.dart';
import 'package:ardualmuearid/routing/app_router.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class MerchantRegisterSecondPage extends StatefulWidget {
  const MerchantRegisterSecondPage({super.key});

  @override
  State<MerchantRegisterSecondPage> createState() =>
      _MerchantRegisterSecondPageState();
}

class _MerchantRegisterSecondPageState
    extends State<MerchantRegisterSecondPage> {
  File? commercialRecordImage;

  File? storeLogoImage;

  File? storeCoverImage;

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: AppColors.white,
      body: SizedBox(
        height: double.infinity,
        width: double.infinity,
        child: Stack(
          children: [
            Container(
              width: double.infinity,
              height: screenHeight * 0.22,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFFA8D5A8), AppColors.accentDarkBlue],

                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                ),
              ),
              child: Image.asset(
                Assets.imagesMerchantRegisterTopPhotoRemovebgPreview,
                fit: BoxFit.contain,

                color: Colors.white.withAlpha(150),
                colorBlendMode: BlendMode.modulate,
              ),
            ),

            Positioned(
              top: 60.h,
              left: 20.w,
              child: GestureDetector(
                onTap: () {
                  GoRouter.of(context).pop();
                },
                child: Container(
                  padding: EdgeInsets.all(8.r),
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white,
                  ),
                  child: Center(
                    child: Icon(
                      Icons.arrow_forward_ios,
                      color: AppColors.accentDarkBlue,
                      size: 20.sp,
                    ),
                  ),
                ),
              ),
            ),
            Positioned.fill(
              top: screenHeight * 0.18,
              child: ClipRRect(
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(20.r),
                  topRight: Radius.circular(20.r),
                ),
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    return CustomScrollView(
                      slivers: [
                        SliverToBoxAdapter(
                          child: ConstrainedBox(
                            constraints: BoxConstraints(
                              minHeight: constraints.maxHeight,
                            ),
                            child: Container(
                              // width: double.infinity,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.only(
                                  topLeft: Radius.circular(20.r),
                                  topRight: Radius.circular(20.r),
                                ),
                              ),
                              child: Column(
                                children: [
                                  SizedBox(height: 25.h),

                                  FittedBox(
                                    child: Text(
                                      "2- ادخل بيانات متجرك 🏬",
                                      style: AppStyle.styleBold22(context),
                                    ),
                                  ),
                                  SizedBox(height: 8.h),
                                  Padding(
                                    padding: EdgeInsets.symmetric(
                                      horizontal: 30.w,
                                    ),
                                    child: Text(
                                      " أدخل معلومات متجرك أو نشاطك التجاري حتى نتمكّن من مراجعتها وتأكيد هويتك كتاجر.",
                                      style: AppStyle.styleRegular14(context)
                                          .copyWith(
                                            color: const Color(0xFF7A7A7A),
                                            fontFamily: "IBM Plex Sans Arabic",
                                          ),
                                      textAlign: TextAlign.center,
                                    ),
                                  ),
                                  SizedBox(height: 30.h),
                                  Padding(
                                    padding: EdgeInsets.symmetric(
                                      horizontal: 20.w,
                                    ),
                                    child: Form(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          // Email Field
                                          const BuildFormLabeled(
                                            label: "اسم المتجر",
                                            hintText: "ادخل اسم المتجر",
                                          ),
                                          SizedBox(height: 25.h),

                                          const BuildFormLabeled(
                                            label: "الخدمة التي يقدمها المتجر",
                                            hintText: "ادخل الخدمة ",
                                          ),
                                          SizedBox(height: 25.h),

                                          PhoneFormField(
                                            text: "رقم تواصل للمتجر",
                                            phoneController:
                                                TextEditingController(),
                                          ),
                                          SizedBox(height: 25.h),

                                          Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Row(
                                                children: [
                                                  Text(
                                                    "نبذة عن المتجر",
                                                    style:
                                                        AppStyle.styleRegular14(
                                                          context,
                                                        ).copyWith(
                                                          fontWeight:
                                                              FontWeight.w500,
                                                          fontFamily:
                                                              "IBM Plex Sans Arabic",
                                                          color:
                                                              AppColors.black,
                                                        ),
                                                  ),
                                                  SizedBox(width: 5.w),
                                                  Text(
                                                    "*",
                                                    style:
                                                        AppStyle.styleRegular14(
                                                          context,
                                                        ).copyWith(
                                                          fontWeight:
                                                              FontWeight.w500,
                                                          fontFamily:
                                                              "IBM Plex Sans Arabic",
                                                          color: AppColors
                                                              .primaryColor,
                                                        ),
                                                  ),
                                                ],
                                              ),
                                              SizedBox(height: 8.h),
                                              CustomTextFormField(
                                                hintText: "نص تجريبي",
                                                maxLines: 7,
                                                maxLength: null,
                                                validator: (value) {
                                                  if (value == null ||
                                                      value.isEmpty) {
                                                    return "من فضلك ادخل نص تجريبي";
                                                  }
                                                  return null;
                                                },
                                              ),
                                            ],
                                          ),

                                          SizedBox(height: 25.h),

                                          const StoreAddressForm(),

                                          SizedBox(height: 25.h),

                                          Column(
                                            children: [
                                              const UploadingCaption(
                                                uploadingCaption:
                                                    "أرفع صورة السجل التجاري",
                                              ),
                                              SizedBox(height: 8.h),
                                              UploadScreen(
                                                text: "ارفع صورة السجل التجاري",
                                                imageType: 'commercial_record',
                                                selectedImage:
                                                    commercialRecordImage,
                                                onImageSelected: (File? image) {
                                                  setState(() {
                                                    commercialRecordImage =
                                                        image;
                                                    log(image!.path);
                                                  });
                                                },
                                              ),
                                            ],
                                          ),

                                          Column(
                                            children: [
                                              const UploadingCaption(
                                                uploadingCaption:
                                                    "أرفع صورة لوجو المتجر",
                                              ),
                                              SizedBox(height: 8.h),
                                              UploadScreen(
                                                text: "ارفع صورة لوجو المتجر",
                                                imageType: 'store_logo',
                                                selectedImage: storeLogoImage,
                                                onImageSelected: (File? image) {
                                                  setState(() {
                                                    storeLogoImage = image;
                                                    log(image!.path);
                                                  });
                                                },
                                              ),
                                            ],
                                          ),

                                          Column(
                                            children: [
                                              const UploadingCaption(
                                                uploadingCaption:
                                                    "أرفع صورة غلاف المتجر",
                                              ),
                                              SizedBox(height: 8.h),
                                              UploadScreen(
                                                text: "ارفع صورة غلاف المتجر",
                                                imageType: 'store_cover',
                                                selectedImage: storeCoverImage,
                                                onImageSelected: (File? image) {
                                                  setState(() {
                                                    storeCoverImage = image;
                                                    log(image!.path);
                                                  });
                                                },
                                              ),
                                            ],
                                          ),

                                          SizedBox(height: 10.h),

                                          const BuildFormLabeled(
                                            isShownIcon: false,
                                            label: "لينك الانستجرام",
                                            hintText:
                                                 "لينك الانستجرام الخاص بمتجرك",
                                          ),

                                            SizedBox(height: 25.h),

                                          const BuildFormLabeled(
                                            isShownIcon: false,
                                            label: "لينك الفيس بوك",
                                            hintText:
                                                "لينك المتجر الخاص بمتجرك",
                                          ),

                                          SizedBox(height: 25.h),

                                          const BuildFormLabeled(
                                            isShownIcon: false,
                                            label: "لينك التيك توك",
                                            hintText:
                                                 "لينك المتجر الخاص بمتجرك",
                                          ),

                                          SizedBox(height: 45.h),

                                          CustomElevatedButton(
                                            verticalPadding: 12.h,
                                            gradient: const LinearGradient(
                                              colors: [
                                                AppColors.accentBlue,
                                                AppColors.accentBlue,
                                              ],
                                            ),
                                            child: Row(
                                              children: [
                                                Text(
                                                  "الخطوة التالي",
                                                  style:
                                                      AppStyle.styleSemiBold20(
                                                        context,
                                                      ).copyWith(
                                                        color: AppColors.white,
                                                      ),
                                                ),
                                                SizedBox(width: 10.w),
                                                Icon(
                                                  color: Colors.white,
                                                  Icons.arrow_forward_ios,
                                                  size: 20.sp,
                                                ),
                                              ],
                                            ),
                                            onPressed: () {
                                              GoRouter.of(context).push(
                                                AppRouter
                                                    .merchantRegisterThirdPage,
                                              );
                                            },
                                          ),

                                          SizedBox(height: 25.h),

                                          CustomElevatedButton(
                                            verticalPadding: 12.h,
                                            gradient: const LinearGradient(
                                              colors: [
                                                Color(0xFFE3E3E3),
                                                Color(0xFFE3E3E3),
                                              ],
                                            ),
                                            child: Row(
                                              children: [
                                                Text(
                                                  "الخطوة السابقة",
                                                  style:
                                                      AppStyle.styleSemiBold20(
                                                        context,
                                                      ).copyWith(
                                                        color: const Color(
                                                          0xFF6C6C89,
                                                        ),
                                                      ),
                                                ),
                                                SizedBox(width: 10.w),
                                                Icon(
                                                  color: const Color(
                                                    0xFF6C6C89,
                                                  ),
                                                  Icons.arrow_back_ios,
                                                  size: 20.sp,
                                                ),
                                              ],
                                            ),
                                            onPressed: () {
                                              GoRouter.of(context).pop();
                                            },
                                          ),

                                          SizedBox(height: 20.h),
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),

                        SliverToBoxAdapter(
                          child: SizedBox(
                            height: MediaQuery.of(context).viewInsets.bottom,
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
