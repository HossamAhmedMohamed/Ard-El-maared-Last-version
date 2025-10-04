import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_images.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class AuctionRightInfo extends StatelessWidget {
  const AuctionRightInfo({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Apple Watch Series 2",
          style: AppStyle.styleSemiBold20(
            context,
          ).copyWith(color: const Color(0xFF3F3D56)),
        ),
    
        SizedBox(height: 20.h),
    
        Row(
          children: [
            Text(
              '4.5',
              style: AppStyle.styleRegular14(
                context,
              ).copyWith(color: const Color(0xFF484C52)),
            ),
    
            // SizedBox(width: 5.w),
            Icon(
              Icons.star,
              color: Colors.amber,
              size: 16.sp,
            ),
    
            SizedBox(width: 4.w),
            Text(
              "(50  تقييم)",
              style: AppStyle.styleRegular13(
                context,
              ).copyWith(color: const Color(0xFFF9B023)),
            ),
          ],
        ),
    
        SizedBox(height: 20.h),
    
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
              style: AppStyle.styleRegular16(context)
                  .copyWith(
                    fontWeight: FontWeight.w600,
                    color: const Color(0xFF008000),
                  ),
            ),
            SizedBox(width: 5.w),
            Row(
              children: [
                Text(
                  "RS",
                  style: AppStyle.styleRegular16(context)
                      .copyWith(
                        color: const Color(0xFF008000),
                        fontWeight: FontWeight.w600,
                      ),
                ),
                SizedBox(width: 3.w),
                Text(
                  "120",
                  style: AppStyle.styleRegular16(context)
                      .copyWith(
                        color: const Color(0xFF008000),
                        fontWeight: FontWeight.w600,
                      ),
                ),
              ],
            ),
          ],
        ),
    
        SizedBox(height: 20.h),
    
        Row(
          children: [
            SvgPicture.asset(
              Assets.imagesMinimumAuction,
              width: 19.w,
              height: 19.h,
              fit: BoxFit.contain,
            ),
            SizedBox(width: 5.w),
            Text(
              "أقل مزايدة :",
              style: AppStyle.styleSemiBold16(context)
                  .copyWith(
                    fontWeight: FontWeight.w600,
                    color: const Color(0xFFD80027),
                  ),
            ),
    
            SizedBox(width: 5.w),
            Row(
              children: [
                Text(
                  "RS",
                  style: AppStyle.styleRegular16(context)
                      .copyWith(
                        color: const Color(0xFFD80027),
                        fontWeight: FontWeight.w600,
                      ),
                ),
                SizedBox(width: 3.w),
                Text(
                  "120",
                  style: AppStyle.styleRegular16(context)
                      .copyWith(
                        color: const Color(0xFFD80027),
                        fontWeight: FontWeight.w600,
                      ),
                ),
              ],
            ),
          ],
        ),
    
        SizedBox(height: 20.h),
    
        Row(
          children: [
            SvgPicture.asset(
              Assets.imagesPersonAuction,
              width: 24.w,
              height: 24.h,
              fit: BoxFit.contain,
            ),
            SizedBox(width: 5.w),
            Text(
              "عدد المزايدين :",
              style: AppStyle.styleSemiBold16(
                context,
              ).copyWith(color: AppColors.accentBlue),
            ),
            SizedBox(width: 3.w),
            Text(
              "15",
              style: AppStyle.styleRegular16(context)
                  .copyWith(
                    color: AppColors.accentBlue,
                    fontWeight: FontWeight.w600,
                  ),
            ),
          ],
        ),
      ],
    );
  }
}