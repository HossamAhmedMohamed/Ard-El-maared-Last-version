import 'package:ardualmuearid/config/widgets/custom_elevated_button.dart';
import 'package:ardualmuearid/config/widgets/custom_sliver_app_bar.dart';
import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/routing/app_router.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class AdvertisementTypes extends StatefulWidget {
  const AdvertisementTypes({super.key});

  @override
  State<AdvertisementTypes> createState() => _AdvertisementTypesState();
}

class _AdvertisementTypesState extends State<AdvertisementTypes> {
  int selectedQuestion = -1;

  List<String> ads = ["منصة", "منتج", "عقار"];
  List<String> adsEn = ["store", "product", "real-estate"];
  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.sizeOf(context).width;
    return CustomScrollView(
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
          actions: const [],
        ),

        SliverToBoxAdapter(child: SizedBox(height: 30.h)),

        SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 15.w),
            child: Text(
              "ما نوع الإعلان الذي تريد إنشاءه؟",
              style: AppStyle.styleBold16(context).copyWith(
                color: AppColors.black,
                fontWeight: FontWeight.w700,
                fontFamily: "Almarai",
              ),
            ),
          ),
        ),

        SliverToBoxAdapter(child: SizedBox(height: 20.h)),

        SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 15.w),
            child: Column(
              children: List.generate(ads.length, (index) {
                return GestureDetector(
                  onTap: () {
                    setState(() {
                      selectedQuestion = index;
                    });
                  },
                  child: Container(
                    margin: EdgeInsets.only(bottom: 20.h),
                    decoration: BoxDecoration(
                      color: selectedQuestion == index
                          ? const Color(0xFFDEEBFF)
                          : Colors.white,
                      borderRadius: BorderRadius.circular(12.r),
                      border: Border.all(
                        color: selectedQuestion == index
                            ? AppColors.accentBlue
                            : const Color(0xFFDEDEDE),
                        width: 1.w,
                      ),
                    ),
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: 15.w,
                        vertical: 10.h,
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 20.w,
                            height: 20.h,
                            padding: EdgeInsets.all(3.r),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: selectedQuestion == index
                                    ? AppColors.accentBlue
                                    : const Color(0xFFD1D1DB),
                                width: 1.5.w,
                              ),
                            ),
                            child: selectedQuestion == index
                                ? Container(
                                    width: 18.w,
                                    height: 18.h,
                                    decoration: const BoxDecoration(
                                      color: AppColors.accentBlue,
                                      shape: BoxShape.circle,
                                    ),
                                  )
                                : const SizedBox(),
                          ),

                          SizedBox(width: 10.w),
                          Text(
                            ads[index],
                            style: AppStyle.styleRegular16(context).copyWith(
                              color: Colors.black,
                              fontWeight: FontWeight.w400,
                              fontFamily: "Almarai",
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              }),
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
                    colors: selectedQuestion == -1
                        ? [Colors.grey, Colors.grey]
                        : [AppColors.accentBlue, AppColors.accentBlue],
                  ),
                  onPressed: selectedQuestion == -1
                      ? () {}
                      : () {
                          if (selectedQuestion == 1) {
                            GoRouter.of(
                              context,
                            ).push(AppRouter.advertisementCategoryIfProduct);
                          } else {
                            GoRouter.of(
                              context,
                            ).push(
                              extra: {
                                "categoryId": "",
                                "type": adsEn[selectedQuestion],
                              },
                              AppRouter.addAdvertisementFirstPage);
                          }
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

                SizedBox(height: screenWidth >= 800 ? 130.h : 120.h),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
