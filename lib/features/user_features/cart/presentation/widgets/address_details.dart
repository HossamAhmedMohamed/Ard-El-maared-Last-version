import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/routing/app_router.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class AddressDetails extends StatelessWidget {
  const AddressDetails({super.key, required this.screenWidth});
final double screenWidth;  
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
                Text(
                  "تفاصيل العنوان",
                  style: AppStyle.styleSemiBold16(
                    context,
                  ).copyWith(
                    color: Colors.black),
                ),

                GestureDetector(
                  onTap: () {
                    GoRouter.of(context).push(AppRouter.shippingAddressScreen);
                  },
                  child: Text(
                    "تعديل العنوان",
                    style: AppStyle.styleRegular12(
                      context,
                    ).copyWith(color: AppColors.accentBlue),
                  ),
                ),
              ],
            ),

            SizedBox(height: 20.h),

            SizedBox(
              width: screenWidth *0.8,
              child: Text(
                "19 الشيخ احمد الصاوي متفرع من مكرم عبيد المنطقة السادسة مدينة نصر . القاهرة",
                style: AppStyle.styleRegular12(
                  context,
                ).copyWith(color: const Color(0xFF6C6C6C)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
