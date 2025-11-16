import 'package:ardualmuearid/config/widgets/custom_elevated_button.dart';
import 'package:ardualmuearid/config/widgets/custom_sliver_app_bar.dart';
import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/features/user_features/advertisement/data/models/advertisement_payment_model.dart';
import 'package:ardualmuearid/routing/app_router.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class AdvertisementPaymentTypes extends StatefulWidget {
  const AdvertisementPaymentTypes({super.key});

  @override
  State<AdvertisementPaymentTypes> createState() =>
      _AdvertisementPaymentTypesState();
}

class _AdvertisementPaymentTypesState extends State<AdvertisementPaymentTypes> {
  List<AdvertisementPaymentModel> types = [
    AdvertisementPaymentModel(
      title: "إعلان مميز",
      description: "(أعلى الصفحة – يظهر أولًا)",
      price: "30",
      onTap: () {},
    ),

    AdvertisementPaymentModel(
      title: "إعلان في السلايدر",
      description: "(أعلى الصفحة – يظهر أولًا)",
      price: "20",
      onTap: () {},
    ),

    AdvertisementPaymentModel(
      title: "إعلان عادي",
      description: "يظهر ضمن القائمة",
      price: "10",
      onTap: () {},
    ),
  ];

  int selectedIndex = -1;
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
              child: Text(
                "اختر خطة الإعلان المناسبة",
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
                children: List.generate(types.length, (index) {
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedIndex = index;
                      });
                      types[index].onTap();
                    },
                    child: Container(
                      margin: EdgeInsets.only(bottom: 20.h),
                      decoration: BoxDecoration(
                        color: selectedIndex == index
                            ? const Color(0xFFDEEBFF)
                            : Colors.white,
                        borderRadius: BorderRadius.circular(12.r),
                        border: Border.all(
                          color: selectedIndex == index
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
                                  color: selectedIndex == index
                                      ? AppColors.accentBlue
                                      : const Color(0xFFD1D1DB),
                                  width: 1.5.w,
                                ),
                              ),
                              child: selectedIndex == index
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

                            SizedBox(width: 15.w),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    types[index].title,
                                    style: AppStyle.styleRegular16(context)
                                        .copyWith(
                                          color: Colors.black,
                                          fontWeight: FontWeight.w700,
                                          fontFamily: "Almarai",
                                        ),
                                  ),

                                  SizedBox(height: 5.h),

                                  Text(
                                    types[index].description,
                                    style: AppStyle.styleRegular16(context)
                                        .copyWith(
                                          color: const Color(0xFF6C6C89),
                                          fontWeight: FontWeight.w400,
                                          fontFamily: "Almarai",
                                        ),
                                  ),
                                ],
                              ),
                            ),

                            Row(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Text(
                                  "KWD",
                                  style: AppStyle.styleRegular16(context)
                                      .copyWith(
                                        color: AppColors.accentBlue,

                                        fontFamily: "Almarai",
                                      ),
                                ),

                                SizedBox(width: 5.w),

                                Text(
                                  types[index].price.toString(),
                                  style: AppStyle.styleBold20(context).copyWith(
                                    color: AppColors.accentBlue,
                                    fontWeight: FontWeight.w700,
                                    fontFamily: "Almarai",
                                  ),
                                ),
                              ],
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
                      ).push(AppRouter.addAdvertisementFirstPage);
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
