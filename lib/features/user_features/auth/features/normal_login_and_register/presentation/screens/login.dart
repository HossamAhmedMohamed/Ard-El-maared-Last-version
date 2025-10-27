import 'package:ardualmuearid/config/widgets/build_form_labeled.dart';
import 'package:ardualmuearid/config/widgets/custom_elevated_button.dart';
import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_images.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/features/user_features/auth/features/normal_login_and_register/presentation/widgets/privacy_policy.dart';
import 'package:ardualmuearid/features/user_features/auth/features/normal_login_and_register/presentation/widgets/social_selection.dart';
import 'package:ardualmuearid/routing/app_router.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: AppColors.white,
      body: SizedBox(
        width: double.infinity,
        height: double.infinity,
        child: Stack(
          children: [
            // SizedBox(height: 80.h),
            Container(
              width: double.infinity,
              height: screenHeight * 0.22,
              color: AppColors.accentBlue,
              // margin: EdgeInsets.only(bottom: 20.h),
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: Column(
                children: [
                  SizedBox(height: 80.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "ليس لديك حساب؟",
                        style: AppStyle.styleRegular16(context).copyWith(
                          fontWeight: FontWeight.w500,
                          fontFamily: "IBM Plex Sans Arabic",
                          color: Colors.white,
                        ),
                      ),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          elevation: 0,
                          shadowColor: Colors.transparent,
                          padding: EdgeInsets.symmetric(
                            horizontal: 20.w,
                            vertical: 10.h,
                          ),
                          backgroundColor: const Color(0xFF6D88B1),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8.r),
                          ),
                        ),
                        child: Text(
                          "انشاء حساب",
                          style: AppStyle.styleRegular14(context).copyWith(
                            fontFamily: "IBM Plex Sans Arabic",
                            color: Colors.white,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        onPressed: () {
                          GoRouter.of(context).push(AppRouter.selectingRole);
                        },
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // SizedBox(height: 5.h),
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
                                  Image.asset(
                                    width: 41.w,
                                    height: 68.h,
                                    fit: BoxFit.cover,
                                    Assets.imagesLogoPng,
                                  ),
                                  SizedBox(height: 12.h),
                                  FittedBox(
                                    child: Text(
                                      "تسجيل الدخول",
                                      style: AppStyle.styleBold22(context),
                                    ),
                                  ),
                                  SizedBox(height: 8.h),
                                  Padding(
                                    padding: EdgeInsets.symmetric(
                                      horizontal: 30.w,
                                    ),
                                    child: Text(
                                      "مرحبا بك سجل دخولك الان لتكمل تجربتك معنا !",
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
                                            label: "البريد الالكتروني",
                                            hintText: "ادخل البريد الالكتروني",
                                          ),
                                          SizedBox(height: 25.h),

                                          // Phone Field

                                          // Password Field
                                          const BuildPasswordLabeled(),

                                          SizedBox(height: 10.h),

                                          GestureDetector(
                                            onTap: () {
                                              GoRouter.of(
                                                context,
                                              ).push(AppRouter.forgetPassword);
                                            },
                                            child: Text(
                                              "نسيت كلمة المرور؟",
                                              style:
                                                  AppStyle.styleRegular14(
                                                    context,
                                                  ).copyWith(
                                                    color: const Color(
                                                      0xFF6C6C89,
                                                    ),
                                                  ),
                                            ),
                                          ),

                                          // const Spacer(),
                                          SizedBox(height: 25.h),
                                          // Register Button
                                          CustomElevatedButton(
                                            verticalPadding: 12.h,
                                            child: Text(
                                              "تسجيل الدخول",
                                              style:
                                                  AppStyle.styleSemiBold20(
                                                    context,
                                                  ).copyWith(
                                                    color: AppColors.white,
                                                  ),
                                            ),
                                            onPressed: () {
                                              GoRouter.of(context).push(
                                                AppRouter
                                                    .selectingFromBottomNavBar,
                                              );
                                            },
                                          ),

                                          SizedBox(height: 4.h),

                                          const Center(
                                            child: TermsAndPrivacyText(
                                              text:
                                                  'بالضغط على تسجيل الدخول فإنت توافق على ',
                                            ),
                                          ),

                                          SizedBox(height: 50.h),

                                          const SocialLoginSection(),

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
