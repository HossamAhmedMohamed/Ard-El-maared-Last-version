import 'package:ardualmuearid/core/utils/app_images.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class AuctionLeftInfo extends StatelessWidget {
  const AuctionLeftInfo({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Row(
          children: [
            Text(
              "230",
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
              "40",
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
              "21",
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

        Row(
          children: [
            Text(
              "40",
              style: AppStyle.styleRegular15(context).copyWith(
                color: const Color(0xFF6C6C89),
                fontWeight: FontWeight.w500,
              ),
            ),

            SizedBox(width: 4.w),

            SvgPicture.asset(
              Assets.imagesShareAuction,
              width: 19.w,
              height: 19.h,
              fit: BoxFit.contain,
            ),
          ],
        ),
      ],
    );
  }
}
