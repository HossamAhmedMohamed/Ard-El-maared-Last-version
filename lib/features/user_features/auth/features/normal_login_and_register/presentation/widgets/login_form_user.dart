import 'package:ardualmuearid/config/widgets/build_form_labeled.dart';
import 'package:ardualmuearid/config/widgets/custom_elevated_button.dart';
import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/features/user_features/auth/features/normal_login_and_register/presentation/logic/cubit/login_cubit/login_cubit.dart';
import 'package:ardualmuearid/features/user_features/auth/features/normal_login_and_register/presentation/widgets/privacy_policy.dart';
import 'package:ardualmuearid/features/user_features/auth/features/normal_login_and_register/presentation/widgets/social_selection.dart';
import 'package:ardualmuearid/routing/app_router.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:go_router/go_router.dart';

class LoginFormUser extends StatefulWidget {
  const LoginFormUser({super.key});

  @override
  State<LoginFormUser> createState() => _LoginFormUserState();
}

class _LoginFormUserState extends State<LoginFormUser> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Email Field
          BuildFormLabeled(
            controller: emailController,
            label: "البريد الالكتروني",
            hintText: "ادخل البريد الالكتروني",
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'يرجى إدخال البريد الإلكتروني';
              }
              // Simple email validation
              if (!RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(value)) {
                return 'يرجى إدخال بريد إلكتروني صالح';
              }
              return null;
            },
          ),
          SizedBox(height: 25.h),

          // Phone Field

          // Password Field
          BuildPasswordLabeled(
            controller: passwordController,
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

          SizedBox(height: 10.h),

          GestureDetector(
            onTap: () {
              GoRouter.of(context).push(AppRouter.forgetPassword);
            },
            child: Text(
              "نسيت كلمة المرور؟",
              style: AppStyle.styleRegular14(
                context,
              ).copyWith(color: const Color(0xFF6C6C89)),
            ),
          ),

          // const Spacer(),
          SizedBox(height: 25.h),
          // Register Button
          BlocConsumer<LoginCubit, LoginState>(
            listener: (context, state) {
              if (state is LoginFailure) {
                final message = state.error.message;
                Fluttertoast.showToast(
                  gravity: ToastGravity.TOP,
                  backgroundColor: Colors.red,
                  textColor: Colors.white,
                  msg: message,
                );
              }
              if (state is LoginSuccess) {
                if (state.data.role == "celebrity") {
                    GoRouter.of(context).go(AppRouter.promoterSelectingFromBottomNavBar);
                }
                else{
                  GoRouter.of(context).go(AppRouter.selectingFromBottomNavBar);
                }
                
              }
            },
            builder: (context, state) {
              return CustomElevatedButton(
                verticalPadding: 12.h,
                onPressed: state is LoginLoading
                    ? () {}
                    : () {
                        if (!_formKey.currentState!.validate()) {
                          return;
                        }
                        context.read<LoginCubit>().login(
                          email: emailController.text,
                          password: passwordController.text,
                        );
                      },
                child: state is LoginLoading
                    ? SizedBox(
                        height: 20.h,
                        width: 20.w,
                        child: const CircularProgressIndicator(
                          color: Colors.white,
                        ),
                      )
                    : Text(
                        "تسجيل الدخول",
                        style: AppStyle.styleSemiBold20(
                          context,
                        ).copyWith(color: AppColors.white),
                      ),
              );
            },
          ),

          SizedBox(height: 4.h),

          const Center(
            child: TermsAndPrivacyText(
              text: 'بالضغط على تسجيل الدخول فإنت توافق على ',
            ),
          ),

          SizedBox(height: 50.h),

          // const SocialLoginSection(),

          // SizedBox(height: 20.h),
        ],
      ),
    );
  }
}
