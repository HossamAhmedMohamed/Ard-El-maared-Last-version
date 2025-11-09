import 'package:ardualmuearid/config/widgets/custom_elevated_button_without_gradient.dart';
import 'package:ardualmuearid/config/widgets/custom_sliver_app_bar.dart';
import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/features/user_features/auth/features/forget_password/presentation/logic/cubit/verify_code_cubit/verify_code_cubit.dart';
import 'package:ardualmuearid/features/user_features/auth/features/forget_password/presentation/widgets/verify_code_timer_widget.dart';
import 'package:ardualmuearid/routing/app_router.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:go_router/go_router.dart';
import 'package:pinput/pinput.dart';

class VerifyCodeScreen extends StatefulWidget {
  const VerifyCodeScreen({super.key});

  @override
  State<VerifyCodeScreen> createState() => _VerifyCodeScreenState();
}

class _VerifyCodeScreenState extends State<VerifyCodeScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController pinController = TextEditingController();

  @override
  void dispose() {
    pinController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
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
                "تحقق من بريدك الإلكتروني",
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
              padding: EdgeInsets.only(right: 15.w, left: 20.w),
              child: Text(
                "أرسلنا إليك رسالة تحتوي علي كود لإعادة تعيين كلمة المرور.",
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
              key: _formKey,
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 15.w),
                child: Column(
                  // crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Directionality(
                      textDirection: TextDirection.ltr,
                      child: Pinput(
                        mainAxisAlignment: screenWidth >= 600
                            ? MainAxisAlignment.center
                            : MainAxisAlignment.spaceBetween,
                        controller: pinController,
                        length: 4,

                        defaultPinTheme: PinTheme(
                          margin: screenWidth >= 600
                              ? EdgeInsets.symmetric(horizontal: 10.w)
                              : EdgeInsets.zero,
                          width: 79.w,
                          height: 75.h,
                          textStyle: AppStyle.styleBold35(context).copyWith(
                            color: const Color(0xFF6C6C89),
                            fontWeight: FontWeight.w700,
                            fontFamily: "Almarai",
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12.r),
                            border: Border.all(
                              color: const Color(0xFFDEDEDE),
                              width: 1.w,
                            ),
                          ),
                        ),
                        focusedPinTheme: PinTheme(
                          margin: screenWidth >= 600
                              ? EdgeInsets.symmetric(horizontal: 10.w)
                              : EdgeInsets.zero,
                          width: 79.w,
                          height: 75.h,
                          textStyle: AppStyle.styleBold35(context).copyWith(
                            color: const Color(0xFF6C6C89),
                            fontWeight: FontWeight.w700,
                            fontFamily: "Almarai",
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12.r),
                            border: Border.all(
                              color: AppColors.accentBlue,
                              width: 1.w,
                            ),
                          ),
                        ),
                        submittedPinTheme: PinTheme(
                          margin: screenWidth >= 600
                              ? EdgeInsets.symmetric(horizontal: 10.w)
                              : EdgeInsets.zero,
                          width: 79.w,
                          height: 75.h,
                          textStyle: AppStyle.styleBold35(context).copyWith(
                            color: const Color(0xFF6C6C89),
                            fontWeight: FontWeight.w700,
                            fontFamily: "Almarai",
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFFDEEBFF).withAlpha(100),
                            borderRadius: BorderRadius.circular(12.r),
                            border: Border.all(
                              color: AppColors.accentBlue,
                              width: 1.w,
                            ),
                          ),
                        ),
                        onCompleted: (pin) {},
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'يرجى إدخال الكود';
                          }
                          return null;
                        },
                      ),
                    ),
                    SizedBox(height: 30.h),

                    BlocConsumer<VerifyCodeCubit, VerifyCodeState>(
                      listener: (context, state) {
                        if (state is VerifyCodeSuccess) {
                          Fluttertoast.showToast(
                            msg: state.message,
                            gravity: ToastGravity.TOP,
                            backgroundColor: Colors.green,
                            textColor: Colors.white,
                          );
                          GoRouter.of(context).pushReplacement(AppRouter.resetPassword);
                        }

                        if (state is VerifyCodeFailure) {
                          Fluttertoast.showToast(
                            msg: state.error.message,
                            gravity: ToastGravity.TOP,
                            backgroundColor: Colors.red,
                            textColor: Colors.white,
                          );
                        }
                      },
                      builder: (context, state) {
                        return CustomElevatedButtonWithoutGradient(
                          backgroundColor: AppColors.accentBlue,
                          verticalPadding: 13.h,
                          elevation: 0,
                          onPressed:
                           state is VerifyCodeLoading
                              ? () {}
                              : () {
                                  if (!_formKey.currentState!.validate()) {
                                    return;
                                  }
                                  context.read<VerifyCodeCubit>().verifyCode(
                                    code: pinController.text,
                                  );
                                },
                          child: state is VerifyCodeLoading
                              ? SizedBox(
                                  width: 20.w,
                                  height: 20.h,
                                  child: const CircularProgressIndicator(
                                    color: Colors.white,
                                  ),
                                )
                              : Text(
                                  "التحقق من الكود",
                                  style: AppStyle.styleBold16(context).copyWith(
                                    color: Colors.white,
                                    fontFamily: "Almarai",
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                        );
                      },
                    ),

                    SizedBox(height: 20.h),
                    const ResendTimerWidget(),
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
