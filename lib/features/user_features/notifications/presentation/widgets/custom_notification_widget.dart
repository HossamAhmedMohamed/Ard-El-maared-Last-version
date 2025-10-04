import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_images.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class CustomNotificationWidget extends StatelessWidget {
  const CustomNotificationWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 15.w),
      padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 15.h),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10.r),
        border: Border.all(color: const Color(0xFFD1D1DB), width: 1.w),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: Row(
                  children: [
                    Container(
                      width: 14.w,
                      height: 14.h,
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: AppColors.accentBlue,
                      ),
                    ),
                    SizedBox(width: 10.w),
                    Text(
                      "المنتج علي وشك النفاذ",
                      style: AppStyle.styleRegular16(context).copyWith(
                        fontWeight: FontWeight.w500,
                        color: AppColors.accentBlue,
                      ),
                    ),
                  ],
                ),
              ),

              Row(
                children: [
                  SvgPicture.asset(
                    Assets.imagesClock,
                    width: 18.w,
                    height: 18.h,
                    fit: BoxFit.contain,
                  ),

                  SizedBox(width: 5.w),

                  Text(
                    "منذ ساعه",
                    style: AppStyle.styleRegular13(context).copyWith(
                      color: const Color(0xFF6C6C89),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ],
          ),

          SizedBox(height: 8.h),

          Row(
            children: [
              Expanded(
                child: Text(
                  "المخزون من المنتج (قميص رجالي أزرق) أوشك على النفاد.",
                  style: AppStyle.styleRegular16(
                    context,
                  ).copyWith(color: const Color(0xFF3F3D56)),
                ),

               
              ),

              SizedBox(width: 10.w),
            ],
          ),
        ],
      ),
    );
  }
}
