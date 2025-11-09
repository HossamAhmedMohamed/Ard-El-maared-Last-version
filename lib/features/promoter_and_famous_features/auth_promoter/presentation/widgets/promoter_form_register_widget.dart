import 'package:ardualmuearid/config/widgets/build_form_labeled.dart';
import 'package:ardualmuearid/config/widgets/country_city_helper_widget.dart';
import 'package:ardualmuearid/config/widgets/custom_elevated_button.dart';
import 'package:ardualmuearid/config/widgets/phone_form_field.dart';
import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/features/promoter_and_famous_features/auth_promoter/presentation/logic/cubit/promoter_register_cubit/promoter_register_cubit.dart';
import 'package:ardualmuearid/routing/app_router.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:go_router/go_router.dart';

class PromoterRegisterFormWidget extends StatefulWidget {
  const PromoterRegisterFormWidget({super.key});

  @override
  State<PromoterRegisterFormWidget> createState() =>
      _PromoterRegisterFormWidgetState();
}

class _PromoterRegisterFormWidgetState
    extends State<PromoterRegisterFormWidget> {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();
  final TextEditingController fullNameController = TextEditingController();
  final TextEditingController countryController = TextEditingController();
  final TextEditingController stateController = TextEditingController();
  final TextEditingController instagramController = TextEditingController();
  final TextEditingController facebookController = TextEditingController();
  final TextEditingController tiktokController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Form(
      key: formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Email Field
          BuildFormLabeled(
            controller: fullNameController,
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
            phoneController: phoneController,
            validator: (value) {
              if (value!.isEmpty) {
                return "ادخل رقم الهاتف";
              }
              return null;
            },
          ),
          SizedBox(height: 25.h),

          CountryStateCityWidget(
            countryController: countryController,
            stateController: stateController,
          ),

          SizedBox(height: 25.h),

          BuildFormLabeled(
            controller: instagramController,
            label: "لينك الانستجرام",
            hintText: "لينك الانستجرام الخاص بك",
            validator: (value) {
              if (value!.isEmpty) {
                return "ادخل لينك الانستجرام";
              }
              return null;
            },
          ),

          SizedBox(height: 25.h),

          BuildFormLabeled(
            controller: facebookController,
            label: "لينك الفيس بوك",
            hintText: "ادخل لينك الفيس بوك الخاص بك",
            validator: (value) {
              if (value!.isEmpty) {
                return "ادخل لينك الفيس بوك";
              }
              return null;
            },
          ),

          SizedBox(height: 25.h),

          BuildFormLabeled(
            controller: tiktokController,
            label: "لينك التيك توك",
            hintText: "ادخل لينك التيك توك الخاص بك",
            validator: (value) {
              if (value!.isEmpty) {
                return "ادخل لينك التيك توك";
              }
              return null;
            },
          ),
          SizedBox(height: 25.h),

          BlocConsumer<PromoterRegisterCubit, PromoterRegisterState>(
            listener: (context, state) {
              if (state is PromoterRegisterSuccess) {
                Fluttertoast.showToast(
                  msg: state.response.message,
                  gravity: ToastGravity.TOP,
                  backgroundColor: Colors.blue,
                  textColor: Colors.white,
                  fontSize: 16.0,
                );

                GoRouter.of(context).push(AppRouter.promoterPendingRegister);
              }
              if (state is PromoterRegisterError) {
                Fluttertoast.showToast(
                  msg: state.error.message,
                  gravity: ToastGravity.TOP,
                  backgroundColor: Colors.red,
                  textColor: Colors.white,
                  fontSize: 16.0,
                );
              }
            },
            builder: (context, state) {
              return CustomElevatedButton(
                verticalPadding: 12.h,
                gradient: const LinearGradient(
                  colors: [AppColors.accentBlue, AppColors.accentBlue],
                ),
                child: state is PromoterRegisterLoading
                    ? Center(
                        child: SizedBox(
                          height: 20.h,
                          width: 20.w,
                          child: const CircularProgressIndicator(
                            color: AppColors.white,
                          ),
                        ),
                      )
                    : Row(
                        children: [
                          Text(
                            "ارسال بياناتك",
                            style: AppStyle.styleSemiBold20(
                              context,
                            ).copyWith(color: AppColors.white),
                          ),
                          SizedBox(width: 10.w),
                          Icon(
                            color: Colors.white,
                            Icons.arrow_forward_ios,
                            size: 20.sp,
                          ),
                        ],
                      ),

                onPressed: () {
                  if (!formKey.currentState!.validate()) {
                    return;
                  }
                  context.read<PromoterRegisterCubit>().registerPromoter(
                    fullName: fullNameController.text,
                    email: emailController.text,
                    phone: phoneController.text,
                    password: passwordController.text,
                    confirmPassword: confirmPasswordController.text,
                    countryCode: countryController.text,
                    cityCode: stateController.text,
                    instagramHandle: instagramController.text,
                    tiktokHandle: tiktokController.text,
                    facebookHandle: facebookController.text,
                  );
                },
              );
            },
          ),

          SizedBox(height: 20.h),
        ],
      ),
    );
  }
}
