import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_images.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/routing/app_router.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';

class CustomProductMerchantSkeletonizer extends StatelessWidget {
  const CustomProductMerchantSkeletonizer({
    super.key,
    required this.screenWidth,
    required this.index,
  });

  final double screenWidth;
  final int index;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 15.w),
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
      decoration: BoxDecoration(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: const Color(0xFFDEDEDE), width: 1.w),
      ),

      child: Stack(
        children: [
          Row(
            // crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                width: screenWidth > 600 ? 120.w : 100.w,
                child: AspectRatio(
                  aspectRatio: 94.w / 106.h,
                  child: Image.asset(
                    fit: BoxFit.cover,
                    index == 0
                        ? Assets.imagesShoes
                        : Assets.imagesPerfuiemBlack,
                  ),
                ),
              ),

              SizedBox(width: 24.w),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      overflow: TextOverflow.ellipsis,
                      maxLines: 2,
                      index == 0 ? "Adidas Ultrarun 5 Shoes" : "عطر بروج Brouj",
                      style: AppStyle.styleRegular15(context).copyWith(
                        color: const Color(0xFF3F3D56),
                        fontWeight: FontWeight.w500,
                      ),
                    ),

                    SizedBox(height: 10.h),

                    Text(
                      textDirection: TextDirection.ltr,
                      overflow: TextOverflow.ellipsis,
                      maxLines: 2,
                      "350 RS",
                      style: AppStyle.styleRegular14(context).copyWith(
                        color: const Color(0xFF6C6C89),
                        fontWeight: FontWeight.w500,
                      ),
                    ),

                    SizedBox(height: 10.h),

                    Row(
                      children: [
                        Text(
                          '4.5',
                          style: AppStyle.styleRegular12(
                            context,
                          ).copyWith(color: const Color(0xFF484C52)),
                        ),

                        // SizedBox(width: 5.w),
                        Icon(Icons.star, color: Colors.amber, size: 14.sp),

                        SizedBox(width: 4.w),
                        Text(
                          "(50  تقييم)",
                          style: AppStyle.styleRegular12(
                            context,
                          ).copyWith(color: const Color(0xFFF9B023)),
                        ),
                      ],
                    ),

                    SizedBox(height: 10.h),

                    Text(
                      textDirection: TextDirection.ltr,
                      overflow: TextOverflow.ellipsis,
                      maxLines: 2,
                      "متبقي 10 من 100",
                      style: AppStyle.styleRegular13(context).copyWith(
                        color: AppColors.accentBlue,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),
              ),

              Column(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  SizedBox(height: 33.h),
                  Row(
                    children: [
                      Text(
                        "230",
                        style: AppStyle.styleRegular15(context).copyWith(
                          color: AppColors.accentBlue,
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

                  SizedBox(height: 15.h),
                  Row(
                    children: [
                      Text(
                        "40",
                        style: AppStyle.styleRegular15(context).copyWith(
                          color: AppColors.accentBlue,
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
                ],
              ),
            ],
          ),

          Positioned(
            top: 0,
            left: 0,

            child: GestureDetector(
              onTap: () {
                GoRouter.of(context).push(AppRouter.editMerchantProductScreen);
              },
              child: SvgPicture.asset(
                Assets.imagesEdit,
                width: 22.w,
                height: 22.h,
                fit: BoxFit.contain,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
