import 'package:ardualmuearid/config/widgets/custom_elevated_button_without_gradient.dart';
import 'package:ardualmuearid/core/utils/app_colors.dart';

import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/features/user_features/auctions/presentation/widgets/successfully_providing_auction_bottom_sheet.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class ConfirmationAuctionBottomSheet extends StatelessWidget {
  final double price;

  const ConfirmationAuctionBottomSheet({super.key, required this.price});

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
            SizedBox(height: 10.h),
            Center(
              child: Text(
                'تأكيد المبلغ',
                style: AppStyle.styleSemiBold20(context).copyWith(
                  fontWeight: FontWeight.w600,
                  color: const Color(0xFF3F3D56),
                ),
              ),
            ),
            SizedBox(height: 40.h),

            // Current price
            Center(
              child: FittedBox(
                child: Text(
                  "هل أنت متأكد من المزايدة بـ  $price ؟",
                  style: AppStyle.styleBold20(context).copyWith(
                    color: AppColors.accentBlue,
                    fontWeight: FontWeight.w500,
                  ),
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
                  'تأكيد',
                  style: AppStyle.styleSemiBold16(
                    context,
                  ).copyWith(fontWeight: FontWeight.w600, color: Colors.white),
                ),
                onPressed: () {
                  GoRouter.of(context).pop();
                  showSuccessfullyProvidingAuctionBottomSheet(
                    context,
                    price: price,
                  );
                },
              ),
            ),

            SizedBox(height: 20.h),

            SizedBox(
              width: double.infinity,
              child: CustomElevatedButtonWithoutGradient(
                backgroundColor: const Color(0xFFE3E3E3),
                elevation: 0,
                verticalPadding: 13.h,
                child: Text(
                  'الانسحاب',
                  style: AppStyle.styleSemiBold16(context).copyWith(
                    fontWeight: FontWeight.w600,
                    color: const Color(0xFF6C6C89),
                  ),
                ),
                onPressed: () {
                  GoRouter.of(context).pop();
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
void showConfirmationAuctionBottomSheet(
  BuildContext context, {
  required double price,
}) {
  showModalBottomSheet(
    context: context,
    backgroundColor: Colors.transparent,
    isScrollControlled: true,
    builder: (context) => ConfirmationAuctionBottomSheet(price: price),
  );
}
