import 'package:ardualmuearid/config/widgets/build_form_labeled.dart';
import 'package:ardualmuearid/config/widgets/custom_elevated_button_without_gradient.dart';
import 'package:ardualmuearid/config/widgets/custom_sliver_app_bar.dart';
import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/features/user_features/auth/features/forget_password/presentation/logic/cubit/reset_pass_cubit/reset_password_cubit.dart';
import 'package:ardualmuearid/routing/app_router.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:go_router/go_router.dart';

class ResetPasswordScreen extends StatefulWidget {
  const ResetPasswordScreen({super.key});

  @override
  State<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends State<ResetPasswordScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();

  @override
  void dispose() {
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }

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
                "انشاء كلمة مرور جديدة",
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
                "أنشئ كلمة مرور جديدة لحسابك احرص على أن تكون قوية.",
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
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    BuildPasswordLabeled(
                      controller: passwordController,
                      text: "كلمة المرور",
                      hintText: "ادخل كلمة المرور",
                      style: AppStyle.styleRegular14(context).copyWith(
                        color: Colors.black,
                        fontFamily: "Almarai",
                        fontWeight: FontWeight.w400,
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'يرجى إدخال كلمة المرور';
                        }
                        if (value.length < 8) {
                          return 'يجب أن تكون كلمة المرور 8 أحرف على الأقل';
                        }
                        return null;
                      },
                    ),

                    SizedBox(height: 25.h),

                    BuildPasswordLabeled(
                      controller: confirmPasswordController,
                      text: "تأكيد كلمة المرور",
                      hintText: "تأكيد  كلمة المرور",
                      style: AppStyle.styleRegular14(context).copyWith(
                        color: Colors.black,
                        fontFamily: "Almarai",
                        fontWeight: FontWeight.w400,
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'يرجى تأكيد كلمة المرور';
                        }
                        if (value != passwordController.text) {
                          return 'كلمتا المرور غير متطابقتين';
                        }
                        return null;
                      },
                    ),
                    SizedBox(height: 30.h),

                    BlocConsumer<ResetPasswordCubit, ResetPasswordState>(
                      listener: (context, state) {
                        if (state is ResetPasswordSuccess) {
                          Fluttertoast.showToast(
                            msg: state.message,
                            gravity: ToastGravity.TOP,
                            backgroundColor: Colors.green,
                            textColor: Colors.white,
                          );
                          GoRouter.of(
                            context,
                          ).pushNamed(AppRouter.successResetPassword);
                        }
                        if (state is ResetPasswordFailure) {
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
                          onPressed: state is ResetPasswordLoading
                              ? () {}
                              : () {
                                  if (!_formKey.currentState!.validate()) {
                                    return;
                                  }
                                  context
                                      .read<ResetPasswordCubit>()
                                      .resetPassword(
                                        newPassword: passwordController.text,
                                        confirmPassword:
                                            confirmPasswordController.text,
                                      );
                                },
                          child: state is ResetPasswordLoading
                              ? SizedBox(
                                  width: 20.w,
                                  height: 20.h,
                                  child: const CircularProgressIndicator(
                                    color: Colors.white,
                                  ),
                                )
                              : Text(
                                  "تأكيد كلمة المرور",
                                  style: AppStyle.styleBold16(context).copyWith(
                                    color: Colors.white,
                                    fontFamily: "Almarai",
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                        );
                      },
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
