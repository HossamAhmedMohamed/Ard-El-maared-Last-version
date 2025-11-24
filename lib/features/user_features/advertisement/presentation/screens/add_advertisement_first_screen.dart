

import 'package:ardualmuearid/config/widgets/custom_elevated_button.dart';
import 'package:ardualmuearid/config/widgets/custom_sliver_app_bar.dart';
import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/features/user_features/advertisement/presentation/widgets/countries_and_governorates_fields.dart';
import 'package:ardualmuearid/routing/app_router.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class AddAdvertisementFirstScreen extends StatefulWidget {
  const AddAdvertisementFirstScreen({
    super.key,
    this.categoryId,
    required this.type,
  });
  final String? categoryId;
  final String type;
  @override
  State<AddAdvertisementFirstScreen> createState() =>
      _AddAdvertisementFirstScreenState();
}

class _AddAdvertisementFirstScreenState
    extends State<AddAdvertisementFirstScreen> {
  List<Map<String, String>> selectedCountries = [];
  List<Map<String, String>> selectedStates = [];

  List<String> getCountryNames() {
    return selectedCountries.map((country) => country['name']!).toList();
  }

  List<String> getStateNames() {
    return selectedStates.map((state) => state['name']!).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAFAFA),
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(child: SizedBox(height: 10.h)),
          CustomSliverAppBar(
            appBarHeight: 60.h,
            title: Text(
              "اضافة اعلان",
                style: AppStyle.styleRegular16(context).copyWith(
              fontWeight: FontWeight.w700,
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
              child: CountriesAndGovernoratesFields(
                onCountriesChanged: (countries) {
                  setState(() {
                    selectedCountries = countries;
                  });
                },
                onStatesChanged: (states) {
                  setState(() {
                    selectedStates = states;
                  });
                },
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
                    gradient: LinearGradient(
                      colors:
                          selectedCountries.isEmpty || selectedStates.isEmpty
                          ? [Colors.grey, Colors.grey]
                          : [AppColors.accentBlue, AppColors.accentBlue],
                    ),
                    onPressed:
                        selectedCountries.isEmpty || selectedStates.isEmpty
                        ? () {}
                        : () {
                            GoRouter.of(context).push(
                              extra: {
                                "type": widget.type,
                                "categoryId": widget.categoryId,
                                "countries": getCountryNames(),
                                "cities": getStateNames(),
                              },
                              AppRouter.addAdvertisementSecondPage,
                            );
                          },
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
