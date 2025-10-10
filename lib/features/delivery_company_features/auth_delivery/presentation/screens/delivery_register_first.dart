import 'package:ardualmuearid/config/widgets/build_form_labeled.dart';
import 'package:ardualmuearid/config/widgets/country_city_helper_widget.dart';
import 'package:ardualmuearid/config/widgets/custom_elevated_button.dart';
import 'package:ardualmuearid/config/widgets/custom_text_form_field.dart';
import 'package:ardualmuearid/config/widgets/phone_form_field.dart';
import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_images.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/features/merchant_features/auth_merchant/presentation/widgets/store_address_form.dart';
import 'package:ardualmuearid/routing/app_router.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class DeliveryRegisterFirstPage extends StatelessWidget {
  const DeliveryRegisterFirstPage({super.key});

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: AppColors.white,
      body: SizedBox(
        height: double.infinity,
        width: double.infinity,
        child: Stack(
          children: [
            Container(
              width: double.infinity,
              height: screenHeight * 0.22,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFFA8D5A8), AppColors.accentDarkBlue],

                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                ),
              ),
              child: Image.asset(
                Assets.imagesMerchantRegisterTopPhotoRemovebgPreview,
                fit: BoxFit.contain,

                color: Colors.white.withAlpha(150),
                // color: Colors.white.withOpacity(0.55),
                colorBlendMode: BlendMode.modulate,
              ),
            ),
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

                                  FittedBox(
                                    child: Text(
                                      "1- ادخل بيانات شركة الشحن ️",
                                      style: AppStyle.styleBold22(context),
                                    ),
                                  ),
                                  SizedBox(height: 8.h),
                                  Padding(
                                    padding: EdgeInsets.symmetric(
                                      horizontal: 30.w,
                                    ),
                                    child: Text(
                                      "يُرجى إدخال بياناتك لنتمكّن من التواصل معك وتأكيد حسابك",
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
                                            label: "اسم شركة الشحن",
                                            hintText: "ادخل اسم شركة الشحن",
                                          ),
                                          SizedBox(height: 25.h),

                                          const BuildFormLabeled(
                                            label:
                                                "البريد الالكتروني لشركة الشحن",
                                            hintText:
                                                "ادخل البريد الالكتروني لشركة الشحن",
                                          ),
                                          SizedBox(height: 25.h),

                                          PhoneFormField(
                                            phoneController:
                                                TextEditingController(),
                                          ),
                                          SizedBox(height: 25.h),

                                          const StoreAddressForm(
                                            label: "عنوان شركة الشحن",
                                            hintText: "ادخل عنوان شركة الشحن",
                                          ),
                                          SizedBox(height: 25.h),

                                          Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Row(
                                                children: [
                                                  Text(
                                                    "نبذة عن شركه الشحن",
                                                    style:
                                                        AppStyle.styleRegular14(
                                                          context,
                                                        ).copyWith(
                                                          fontWeight:
                                                              FontWeight.w500,
                                                          fontFamily:
                                                              "IBM Plex Sans Arabic",
                                                          color:
                                                              AppColors.black,
                                                        ),
                                                  ),
                                                  SizedBox(width: 5.w),
                                                  Text(
                                                    "*",
                                                    style:
                                                        AppStyle.styleRegular14(
                                                          context,
                                                        ).copyWith(
                                                          fontWeight:
                                                              FontWeight.w500,
                                                          fontFamily:
                                                              "IBM Plex Sans Arabic",
                                                          color: AppColors
                                                              .primaryColor,
                                                        ),
                                                  ),
                                                ],
                                              ),
                                              SizedBox(height: 8.h),
                                              CustomTextFormField(
                                                hintText: "نص تجريبي",
                                                maxLines: 7,
                                                maxLength: null,
                                                validator: (value) {
                                                  if (value == null ||
                                                      value.isEmpty) {
                                                    return "من فضلك ادخل نص تجريبي";
                                                  }
                                                  return null;
                                                },
                                              ),
                                            ],
                                          ),
                                          SizedBox(height: 25.h),

                                          CustomElevatedButton(
                                            verticalPadding: 12.h,
                                            gradient: const LinearGradient(
                                              colors: [
                                                AppColors.accentBlue,
                                                AppColors.accentBlue,
                                              ],
                                            ),
                                            child: Row(
                                              children: [
                                                Text(
                                                  "الخطوة التالي",
                                                  style:
                                                      AppStyle.styleSemiBold20(
                                                        context,
                                                      ).copyWith(
                                                        color: AppColors.white,
                                                      ),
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
                                              GoRouter.of(context).push(
                                                AppRouter
                                                    .deliveryRegisterSecondPage,
                                              );
                                            },
                                          ),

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
