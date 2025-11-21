import 'package:ardualmuearid/config/widgets/show_qr_code_dialog.dart';
import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_images.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class ProductIdInfo extends StatelessWidget {
  const ProductIdInfo({super.key, required this.productName, required this.discountPrice, required this.originalPrice, required this.currency, required this.avgRating, required this.ratingCount});

  final String productName;
  final String discountPrice;
  final String originalPrice;
  final String currency;
  final String avgRating;
  final String ratingCount;
  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      productName,
                      style: AppStyle.styleSemiBold20(
                        context,
                      ).copyWith(color: const Color(0xFF3F3D56)),
                    ),
                  ),
                ],
              ),

              SizedBox(height: 8.h),

              Row(
                children: [
                  Text(
                    textDirection: TextDirection.ltr,
                    '$discountPrice $currency',
                    style: AppStyle.styleBold20(
                      context,
                    ).copyWith(color: AppColors.accentBlue),
                  ),
                  SizedBox(width: 8.w),
                  Text(
                    textDirection: TextDirection.ltr,
                    '$originalPrice $currency',
                    style: AppStyle.styleRegular13(context).copyWith(
                      color: const Color(0xFFB0B0B0),
                      decoration: TextDecoration.lineThrough,
                      decorationColor: const Color(0xFFB0B0B0),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),

              SizedBox(height: 5.h),

              Row(
                children: [
                  Text(
                     avgRating,
                    style: AppStyle.styleRegular12(
                      context,
                    ).copyWith(color: const Color(0xFF484C52)),
                  ),

                  // SizedBox(width: 5.w),
                  Icon(Icons.star, color: Colors.amber, size: 14.sp),

                  SizedBox(width: 4.w),
                  Text(
                    "($ratingCount  تقييم)",
                    style: AppStyle.styleRegular12(
                      context,
                    ).copyWith(color: const Color(0xFFF9B023)),
                  ),
                ],
              ),
            ],
          ),
        ),

        // Row(
        //   children: [
        //     InkWell(
        //       onTap: () {
        //         showQRDialog(context);
        //       },
        //       child: Container(
        //         width: 40.w,
        //         height: 40.h,
        //         padding: EdgeInsets.all(3.r),
        //         decoration: BoxDecoration(
        //           color: Colors.white,
        //           shape: BoxShape.circle,
        //           border: Border.all(
        //             color: const Color(0xFFD1D1DB),
        //             width: 1.w,
        //           ),
        //         ),
        //         child: Center(
        //           child: SvgPicture.asset(
        //             Assets.imagesQrSvg,
        //             width: 28.w,
        //             height: 28.h,
        //           ),
        //         ),
        //       ),
        //     ),

        //     SizedBox(width: 15.w),

        //     InkWell(
        //       onTap: () {},
        //       child: Container(
        //         width: 40.w,
        //         height: 40.h,
        //         padding: EdgeInsets.all(3.r),
        //         decoration: BoxDecoration(
        //           color: Colors.white,
        //           shape: BoxShape.circle,
        //           border: Border.all(
        //             color: const Color(0xFFD1D1DB),
        //             width: 1.w,
        //           ),
        //         ),
        //         child: Center(
        //           child: SvgPicture.asset(
        //             Assets.imagesShareSvg,
        //             width: 24.w,
        //             height: 24.h,
        //           ),
        //         ),
        //       ),
        //     ),

        //     SizedBox(width: 10.w),
        //   ],
        // ),
      ],
    );
  }
}
