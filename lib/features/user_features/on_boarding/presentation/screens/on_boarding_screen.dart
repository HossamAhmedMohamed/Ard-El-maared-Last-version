import 'package:ardualmuearid/config/widgets/custom_elevated_button.dart';
import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_images.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/routing/app_router.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class OnBoardingScreen extends StatelessWidget {
  const OnBoardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      body: SizedBox(
        height: double.infinity,
        width: double.infinity,
        child: Stack(
          children: [
            Image.asset(
              width: double.infinity,
              height: screenHeight * 0.5,
              fit: BoxFit.fill,
              Assets.imagesOnboardingImage,
            ),

            Positioned(
              left: 0.w,
              right: 0.w,
              top: screenHeight * 0.5 - 120.h,
              child: Padding(
                padding: EdgeInsetsGeometry.symmetric(horizontal: 18.w),
                child: Image.asset(
                  // height: 125.h,
                  fit: BoxFit.cover,
                  Assets.imagesShadowOnboardingRectangle,
                ),
              ),
            ),

            Positioned(
              left: 0.w,
              right: 0.w,
              top: screenHeight * 0.5 - 100.h,
              child: Container(
                height: screenHeight,

                decoration: ShapeDecoration(
                  color: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadiusGeometry.only(
                      topLeft: Radius.circular(20.r),
                      topRight: Radius.circular(20.r),
                    ),
                  ),
                ),

                child: Column(
                  children: [
                    SizedBox(height: 15.h),
                    Image.asset(
                      width: 81.w,
                      height: 76.h,
                      fit: BoxFit.cover,
                      Assets.imagesNewwwwLogo,
                    ),

                    SizedBox(height: 8.h),

                    FittedBox(
                      child: Text(
                        "مرحبا بك في ارض المعارض",
                        style: AppStyle.styleBold20(context),
                      ),
                    ),

                    SizedBox(height: 8.h),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 40.w),
                      child: Text(
                        "تسوق بسهولة، اطلب منتجاتك، وتابع شحنتك خطوة بخطوة لحد ما توصلك.",
                        style: AppStyle.styleRegular14(context).copyWith(
                          color: const Color(0xFF7A7A7A),
                          fontFamily: "IBM Plex Sans Arabic",
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),

                    SizedBox(height: 30.h),

                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 20.w),
                      child: Column(
                        children: [
                          CustomElevatedButton(
                            verticalPadding: 10.h,
                            child: Text(
                              "انشاء حساب",
                              style: AppStyle.styleSemiBold20(
                                context,
                              ).copyWith(color: AppColors.white),
                            ),
                            onPressed: () {
                                GoRouter.of(
                                context,
                              ).push(AppRouter.buyerRegister);
                              // GoRouter.of(
                              //   context,
                              // ).push(AppRouter.selectingRole);
                            },
                          ),

                          SizedBox(height: 20.h),

                          Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10.r),
                              border: Border.all(
                                color: const Color(0xFFD1D1DB),
                                width: 1.w,
                              ),
                            ),
                            child: CustomElevatedButton(
                              verticalPadding: 10.h,
                              gradient: const LinearGradient(
                                colors: [Colors.white, Colors.white],
                              ),
                              child: Text(
                                "تسجيل دخول",
                                style: AppStyle.styleSemiBold20(
                                  context,
                                ).copyWith(color: const Color(0xFF3F3D56)),
                              ),
                              onPressed: () {
                                GoRouter.of(context).push(AppRouter.login);
                              },
                            ),
                          ),


                          SizedBox(height: 30.h),

                          GestureDetector(
                            onTap: () {
                              GoRouter.of(context).push(AppRouter.selectingFromBottomNavBar);
                            },
                            child: Center(
                              child: Text("الدخول كزائر", style: AppStyle.styleBold20(context).copyWith(
                                fontWeight: FontWeight.w400,
                                color: const Color(0xFF6C6C89)
                              ),),
                            ),
                          ),

                 
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
