import 'package:ardualmuearid/config/widgets/custom_elevated_button_without_gradient.dart';
import 'package:ardualmuearid/config/widgets/custom_sliver_app_bar.dart';
import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/routing/app_router.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class RightAnswerScreen extends StatelessWidget {
  const RightAnswerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAFAFA),
      body: CustomScrollView(
        slivers: [
          CustomSliverAppBar(
            appBarHeight: 60.h,
            title: Text(
              "مسابقات أرض المعارض",
              style: AppStyle.styleRegular16(context).copyWith(
                fontWeight: FontWeight.w700,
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

          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 15.w),
              child: Column(
                children: [
                  SizedBox(height: MediaQuery.of(context).size.height * 0.25),

                  Text(
                    "إجابتك صحيحة 🎉!",
                    style: AppStyle.styleBold24(context).copyWith(
                      color: AppColors.accentBlue,
                      fontWeight: FontWeight.w800,
                      fontFamily: "Almarai",
                    ),
                  ),

                  SizedBox(height: 10.h),

                  Text(
                    " إجابتك صحيحة وتم إدخالك في السحب على الجائزة!",
                    style: AppStyle.styleRegular16(context).copyWith(
                      color: Colors.black,
                      fontFamily: "Almarai",
                      fontWeight: FontWeight.w400,
                    ),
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
                children: [
                  CustomElevatedButtonWithoutGradient(
                    verticalPadding: 13.h,
                    elevation: 0,
                    backgroundColor: AppColors.accentBlue,
                    child: Text(
                      "الرئيسية",
                      style: AppStyle.styleRegular16(context).copyWith(
                        color: Colors.white,
                        fontFamily: "Almarai",
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    onPressed: () {
                      GoRouter.of(
                        context,
                      ).push(AppRouter.selectingFromBottomNavBar);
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
