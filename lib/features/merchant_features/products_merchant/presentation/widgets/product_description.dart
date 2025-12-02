import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/features/merchant_features/products_merchant/data/models/merchant_single_product_model/merchant_single_product_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProductDescription extends StatelessWidget {
  const ProductDescription({super.key, required this.product});
  final MerchantSingleProductModel product;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 15.w),
      child: Row(
        // crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Text(
              "وصف المنتج",
              style: AppStyle.styleRegular15(
                context,
              ).copyWith(color: Colors.black, fontWeight: FontWeight.w500),
            ),
          ),

          // SizedBox(width: 16.w),

          // SizedBox(height: 10.h),

          Expanded(
            
            child: Container(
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
              child: Center(
                child: Text(
                  product.description,
                  style: AppStyle.styleRegular14(context).copyWith(
                    color: const Color(0xFF6C6C89),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
