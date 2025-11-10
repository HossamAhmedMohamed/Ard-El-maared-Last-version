import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_images.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/features/user_features/home/data/models/products_response_model/product_response_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class PromoterProductDetailsInfo extends StatelessWidget {
  const PromoterProductDetailsInfo({super.key, required this.product});
  final ProductResponseModel product;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
             
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                       product.nameAr,
                      style: AppStyle.styleSemiBold20(
                        context,
                      ).copyWith(color: const Color(0xFF3F3D56)),
                    ),
                  ),
                ],
              ),

              SizedBox(height: 15.h),

              Row(
                children: [
                  Text(
                     product.discountedPrice,
                    style: AppStyle.styleBold20(
                      context,
                    ).copyWith(color: AppColors.accentBlue),
                  ),
                  SizedBox(width: 8.w),
                  Text(
                     product.price,
                    style: AppStyle.styleRegular13(context).copyWith(
                      color: const Color(0xFFB0B0B0),
                      decoration: TextDecoration.lineThrough,
                      decorationColor: const Color(0xFFB0B0B0),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),

              SizedBox(height: 15.h),

              Row(
                children: [
                  Text(
                     product.avgRating,
                    style: AppStyle.styleRegular12(
                      context,
                    ).copyWith(color: const Color(0xFF484C52)),
                  ),

                  // SizedBox(width: 5.w),
                  Icon(Icons.star, color: Colors.amber, size: 14.sp),

                  SizedBox(width: 4.w),
                  Text(
                    "(${product.reviewCount}  تقييم)",
                    style: AppStyle.styleRegular12(
                      context,
                    ).copyWith(color: const Color(0xFFF9B023)),
                  ),
                ],
              ),
            ],
          ),
        ),

        SizedBox(width: 10.w),

        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(
                   product.viewsCount.toString(),
                  style: AppStyle.styleRegular15(context).copyWith(
                    color: const Color(0xFF6C6C89),
                    fontWeight: FontWeight.w500,
                  ),
                ),

                SizedBox(width: 4.w),

                SvgPicture.asset(
                  Assets.imagesViewAuction,
                  width: 16.w,
                  height: 16.h,
                  fit: BoxFit.contain,
                ),
              ],
            ),

            SizedBox(height: 14.h),

            Row(
              children: [
                Text(
                  product.ordersCount.toString(),
                  style: AppStyle.styleRegular15(context).copyWith(
                    color: const Color(0xFF6C6C89),
                    fontWeight: FontWeight.w500,
                  ),
                ),

                SizedBox(width: 4.w),

                SvgPicture.asset(
                  Assets.imagesCartAuction,
                  width: 19.w,
                  height: 19.h,
                  fit: BoxFit.contain,
                ),
              ],
            ),
            SizedBox(height: 14.h),

            Row(
              children: [
                Text(
                  product.wishlistAddsCount.toString(),
                  style: AppStyle.styleRegular15(context).copyWith(
                    color: const Color(0xFF6C6C89),
                    fontWeight: FontWeight.w500,
                  ),
                ),

                SizedBox(width: 4.w),

                SvgPicture.asset(
                  Assets.imagesHeartAuction,
                  width: 17.w,
                  height: 17.h,
                  fit: BoxFit.contain,
                ),
              ],
            ),

            SizedBox(height: 14.h),

            // Row(
            //   children: [
            //     Text(
            //       "40",
            //       style: AppStyle.styleRegular15(context).copyWith(
            //         color: const Color(0xFF6C6C89),
            //         fontWeight: FontWeight.w500,
            //       ),
            //     ),

            //     SizedBox(width: 4.w),

            //     SvgPicture.asset(
            //       Assets.imagesShareAuction,
            //       width: 19.w,
            //       height: 19.h,
            //       fit: BoxFit.contain,
            //     ),
            //   ],
            // ),
          ],
        ),
      ],
    );
  }
}
