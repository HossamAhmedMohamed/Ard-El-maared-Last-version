import 'package:ardualmuearid/config/widgets/custom_elevated_button.dart';
import 'package:ardualmuearid/core/utils/app_images.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/routing/app_router.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class EmptyRealStates extends StatelessWidget {
  const EmptyRealStates({super.key});

  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 30.w),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(height: 150.h),
            Image.asset(
              Assets.imagesEmptyRealEstates,
              fit: BoxFit.contain,
              width: 126.w,
              height: 126.h,
            ),

            SizedBox(height: 20.h),
            Text(
              "لا توجد عقارات الان",
              style: AppStyle.styleRegular16(context).copyWith(
                color: const Color(0xFF3F3D56),
                fontWeight: FontWeight.w500,
              ),
            ),

            // SizedBox(height: 8.h),
            // Text(
            //   "      ",
            //   style: AppStyle.styleRegular16(context).copyWith(
            //     color: const Color(0xFF6C6C89),
            //     fontWeight: FontWeight.w500,
            //   ),
            // ),
            SizedBox(height: 30.h),

            Padding(
              padding: EdgeInsets.symmetric(horizontal: 30.w),
              child: CustomElevatedButton(
                child: Text(
                  "الذهاب للصفحة الرئيسية",
                  style: AppStyle.styleRegular16(
                    context,
                  ).copyWith(color: Colors.white),
                ),
                onPressed: () {
                  GoRouter.of(
                    context,
                  ).goNamed(AppRouter.selectingFromBottomNavBar);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
