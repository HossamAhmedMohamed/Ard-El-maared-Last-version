import 'package:ardualmuearid/config/widgets/custom_elevated_button_without_gradient.dart';
import 'package:ardualmuearid/core/utils/app_colors.dart';

import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/routing/app_router.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class SuccessfullyProvidingAuctionBottomSheet extends StatelessWidget {
  final double price;

  const SuccessfullyProvidingAuctionBottomSheet({
    super.key,
    required this.price,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20.r),
          topRight: Radius.circular(20.r),
        ),
      ),
      child: Padding(
        padding: EdgeInsets.all(24.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 50.h),

            Center(
              child: FittedBox(
                child: Text(
                  "✅ تم تقديم مزايدتك بنجاح بـ 8,600 ريال",
                  style: AppStyle.styleBold20(context).copyWith(
                    color: AppColors.accentBlue,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),

            SizedBox(height: 20.h),

            Padding(
              padding: EdgeInsets.symmetric(horizontal: 10.w),
              child: Text(
                textAlign: TextAlign.center,
                     "تابع المزاد باستمرار لمعرفة إذا كان عرضك مازال الأعلى. لا تفوت اللحظات الأخيرة، فقد يتم تجاوز مزايدتك في أي وقت. نتمنى لك التوفيق في الفوز بالمزاد!",
                    style: AppStyle.styleBold16(context).copyWith(
                      color: const Color(0xFF6C6C89),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
            ),
            SizedBox(height: 100.h),

            // Input field
            SizedBox(
              width: double.infinity,
              child: CustomElevatedButtonWithoutGradient(
                backgroundColor: AppColors.accentBlue,
                elevation: 0,
                verticalPadding: 13.h,
                child: Text(
                  'تتبع المزاد ',
                  style: AppStyle.styleSemiBold16(
                    context,
                  ).copyWith(fontWeight: FontWeight.w600, color: Colors.white),
                ),
                onPressed: () {
                  GoRouter.of(context).go(AppRouter.auctionScreen);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Function to show the bottom sheet
void showSuccessfullyProvidingAuctionBottomSheet(
  BuildContext context, {
  required double price,
}) {
  showModalBottomSheet(
    context: context,
    backgroundColor: Colors.transparent,
    isScrollControlled: true,
    builder: (context) => SuccessfullyProvidingAuctionBottomSheet(price: price),
  );
}
