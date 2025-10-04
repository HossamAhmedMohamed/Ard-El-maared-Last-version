import 'dart:developer';
import 'package:ardualmuearid/config/widgets/build_form_labeled.dart';
import 'package:ardualmuearid/config/widgets/custom_elevated_button.dart';
import 'package:ardualmuearid/config/widgets/phone_form_field.dart';
import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_images.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/features/user_features/auth/features/normal_login_and_register/presentation/widgets/privacy_policy.dart';
import 'package:ardualmuearid/features/user_features/auth/features/normal_login_and_register/presentation/widgets/social_selection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../../../../routing/app_router.dart';

class BuyerRegisterScreen extends StatefulWidget {
  const BuyerRegisterScreen({super.key});

  @override
  State<BuyerRegisterScreen> createState() => _BuyerRegisterScreenState();
}

class _BuyerRegisterScreenState extends State<BuyerRegisterScreen> {
  final phoneController = TextEditingController();

  bool isHidden = true;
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
                        "هل لديك حساب بالفعل؟",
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
                          "تسجيل الدخول",
                          style: AppStyle.styleRegular14(context).copyWith(
                            fontFamily: "IBM Plex Sans Arabic",
                            color: Colors.white,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        onPressed: () {
                          GoRouter.of(context).push(AppRouter.login);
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
                                      "سجّل الآن كمشتري",
                                      style: AppStyle.styleBold22(context),
                                    ),
                                  ),
                                  SizedBox(height: 8.h),
                                  Padding(
                                    padding: EdgeInsets.symmetric(
                                      horizontal: 30.w,
                                    ),
                                    child: Text(
                                      "ادخل البيانات التالية لانشاء حساب جديد، ابدء الان انه مجاني!",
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
                                          // Username Field
                                          const BuildFormLabeled(
                                            label: "اسم المستخدم",
                                            hintText: "ادخل اسم المستخدم",
                                          ),
                                          SizedBox(height: 25.h),

                                          // Email Field
                                          const BuildFormLabeled(
                                            label: "البريد الالكتروني",
                                            hintText: "ادخل البريد الالكتروني",
                                          ),
                                          SizedBox(height: 25.h),

                                          // Phone Field
                                          PhoneFormField(
                                            phoneController: phoneController,
                                          ),
                                          SizedBox(height: 25.h),

                                          // Password Field
                                          const BuildPasswordLabeled(),

                                          // const Spacer(),
                                          SizedBox(height: 15.h),
                                          // Register Button
                                          CustomElevatedButton(
                                            verticalPadding: 12.h,
                                            child: Text(
                                              "تسجيل مستخدم جديد",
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
                                              log(
                                                "phoneController.text ${phoneController.text}",
                                              );
                                            },
                                          ),

                                          SizedBox(height: 4.h),

                                          const Center(
                                            child: TermsAndPrivacyText(
                                              text:
                                                  'بالضغط على تسجيل مستخدم جديد، فإنت توافق على ',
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
