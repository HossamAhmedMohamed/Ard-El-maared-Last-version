import 'package:ardualmuearid/config/widgets/custom_elevated_button.dart';
import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_images.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/routing/app_router.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:go_router/go_router.dart';

class PendingMerchantRegisterScreen extends StatelessWidget {
  const PendingMerchantRegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;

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
              top: screenHeight * 0.18,
              left: 0,
              right: 0,
              bottom: 0,
              child: SizedBox(
                height: screenHeight,
                width: screenWidth,
                child: ClipRRect(
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(20.r),
                    topRight: Radius.circular(20.r),
                  ),
                  child: Container(
                    color: AppColors.white,
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 30.w),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          // استبدال FittedBox بـ Row
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                "مراجعة الطلب",
                                style: AppStyle.styleBold24(context),
                              ),

                              SizedBox(width: 10.w),

                              SpinKitPouringHourGlassRefined(
                                strokeWidth: 2.w,
                                color: const Color(0xFFD2691E),
                                size: 35.sp,
                              ),
                            ],
                          ),
                          SizedBox(height: 8.h),
                          Text(
                            textAlign: TextAlign.center,
                            "سيتم مراجعة بياناتك من قبل فريقنا خلال وقت قصير، وسنقوم بإبلاغك فور الموافقة على حسابك يمكنك تسجيل الدخول الان ك مشتري لحين الاننتهاء من مراجعة الطلب.",
                            style: AppStyle.styleRegular16(
                              context,
                            ).copyWith(color: AppColors.black),
                          ),
                          SizedBox(height: 100.h),
                          CustomElevatedButton(
                            verticalPadding: 12.h,
                            gradient: const LinearGradient(
                              colors: [
                                AppColors.accentBlue,
                                AppColors.accentBlue,
                              ],
                            ),
                            child: Text(
                              "تسجيل الدخول",
                              style: AppStyle.styleSemiBold20(
                                context,
                              ).copyWith(color: AppColors.white),
                            ),
                            onPressed: () {
                              GoRouter.of(
                                context,
                              ).push(AppRouter.login);
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
