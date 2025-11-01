import 'package:ardualmuearid/config/widgets/custom_cached_network_image.dart';
import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_images.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/features/user_features/home/data/models/categories_home_model/categories_home_model.dart';
import 'package:ardualmuearid/features/user_features/home/data/models/fake_categories_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

Widget buildItem({
  required CategoryHomeModel item,
  required VoidCallback onTap,
  required BuildContext context,
  required double screenWidth,
}) {
  return GestureDetector(
    onTap: onTap,
    child: SizedBox(
      height: screenWidth >= 800 ? 260.h : 130.h,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: screenWidth >= 800 ? 150.w : 90.w,
            height: screenWidth >= 800 ? 150.h : 80.h,
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border.all(color: const Color(0xFFD1D1DB), width: 1.w),
              borderRadius: BorderRadius.circular(12.r),
            ),
            child: Center(
              child: CustomCachedNetworkImage(
                imageUrl: item.imageUrl,
                fit: BoxFit.contain,
              ),
            ),
          ),
          SizedBox(height: 8.h),
          SizedBox(
            width: screenWidth >= 800 ? 150.w : 73.w,
            child: Text(
              item.name,
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: AppStyle.styleRegular13(context).copyWith(
                fontWeight: FontWeight.w500,
                color: AppColors.accentBlue,
              ),
            ),
          ),
        ],
      ),
    ),
  );
}

Widget buildSkeletonItem(
  FakeCategoriesModel item,
  BuildContext context,
  double screenWidth,
) {
  return GestureDetector(
    onTap: item.onTap,
    child: SizedBox(
      height: screenWidth >= 800 ? 250.h : 120.h,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            width: screenWidth >= 800 ? 150.w : 73.w,
            height: screenWidth >= 800 ? 150.h : 71.h,
           
            child: Center(
              child: Image.asset(
                Assets.imagesChineseCategoriesss,
                width: 60.w,
                height: 60.h,
                fit: BoxFit.contain,
              ),
            ),
          ),
          SizedBox(height: 8.h),
          SizedBox(
            width: screenWidth >= 800 ? 150.w : 73.w,
            child: Text(
              item.title,
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: AppStyle.styleRegular13(context).copyWith(
                fontWeight: FontWeight.w500,
                color: AppColors.accentBlue,
              ),
            ),
          ),
        ],
      ),
    ),
  );
}
