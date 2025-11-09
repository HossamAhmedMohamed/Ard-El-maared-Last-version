 

import 'package:ardualmuearid/config/widgets/build_form_labeled.dart';
import 'package:ardualmuearid/config/widgets/custom_elevated_button.dart';
import 'package:ardualmuearid/config/widgets/phone_form_field.dart';
import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/features/user_features/auth/features/normal_login_and_register/presentation/logic/cubit/register_cubit/register_cubit.dart';
import 'package:ardualmuearid/features/user_features/auth/features/normal_login_and_register/presentation/widgets/privacy_policy.dart';
import 'package:ardualmuearid/features/user_features/auth/features/normal_login_and_register/presentation/widgets/social_selection.dart';
import 'package:ardualmuearid/routing/app_router.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:go_router/go_router.dart';

class RegisterFormUser extends StatefulWidget {
  const RegisterFormUser({super.key});

  @override
  State<RegisterFormUser> createState() => _RegisterFormUserState();
}

class _RegisterFormUserState extends State<RegisterFormUser> {
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController usernameController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    phoneController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    emailController.dispose();
    usernameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Username Field
          BuildFormLabeled(
            controller: usernameController,
            label: "اسم المستخدم",
            hintText: "ادخل اسم المستخدم",
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'يرجى إدخال اسم المستخدم';
              }
              return null;
            },
          ),
          SizedBox(height: 25.h),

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
          PhoneFormField(
            phoneController: phoneController,
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'يرجى إدخال رقم الهاتف';
              }
              return null;
            },
          ),
          SizedBox(height: 25.h),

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

          SizedBox(height: 25.h),

          BuildPasswordLabeled(
            controller: confirmPasswordController,
            text: "تأكيد كلمة المرور",
            hintText: "تأكيد  كلمة المرور",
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

          // const Spacer(),
          SizedBox(height: 15.h),
          // Register Button
          BlocConsumer<RegisterCubit, RegisterState>(
            listener: (context, state) {
              if (state is RegisterFailure) {
                final message = state.error.message;
                Fluttertoast.showToast(
                  gravity: ToastGravity.TOP,
                  backgroundColor: Colors.red,
                  textColor: Colors.white,
                  msg: message,
                );
              }
              if (state is RegisterSuccess) {
                Fluttertoast.showToast(
                  gravity: ToastGravity.TOP,
                  backgroundColor: Colors.green,
                  textColor: Colors.white,
                  msg: "تم التسجيل بنجاح",
                );
                GoRouter.of(context).go(AppRouter.login);
              }
            },
            builder: (context, state) {
              return CustomElevatedButton(
                verticalPadding: 12.h,
                onPressed: state is RegisterLoading ? (){} : () {
                  if (!_formKey.currentState!.validate()) {
                    return;
                  }
                  context.read<RegisterCubit>().register(
                    username: usernameController.text,
                    email: emailController.text,
                    phone: phoneController.text,
                    password: passwordController.text,
                    confirmPassword: confirmPasswordController.text,
                  );
                },
                child: state is RegisterLoading
                    ? SizedBox(
                        width: 20.w,
                        height: 20.h,
                        child: const CircularProgressIndicator(
                          color: Colors.white,
                        ),
                      )
                    : Text(
                        "تسجيل مستخدم جديد",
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
              text: 'بالضغط على تسجيل مستخدم جديد، فإنت توافق على ',
            ),
          ),

          SizedBox(height: 50.h),

          const SocialLoginSection(),

          SizedBox(height: 20.h),
        ],
      ),
    );
  }
}
