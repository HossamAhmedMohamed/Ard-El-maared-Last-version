import 'package:ardualmuearid/config/widgets/custom_elevated_button_without_gradient.dart';
import 'package:ardualmuearid/config/widgets/custom_sliver_app_bar.dart';
import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/routing/app_router.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class SuccessfullyCheckoutScreen extends StatelessWidget {
  const SuccessfullyCheckoutScreen({super.key});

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
              "اتمام الدفع",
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

          SliverToBoxAdapter(child: SizedBox(height: 100.h)),

          SliverToBoxAdapter(
            child: Container(
              width: 100.w,
              height: 100.h,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: Color(0xFF00C54F),
              ),
              child: Center(
                child: Icon(
                  fontWeight: FontWeight.bold,

                  Icons.check,
                  color: Colors.white,
                  size: 60.sp,
                ),
              ),
            ),
          ),

          SliverToBoxAdapter(child: SizedBox(height: 25.h)),

          SliverToBoxAdapter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 15.w),
                  child: Text(
                    "تم تأكيد طلبك بنجاح!",
                    style: AppStyle.styleBold20(context).copyWith(
                      color: AppColors.accentBlue,
                      fontFamily: "Almarai",
                      fontWeight: FontWeight.w800,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),

                SizedBox(height: 20.h),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 40.w),
                  child: Text(
                    "يمكنك الآن تتبع طلبك على صفحة التتبع.",
                    style: AppStyle.styleRegular16(context).copyWith(
                      color: AppColors.black,
                      fontFamily: "Almarai",
                      fontWeight: FontWeight.w400,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ],
            ),
          ),

          SliverToBoxAdapter(child: SizedBox(height: 30.h)),

          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 15.w),
              child: Column(
                children: [
                  CustomElevatedButtonWithoutGradient(
                    backgroundColor: AppColors.accentBlue,
                    verticalPadding: 13.h,
                    elevation: 0,
                    child: Text(
                      "تتبع الطلب",
                      style: AppStyle.styleBold16(context).copyWith(
                        color: Colors.white,
                        fontFamily: "Almarai",
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    onPressed: () {
                      GoRouter.of(context).push(AppRouter.ordersScreen);
                    },
                  ),

                  SizedBox(height: 20.h),


                  CustomElevatedButtonWithoutGradient(
                    backgroundColor: AppColors.white,
                    verticalPadding: 13.h,
                    elevation: 0,
                    borderColor: AppColors.accentBlue,
                    
                    child: Text(
                      "الذهاب للصفحة الرئيسية",
                      style: AppStyle.styleBold16(context).copyWith(
                        color: AppColors.accentBlue,
                        fontFamily: "Almarai",
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    onPressed: () {
                      GoRouter.of(context).go(AppRouter.selectingFromBottomNavBar);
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
