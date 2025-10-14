import 'dart:developer';
import 'dart:io';
import 'package:ardualmuearid/config/widgets/custom_elevated_button.dart';
import 'package:ardualmuearid/config/widgets/custom_sliver_app_bar.dart';
import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/features/merchant_features/auth_merchant/presentation/widgets/upload_photo.dart';
import 'package:ardualmuearid/features/merchant_features/auth_merchant/presentation/widgets/uploading_caption.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class AddAdvertisementThirdScreen extends StatefulWidget {
  const AddAdvertisementThirdScreen({super.key});

  @override
  State<AddAdvertisementThirdScreen> createState() =>
      _AddAdvertisementThirdScreenState();
}

class _AddAdvertisementThirdScreenState
    extends State<AddAdvertisementThirdScreen> {
  File? storeImage;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAFAFA),
      resizeToAvoidBottomInset: false,
      body: CustomScrollView(
        slivers: [
          CustomSliverAppBar(
            appBarHeight: 60.h,
            title: Text(
              "اضافة صور",
              style: AppStyle.styleRegular16(context).copyWith(
                fontWeight: FontWeight.w400,
                color: const Color(0xFF3F3D56),
                fontFamily: "Almarai",
              ),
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

          SliverToBoxAdapter(child: SizedBox(height: 30.h)),

          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 15.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        "أرفع صورة الاعلان",
                        style: AppStyle.styleRegular14(context).copyWith(
                          fontFamily: "Almarai",
                          color: AppColors.black,
                        ),
                      ),
                      SizedBox(width: 5.w),
                      Text(
                        "*",
                        style: AppStyle.styleRegular14(context).copyWith(
                          fontWeight: FontWeight.w500,
                          fontFamily: "IBM Plex Sans Arabic",
                          color: AppColors.primaryColor,
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: 8.h),

                    Text(
                        "اعرض منتجك بأفضل شكل — أضف صورة تُظهر جودته.",
                        style: AppStyle.styleRegular14(context).copyWith(
                          fontFamily: "Almarai",
                          color: const Color(0xFF3F3D56),
                        ),
                      ),

                  SizedBox(height: 8.h),
                  UploadScreen(
                    text: "ارفع صورة ارفع صورة اعلانك",
                    imageType: 'store',
                    selectedImage: storeImage,
                    onImageSelected: (File? image) {
                      setState(() {
                        storeImage = image;
                        log(image!.path);
                      });
                    },
                  ),
                ],
              ),
            ),
          ),

          SliverToBoxAdapter(child: SizedBox(height: 20.h)),



            SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 15.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        "أرفع فيديو لاعلان",
                        style: AppStyle.styleRegular14(context).copyWith(
                          fontFamily: "Almarai",
                          color: AppColors.black,
                        ),
                      ),
                      SizedBox(width: 5.w),
                      Text(
                        "*",
                        style: AppStyle.styleRegular14(context).copyWith(
                          fontWeight: FontWeight.w500,
                          fontFamily: "IBM Plex Sans Arabic",
                          color: AppColors.primaryColor,
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: 8.h),

                    Text(
                        "الفيديو يساعد المشتري على رؤية التفاصيل الحقيقية للمنتج",
                        style: AppStyle.styleRegular14(context).copyWith(
                          fontFamily: "Almarai",
                          color: const Color(0xFF3F3D56),
                        ),
                      ),

                  SizedBox(height: 8.h),
                  UploadScreen(
                    text:  "ارفع فيديو اعلانك",
                    imageType: 'store',
                    selectedImage: storeImage,
                    onImageSelected: (File? image) {
                      setState(() {
                        storeImage = image;
                        log(image!.path);
                      });
                    },
                  ),
                ],
              ),
            ),
          ),


            SliverFillRemaining(
            hasScrollBody: false,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 20.h),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                mainAxisSize: MainAxisSize.min,
                children: [
                  CustomElevatedButton(
                    verticalPadding: 12.h,
                    gradient: const LinearGradient(
                      colors: [AppColors.accentBlue, AppColors.accentBlue],
                    ),
                    child: Row(
                      children: [
                        Text(
                          "انشر الاعلان",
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
                    onPressed: () {
                     
                    },
                  ),

                  SizedBox(height: 25.h),

                  CustomElevatedButton(
                    verticalPadding: 12.h,
                    gradient: const LinearGradient(
                      colors: [Color(0xFFE3E3E3), Color(0xFFE3E3E3)],
                    ),
                    child: Row(
                      children: [
                        Text(
                          "الخطوة السابقة",
                          style: AppStyle.styleSemiBold20(
                            context,
                          ).copyWith(color: const Color(0xFF6C6C89)),
                        ),
                        SizedBox(width: 10.w),
                        Icon(
                          color: const Color(0xFF6C6C89),
                          Icons.arrow_back_ios,
                          size: 20.sp,
                        ),
                      ],
                    ),
                    onPressed: () {
                      GoRouter.of(context).pop();
                    },
                  ),
                ],
              ),
            ),
          ),

        ],
      ),
    );
  }
}
