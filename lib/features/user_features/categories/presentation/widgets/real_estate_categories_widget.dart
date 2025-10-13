import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_images.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/routing/app_router.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class EstateCategoriesWidget extends StatelessWidget {
  const EstateCategoriesWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "أقسام العقارات",
          style: AppStyle.styleRegular15(context).copyWith(
            color: const Color(0xFF3F3D56),
            fontWeight: FontWeight.w700,
            fontFamily: "Almarai",
          ),
        ),

        SizedBox(height: 15.h),

        Row(
          children: [
            Expanded(
              child: GestureDetector(
                onTap: () {
                  GoRouter.of(context).push(AppRouter.realEstateFilterScreen);
                },
                child: Container(
                  padding: EdgeInsets.symmetric(
                    // horizontal: 15.w,
                    vertical: 7.h,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12.r),
                    border: Border.all(
                      color: const Color(0xFFD1D1DB),
                      width: 1.w,
                    ),
                  ),

                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SizedBox(
                        height: 51.h,
                        width: 70.w,
                        child: Center(
                          child: Image.asset(
                            Assets.imagesEstateRental,
                            width: 59.w,
                            height: 43.h,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),

                      SizedBox(width: 10.w),

                      Expanded(
                        child: Text(
                          "عقار لايجار",
                          style: AppStyle.styleRegular15(context).copyWith(
                            color: AppColors.accentBlue,
                            fontFamily: "Almarai",
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            SizedBox(width: 10.w),

            Expanded(
              child: GestureDetector(
                onTap: () {
                  GoRouter.of(context).push(AppRouter.realEstateFilterScreen);
                },
                child: Container(
                  padding: EdgeInsets.symmetric(
                    // horizontal: 15.w,
                    vertical: 7.h,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12.r),
                    border: Border.all(
                      color: const Color(0xFFD1D1DB),
                      width: 1.w,
                    ),
                  ),

                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset(
                        Assets.imagesEstateSelling,
                        width: 70.w,
                        height: 51.h,
                        fit: BoxFit.cover,
                      ),

                      SizedBox(width: 10.w),

                      Expanded(
                        child: Text(
                          "عقار للبيع",
                          style: AppStyle.styleRegular15(context).copyWith(
                            color: AppColors.accentBlue,
                            fontFamily: "Almarai",
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
