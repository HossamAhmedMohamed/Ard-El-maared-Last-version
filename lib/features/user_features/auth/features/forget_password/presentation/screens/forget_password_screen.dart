import 'package:ardualmuearid/config/widgets/build_form_labeled.dart';
import 'package:ardualmuearid/config/widgets/custom_elevated_button_without_gradient.dart';
import 'package:ardualmuearid/config/widgets/custom_sliver_app_bar.dart';
import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class ForgtePasswordScreen extends StatelessWidget {
  const ForgtePasswordScreen({super.key});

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
              "استعادة كلمة المرور",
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

          SliverToBoxAdapter(child: SizedBox(height: 40.h)),

          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 15.w),
              child: Text(
                "ادخل البريد الالكتروني",
                style: AppStyle.styleBold24(context).copyWith(
                  color: AppColors.accentBlue,
                  fontFamily: "Almarai",
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),

          SliverToBoxAdapter(child: SizedBox(height: 10.h)),

          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.only(right: 15.w, left: 30.w),
              child: Text(
                "أدخل البريد الإلكتروني المرتبط بحسابك، وسنرسل لك تعليمات لإعادة تعيين كلمة المرور.",
                style: AppStyle.styleRegular14(context).copyWith(
                  color: const Color(0xFF7A7A7A),
                  fontFamily: "Almarai",
                  fontWeight: FontWeight.w400,
                ),
              ),
            ),
          ),

          SliverToBoxAdapter(child: SizedBox(height: 30.h)),

          SliverToBoxAdapter(
            child: Form(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 15.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    BuildFormLabeled(
                      label: "البريد الالكتروني",
                      hintText: "ادخل البريد الالكتروني",
                      style: AppStyle.styleRegular14(context).copyWith(
                        color: Colors.black,
                        fontFamily: "Almarai",
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    SizedBox(height: 30.h),

                    CustomElevatedButtonWithoutGradient(
                      backgroundColor: AppColors.accentBlue,
                      verticalPadding: 13.h,
                      elevation: 0,
                      child: Text(
                        "إعادة تعيين كلمة المرور",
                        style: AppStyle.styleBold16(context).copyWith(
                          color: Colors.white,
                          fontFamily: "Almarai",
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      onPressed: () {},
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
