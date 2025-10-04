import 'package:ardualmuearid/config/widgets/custom_elevated_button_without_gradient.dart';
import 'package:ardualmuearid/config/widgets/custom_text_form_field.dart';
import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_images.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/features/user_features/auctions/presentation/widgets/confirmation_auction_bottom_sheet_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';

class ProvideAuctionBottomSheet extends StatefulWidget {
  final double currentPrice;
  // final Function(double) onSubmitBid;

  const ProvideAuctionBottomSheet({
    super.key,
    required this.currentPrice,
    // required this.onSubmitBid,
  });

  @override
  State<ProvideAuctionBottomSheet> createState() =>
      _ProvideAuctionBottomSheetState();
}

class _ProvideAuctionBottomSheetState extends State<ProvideAuctionBottomSheet> {
  final TextEditingController _bidController = TextEditingController();
  double _selectedBid = 0;

  @override
  void initState() {
    super.initState();
    _selectedBid = widget.currentPrice;
    _bidController.text = _selectedBid.toStringAsFixed(0);
  }

  // void _addAmount(double amount) {
  //   setState(() {
  //     _selectedBid = widget.currentPrice + amount;
  //     _bidController.text = _selectedBid.toStringAsFixed(0);
  //   });
  // }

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
                'مبلغ المزايدة',
                style: AppStyle.styleSemiBold20(context).copyWith(
                  fontWeight: FontWeight.w600,
                  color: const Color(0xFF3F3D56),
                ),
              ),
            ),
            SizedBox(height: 30.h),

            // Current price
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                SvgPicture.asset(
                  Assets.imagesPriceAuction,
                  width: 19.w,
                  height: 19.h,
                  fit: BoxFit.contain,
                ),
                SizedBox(width: 5.w),
                Text(
                  "السعر الحالي : ",
                  style: AppStyle.styleRegular16(context).copyWith(
                    fontWeight: FontWeight.w600,
                    color: const Color(0xFF008000),
                  ),
                ),
                SizedBox(width: 5.w),
                Row(
                  children: [
                    Text(
                      "RS",
                      style: AppStyle.styleRegular16(context).copyWith(
                        color: const Color(0xFF008000),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(width: 3.w),
                    Text(
                      "120",
                      style: AppStyle.styleRegular16(context).copyWith(
                        color: const Color(0xFF008000),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            SizedBox(height: 20.h),
            Text(
              "ادخل سعرك",
              style: AppStyle.styleRegular14(
                context,
              ).copyWith(color: Colors.black, fontWeight: FontWeight.w500),
            ),
            SizedBox(height: 8.h),
            // Input field
            CustomTextFormField(
              hintText: "ادخل سعرك",
              prefixIcon: Padding(
                padding: EdgeInsets.only(right: 12.w, left: 10.w),
                child: Text(
                  "RS",
                  style: AppStyle.styleRegular14(
                    context,
                  ).copyWith(color: Colors.black, fontWeight: FontWeight.w400),
                ),
              ),
              suffixIcon: Padding(
                padding: EdgeInsets.only(top: 12.h, left: 10.w),
                child: Text(
                  "ريال سعودي",
                  style: AppStyle.styleRegular14(
                    context,
                  ).copyWith(color: Colors.black, fontWeight: FontWeight.w400),
                ),
              ),
            ),
            SizedBox(height: 18.h),

            // Quick amount buttons
            Text(
              'مزايدة سريعة',
              style: AppStyle.styleBold20(context).copyWith(
                fontWeight: FontWeight.w500,
                color: const Color(0xFF3F3D56),
              ),
            ),
            SizedBox(height: 22.h),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildQuickBidButton('+1000', 1000),
                _buildQuickBidButton('+500', 500),
                _buildQuickBidButton('+100', 100),
                _buildQuickBidButton('+50', 50),
              ],
            ),
            SizedBox(height: 35.h),

            // Submit button
            SizedBox(
              width: double.infinity,
              child: CustomElevatedButtonWithoutGradient(
                backgroundColor: AppColors.accentBlue,
                elevation: 0,
                verticalPadding: 13.h,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'قدم مزايدتك',
                      style: AppStyle.styleSemiBold16(context).copyWith(
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),

                    SizedBox(width: 8.w),

                    SvgPicture.asset(
                      Assets.imagesAuctionIcon,
                      width: 24.w,
                      height: 24.h,
                      fit: BoxFit.contain,
                    ),
                  ],
                ),
                onPressed: () {
                  GoRouter.of(context).pop();
                  showConfirmationAuctionBottomSheet(
                    context,
                    price: 8600,
                      
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickBidButton(String label, double amount) {
    return GestureDetector(
      // onTap: () => _addAmount(amount),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 8.h),
        decoration: BoxDecoration(
          color: const Color(0xFF498EF5).withAlpha(60),
          borderRadius: BorderRadius.circular(50.r),
          border: Border.all(color: Colors.grey[200]!),
        ),
        child: Center(
          child: Text(
            textDirection: TextDirection.ltr,
            label,
            style: AppStyle.styleRegular14(
              context,
            ).copyWith(color: Colors.black, fontWeight: FontWeight.w500),
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _bidController.dispose();
    super.dispose();
  }
}

// Function to show the bottom sheet
void showAuctionBottomSheet(
  BuildContext context, {
  required double currentPrice,
  // required Function(double) onSubmitBid,
}) {
  showModalBottomSheet(
    context: context,
    backgroundColor: Colors.transparent,
    isScrollControlled: true,
    builder: (context) => ProvideAuctionBottomSheet(
      currentPrice: currentPrice,
      // onSubmitBid: onSubmitBid,
    ),
  );
}
