import 'package:ardualmuearid/core/utils/app_images.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class EmptyFavouriteScreen extends StatelessWidget {
  const EmptyFavouriteScreen({super.key, required this.isPlatform});

  final bool isPlatform;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 30.w),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Stack(
            children: [
              Container(
                padding: EdgeInsets.all(12.r),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20.r),
                  border: Border.all(
                    color: const Color(0xFFDEDEDE),
                    width: 1.w,
                  ),
                ),
                child: SvgPicture.asset(
                  Assets.imagesFavoriteGray,
                  fit: BoxFit.contain,
                  width: 41.w,
                  height: 41.h,
                ),
              ),

              Positioned(
                bottom: 0,
                right: 0.w,
                child: Icon(
                  fontWeight: FontWeight.bold,
                  Icons.close,
                  size: 25.sp,
                  color: const Color(0xFF6C6C89),
                ),
              ),
            ],
          ),

          SizedBox(height: 20.h),
          Text(
            isPlatform ? "لا توجد منصات مفضلة !" : "لا توجد منتجات مفضلة !",
            style: AppStyle.styleRegular16(context).copyWith(
              color: const Color(0xFF3F3D56),
              fontWeight: FontWeight.w500,
            ),
          ),

          SizedBox(height: 8.h),
          Text(
            isPlatform
                ? "استكشف منصاتنا وتسوق الان"
                : "استكشف منتجاتنا وتسوق الان",
            style: AppStyle.styleRegular16(context).copyWith(
              color: const Color(0xFF6C6C89),
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
