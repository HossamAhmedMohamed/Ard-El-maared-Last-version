import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_images.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class CheckoutProducts extends StatelessWidget {
  const CheckoutProducts({super.key});

  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 15.w),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "المنتجات",
                  style: AppStyle.styleSemiBold16(
                    context,
                  ).copyWith(color: Colors.black),
                ),

                GestureDetector(
                  onTap: () {
                    GoRouter.of(context).pop();
                  },
                  child: Text(
                    "تعديل الطلب",
                    style: AppStyle.styleRegular12(
                      context,
                    ).copyWith(color: AppColors.accentBlue),
                  ),
                ),
              ],
            ),

            SizedBox(height: 25.h),

            Container(
              padding: EdgeInsets.symmetric(vertical: 15.h, horizontal: 15.w),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14.r),
              ),
              child: Row(
                children: [
                  Row(
                    children: List.generate(3, (index) {
                      return Image.asset(
                        index == 2
                            ? Assets.imagesPerfuiemOrange
                            : Assets.imagesPerfuiemBlack,
                        width: 57.w,
                        height: 57.h,
                        fit: BoxFit.cover,
                      );
                    }),
                  ),
                  SizedBox(width: 10.w),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "+2 اخرون",
                          style: AppStyle.styleRegular14(
                            context,
                          ).copyWith(color: const Color(0xFF484C52)),
                        ),
                        SizedBox(height: 5.h),
                        Text(
                          "اجمالي القطع : 5 قطع",
                          style: AppStyle.styleRegular14(context).copyWith(
                            color: const Color(0xFF484C52),
                            fontWeight: FontWeight.w500,
                          ),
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
