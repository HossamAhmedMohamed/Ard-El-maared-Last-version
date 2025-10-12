import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_images.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class FastDeliverySummary extends StatelessWidget {
  const FastDeliverySummary({super.key, required this.screenWidth, this.widget});

  final double screenWidth;
  final Widget? widget;
  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 15.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        SvgPicture.asset(
                          Assets.imagesTarweeg,
                          width: 26.w,
                          height: 26.h,
                          fit: BoxFit.contain,
                          color: AppColors.accentBlue,
                        ),
                        SizedBox(width: 10.w),

                        Text(
                          "إدارة الشحن",
                          style: AppStyle.styleSemiBold20(context).copyWith(
                            color: Colors.black,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),

                    SizedBox(height: 8.h),

                    Text(
                      " ملخص سريع لهذا الشهر",
                      style: AppStyle.styleRegular15(context).copyWith(
                        color: const Color(0xFF6C6C89),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),

                if (widget != null) widget!,
              ],
            ),

            SizedBox(height: 20.h),

            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12.r),
                border: Border.all(color: const Color(0xFFD1D1DB), width: 1.w),
              ),

              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: 20.w,
                      vertical: 15.h,
                    ),
                    child: Column(
                      children: [
                        Text(
                          "أرباحي",
                          style: AppStyle.styleSemiBold20(context).copyWith(
                            color: const Color(0xFF3F3D56),
                            fontWeight: FontWeight.w500,
                          ),
                        ),

                        SizedBox(height: 2.h),

                        Text(
                          textDirection: TextDirection.ltr,
                          "12.000 RS",
                          style: AppStyle.styleSemiBold20(context).copyWith(
                            color: AppColors.accentBlue,
                            fontWeight: FontWeight.w500,
                          ),
                        ),

                        SizedBox(height: 16.h),

                        Row(
                          children: [
                            Text(
                              textDirection: TextDirection.ltr,
                              "8 %",
                              style: AppStyle.styleRegular14(context).copyWith(
                                color: const Color(0xFF008000),
                                fontWeight: FontWeight.w500,
                              ),
                            ),

                            SizedBox(width: 8.w),

                            SvgPicture.asset(
                              Assets.imagesPriceAuction,
                              width: 16.w,
                              height: 16.h,
                              fit: BoxFit.contain,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  Column(
                    children: [
                      Padding(
                        padding: EdgeInsets.symmetric(vertical: 15.h),
                        child: Container(
                          color: const Color(0xFFDEDEDE),
                          width: screenWidth >= 800 ? 2.w : 1.w,
                          height: screenWidth >= 800 ? 160.h : 100.h,
                        ),
                      ),
                    ],
                  ),

                  Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: 20.w,
                      vertical: 15.h,
                    ),
                    child: Column(
                      children: [
                        Text(
                          "الطلبات",
                          style: AppStyle.styleSemiBold20(context).copyWith(
                            color: const Color(0xFF3F3D56),
                            fontWeight: FontWeight.w500,
                          ),
                        ),

                        SizedBox(height: 2.h),

                        Text(
                          textDirection: TextDirection.ltr,
                          "20 RS",
                          style: AppStyle.styleSemiBold20(context).copyWith(
                            color: AppColors.accentBlue,
                            fontWeight: FontWeight.w500,
                          ),
                        ),

                        SizedBox(height: 16.h),

                        Row(
                          children: [
                            Text(
                              textDirection: TextDirection.ltr,
                              "2 %",
                              style: AppStyle.styleRegular14(context).copyWith(
                                color: const Color(0xFF008000),
                                fontWeight: FontWeight.w500,
                              ),
                            ),

                            SizedBox(width: 4.w),

                            SvgPicture.asset(
                              Assets.imagesPriceAuction,
                              width: 16.w,
                              height: 16.h,
                              fit: BoxFit.contain,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
