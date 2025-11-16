import 'package:ardualmuearid/config/widgets/build_form_labeled.dart';
import 'package:ardualmuearid/config/widgets/country_city_helper_widget.dart';
import 'package:ardualmuearid/config/widgets/custom_elevated_button.dart';
import 'package:ardualmuearid/config/widgets/custom_sliver_app_bar.dart';
import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/routing/app_router.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class AddAdvertisementFirstScreen extends StatefulWidget {
  const AddAdvertisementFirstScreen({super.key});

  @override
  State<AddAdvertisementFirstScreen> createState() =>
      _AddAdvertisementFirstScreenState();
}

class _AddAdvertisementFirstScreenState
    extends State<AddAdvertisementFirstScreen> {
  final TextEditingController countryController = TextEditingController();
  final TextEditingController cityController = TextEditingController();

  @override
  void dispose() {
    countryController.dispose();
    cityController.dispose();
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
              "اضافة اعلان",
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

          SliverToBoxAdapter(child: SizedBox(height: 30.h)),

          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 15.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  BuildFormLabeled(
                    style: AppStyle.styleRegular14(
                      context,
                    ).copyWith(fontFamily: "Almarai", color: Colors.black),
                    label: "اختر فئة الاعلان",
                    hintText: "ادخل فئة الاعلان الذي تريده",
                  ),

                  SizedBox(height: 25.h),

                  CountryStateCityWidget(
                    stateLabel: "اختر المحافظة",
                    countryLabel: "اختر الدولة التي تريد ان يظهر الاعلان بها",
                    stateHint: "اختر المحافظة",
                    stateValidator: "من فضلك اختر المحافظة",
                    labelStyle: AppStyle.styleRegular14(
                      context,
                    ).copyWith(fontFamily: "Almarai", color: Colors.black),
                    hintStyle: AppStyle.styleRegular14(
                      context,
                    ).copyWith(fontFamily: "Almarai", color: Colors.black),
                    countryController: countryController,
                    stateController: cityController,
                  ),
                ],
              ),
            ),
          ),

          SliverFillRemaining(
            hasScrollBody: false,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 20.h),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                mainAxisSize: MainAxisSize.min,
                children: [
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
                        Icon(
                          color: Colors.white,
                          Icons.arrow_forward_ios,
                          size: 20.sp,
                        ),
                      ],
                    ),
                    onPressed: () {
                      GoRouter.of(
                        context,
                      ).push(AppRouter.addAdvertisementSecondPage);
                    },
                  ),

                    SizedBox(height: 25.h),

                  CustomElevatedButton(
                    verticalPadding: 12.h,
                    gradient: const LinearGradient(
                      colors: [Color(0xFFE3E3E3), Color(0xFFE3E3E3)],
                    ),
                    child: Row(
                      children: [
                        Text(
                          "الخطوة السابقة",
                          style: AppStyle.styleSemiBold20(
                            context,
                          ).copyWith(color: const Color(0xFF6C6C89)),
                        ),
                        SizedBox(width: 10.w),
                        Icon(
                          color: const Color(0xFF6C6C89),
                          Icons.arrow_back_ios,
                          size: 20.sp,
                        ),
                      ],
                    ),
                    onPressed: () {
                      GoRouter.of(context).pop();
                    },
                  ),
                ],
              ),
            ),
          ),

          // SliverToBoxAdapter(
          //   child: SizedBox(height: screenWidth >= 800 ? 150.h : 135.h),
          // ),
          SliverToBoxAdapter(
            child: SizedBox(height: MediaQuery.of(context).viewInsets.bottom),
          ),
        ],
      ),
    );
  }
}
