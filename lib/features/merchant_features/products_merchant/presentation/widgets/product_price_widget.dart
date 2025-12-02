import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/features/merchant_features/products_merchant/data/models/merchant_single_product_model/merchant_single_product_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProductPrice extends StatelessWidget {
  const ProductPrice({
    super.key, required this.product,
  });
  final MerchantSingleProductModel product;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 15.w),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            "السعر المعروض",
            style: AppStyle.styleRegular16(context).copyWith(
              color: Colors.black,
              fontWeight: FontWeight.w500,
            ),
          ),
    
          Container(
            padding: EdgeInsets.symmetric(
              horizontal: 12.w,
              vertical: 10.h,
            ),
            decoration: BoxDecoration(
              color: Colors.transparent,
              borderRadius: BorderRadius.circular(12.r),
              border: Border.all(
                color: const Color(0xFFD1D1DB),
                width: 1.w,
              ),
            ),
    
            child: Row(
              children: [
                Text(
                  textDirection: TextDirection.ltr,
                  product.discountedPrice.toString(),
                  style: AppStyle.styleRegular16(context).copyWith(
                    color: AppColors.accentBlue,
                    fontWeight: FontWeight.w700,
                  ),
                ),
    
                SizedBox(width: 5.w),
    
                Text(
                  textDirection: TextDirection.ltr,
                  product.price.toString(),
                  style: AppStyle.styleRegular13(context).copyWith(
                    color: const Color(0xFFB0B0B0),
                    fontWeight: FontWeight.w600,
                    decoration: TextDecoration.lineThrough,
                    decorationColor: const Color(0xFFB0B0B0),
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