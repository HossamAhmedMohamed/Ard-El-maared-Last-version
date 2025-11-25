import 'package:ardualmuearid/config/widgets/build_form_labeled.dart';
import 'package:ardualmuearid/config/widgets/countries.dart';
import 'package:ardualmuearid/config/widgets/country_city_helper_widget.dart';
import 'package:ardualmuearid/config/widgets/custom_elevated_button.dart';
import 'package:ardualmuearid/config/widgets/phone_form_field.dart';
import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/routing/app_router.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class MerchantRegisterFormFirstPage extends StatefulWidget {
  const MerchantRegisterFormFirstPage({super.key});

  @override
  State<MerchantRegisterFormFirstPage> createState() =>
      _MerchantRegisterFormFirstPageState();
}

class _MerchantRegisterFormFirstPageState
    extends State<MerchantRegisterFormFirstPage> {
  bool isPasswordVisible = false;
  bool isConfirmPasswordVisible = false;
  final formKey = GlobalKey<FormState>();
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController countryController = TextEditingController();
  final TextEditingController stateController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    countryController.dispose();
    stateController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Email Field
          BuildFormLabeled(
            controller: nameController,
            label: "الاسم",
            hintText: "ادخل اسم المستخدم",
            validator: (value) {
              if (value!.isEmpty) {
                return "ادخل اسم المستخدم";
              }
              return null;
            },
          ),
          SizedBox(height: 25.h),

          BuildFormLabeled(
            controller: emailController,
            label: "البريد الالكتروني",
            hintText: "ادخل البريد الالكتروني",
            validator: (value) {
              if (value!.isEmpty) {
                return "ادخل البريد الالكتروني";
              }
              return null;
            },
          ),
          SizedBox(height: 25.h),

          PhoneFormField(
            validator: (value) {
              if (value!.isEmpty) {
                return "ادخل رقم الهاتف";
              }
              return null;
            },
            phoneController: phoneController,
          ),

          SizedBox(height: 25.h),
          BuildFormLabeled(
            maxLines: 1,
            obscureText: !isPasswordVisible,
            suffixIcon: GestureDetector(
              onTap: () {
                setState(() {
                  isPasswordVisible = !isPasswordVisible;
                });
              },
              child: Icon(
                isPasswordVisible ? Icons.visibility_off : Icons.visibility,
              ),
            ),
            controller: passwordController,
            label: "كلمة المرور",
            hintText: "ادخل كلمة المرور",
            validator: (value) {
              if (value!.isEmpty) {
                return "ادخل كلمة المرور";
              }
              return null;
            },
          ),
          SizedBox(height: 25.h),

          BuildFormLabeled(
            controller: confirmPasswordController,
            obscureText: !isConfirmPasswordVisible,
            maxLines: 1,
            suffixIcon: GestureDetector(
              onTap: () {
                setState(() {
                  isConfirmPasswordVisible = !isConfirmPasswordVisible;
                });
              },
              child: Icon(
                isConfirmPasswordVisible
                    ? Icons.visibility_off
                    : Icons.visibility,
              ),
            ),
            label: "تاكيد كلمة المرور",
            hintText: "تاكيد كلمة المرور",
            validator: (value) {
              if (value!.isEmpty) {
                return "ادخل  كلمة المرور";
              }
              if (value != passwordController.text) {
                return "كلمة المرور غير متطابقة";
              }
              return null;
            },
          ),
          SizedBox(height: 25.h),

          CountryStateCityWidget(
            countryController: countryController,
            stateValidator: "ادخل المدينة",
            stateController: stateController,
          ),
          // SizedBox(height: 25.h),

          // const BuildFormLabeled(
          //   label: "البريد الالكتروني",
          //   hintText: "ادخل البريد الالكتروني",
          // ),
          SizedBox(height: 25.h),

          CustomElevatedButton(
            verticalPadding: 12.h,
            gradient: const LinearGradient(
              colors: [AppColors.accentBlue, AppColors.accentBlue],
            ),
            child: Row(
              children: [
                Text(
                  "الخطوة التالي",
                  style: AppStyle.styleSemiBold20(
                    context,
                  ).copyWith(color: AppColors.white),
                ),
                SizedBox(width: 10.w),
                Icon(color: Colors.white, Icons.arrow_forward_ios, size: 20.sp),
              ],
            ),
            onPressed: () {
              if (!formKey.currentState!.validate()) {
                return;
              } else {
                GoRouter.of(context).push(
                  extra: {
                    "name": nameController.text,
                    "email": emailController.text,
                    "phone": phoneController.text,
                    "password": passwordController.text,
                    "confirmPassword": confirmPasswordController.text,
                    "countryCode": countryController.text,
                    "country":
                        countries[countryController.text] ??
                        countryController.text,
                    "state": stateController.text,
                  },
                  AppRouter.chooseDeliveryCompanyScreen,
                );
              }
            },
          ),

          SizedBox(height: 20.h),
        ],
      ),
    );
  }
}
