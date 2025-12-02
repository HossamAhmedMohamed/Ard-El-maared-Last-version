import 'package:ardualmuearid/core/utils/app_images.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/features/merchant_features/products_merchant/data/models/merchant_single_product_model/merchant_single_product_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class QuantityRemaining extends StatelessWidget {
  const QuantityRemaining({super.key, required this.product});
  final MerchantSingleProductModel product;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 15.w),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            "الكمية المتبقية",
            style: AppStyle.styleRegular16(
              context,
            ).copyWith(color: Colors.black, fontWeight: FontWeight.w500),
          ),

          Container(
            padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 10.h),
            decoration: BoxDecoration(
              color: Colors.transparent,
              borderRadius: BorderRadius.circular(12.r),
              border: Border.all(color: const Color(0xFFD1D1DB), width: 1.w),
            ),

            child: Row(
              children: [
                SvgPicture.asset(
                  width: 16.w,
                  height: 16.h,
                  fit: BoxFit.contain,
                  Assets.imagesWarning,
                ),

                SizedBox(width: 5.w),

                Text(
                   product.quantity.toString(),
                  style: AppStyle.styleRegular14(context).copyWith(
                    color: const Color(0xFFD80027),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
