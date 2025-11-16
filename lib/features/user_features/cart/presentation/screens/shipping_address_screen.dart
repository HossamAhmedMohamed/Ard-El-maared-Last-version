import 'package:ardualmuearid/config/widgets/build_form_labeled.dart';
import 'package:ardualmuearid/config/widgets/country_city_helper_widget.dart';
import 'package:ardualmuearid/config/widgets/custom_elevated_button_without_gradient.dart';
import 'package:ardualmuearid/config/widgets/custom_sliver_app_bar.dart';
import 'package:ardualmuearid/config/widgets/phone_form_field.dart';
import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class ShippingAddressScreen extends StatefulWidget {
  const ShippingAddressScreen({super.key});

  @override
  State<ShippingAddressScreen> createState() => _ShippingAddressScreenState();
}

class _ShippingAddressScreenState extends State<ShippingAddressScreen> {
  final TextEditingController firstNameController = TextEditingController();
  final TextEditingController lastNameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController _phoneNumberController = TextEditingController();
  final TextEditingController address1Controller = TextEditingController();
  final TextEditingController address2Controller = TextEditingController();
  final TextEditingController cityController = TextEditingController();
  final TextEditingController stateController = TextEditingController();
  final TextEditingController postcodeController = TextEditingController();
  final TextEditingController countryController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    firstNameController.dispose();
    lastNameController.dispose();
    emailController.dispose();
    _phoneNumberController.dispose();
    stateController.dispose();
    postcodeController.dispose();
    countryController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAFAFA),
      body: CustomScrollView(
        slivers: [
          CustomSliverAppBar(
            appBarHeight: 60.h,
            title: Text(
              "عنوان التوصيل",
              style: AppStyle.styleRegular16(
                context,
              ).copyWith(
                    fontFamily: "Almarai",
                fontWeight: FontWeight.w400, color: Colors.black),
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

          SliverToBoxAdapter(child: SizedBox(height: 20.h)),

          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 15.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "أدخل عنوان التوصيل",
                    style: AppStyle.styleBold20(
                      context,
                    ).copyWith(color: Colors.black, fontFamily: "Almarai"),
                  ),

                  SizedBox(height: 10.h),

                  Text(
                    "أدخل بياناتك بدقة لضمان توصيل الطلب في الوقت المحدد.",
                    style: AppStyle.styleRegular14(
                      context,
                    ).copyWith(color: Colors.black, fontFamily: "Almarai"),
                  ),
                ],
              ),
            ),
          ),

          SliverToBoxAdapter(child: SizedBox(height: 40.h)),

          SliverToBoxAdapter(
            child: Form(
              key: _formKey,
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 15.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Email Field
                    BuildFormLabeled(
                      controller: firstNameController,
                      label: "الاسم الأول",
                      hintText: "ادخل الاسم الأول",
                      validator: (value) {
                        if (value!.isEmpty) {
                          return "ادخل الاسم الأول";
                        }
                        return null;
                      },
                    ),
                    SizedBox(height: 25.h),
                
                    BuildFormLabeled(
                      controller: lastNameController,
                      label: "الاسم الاخير",
                      hintText: "ادخل الاسم الاخير",
                      validator: (value) {
                        if (value!.isEmpty) {
                          return "ادخل الاسم الاخير";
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
                      phoneController: _phoneNumberController,
                      validator: (value) {
                        if (value!.isEmpty) {
                          return "ادخل رقم الجوال";
                        }
                        return null;
                      },
                    ),
                
                    SizedBox(height: 25.h),
                
                    BuildFormLabeled(
                      controller: postcodeController,
                      label: "الرمز البريدي",
                      hintText: "ادخل الرمز البريدي",
                      validator: (value) {
                        if (value!.isEmpty) {
                          return "ادخل الرمز البريدي";
                        }
                        return null;
                      },
                    ),
                    SizedBox(height: 25.h),
                
                    CountryStateCityWidget(
                      countryController: countryController,
                      stateController: stateController,
                      stateValidator: "ادخل المدينة",
                    ),
                  ],
                ),
              ),
            ),
          ),

          SliverToBoxAdapter(child: SizedBox(height: 30.h)),

          SliverToBoxAdapter(
            child: CustomElevatedButtonWithoutGradient(
              elevation: 0,
              backgroundColor: AppColors.accentBlue,
              verticalPadding: 15.h,
              onPressed: () {
                if (!_formKey.currentState!.validate()) {
                  return;
                }
              },
              child: Text(
                "حفظ",
                style: AppStyle.styleBold16(
                  context,
                ).copyWith(color: Colors.white, fontFamily: "Almarai"),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
