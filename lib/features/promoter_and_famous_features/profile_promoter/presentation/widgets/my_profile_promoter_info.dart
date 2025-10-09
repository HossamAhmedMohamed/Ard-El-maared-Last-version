import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_images.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/routing/app_router.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';

class MyProfilePromoterInfo extends StatelessWidget {
  const MyProfilePromoterInfo({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 15.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "حسابي",
              style: AppStyle.styleBold24(context).copyWith(
                color: const Color(0xFF121217),
                fontWeight: FontWeight.w500,
              ),
            ),
    
            SizedBox(height: 25.h),
            Container(
              padding: EdgeInsets.symmetric(
                horizontal: 15.w,
                vertical: 10.h,
              ),
    
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12.r),
              ),
              child: Row(
                children: [
                  Row(
                    children: [
                      SvgPicture.asset(
                        width: 24.w,
                        height: 24.h,
                        fit: BoxFit.contain,
                        Assets.imagesPersonAuction,
                      ),
    
                      SizedBox(width: 15.w),
    
                      Text(
                        "الملف الشخصي",
                        style: AppStyle.styleRegular16(context).copyWith(
                          color: const Color(0xFF3F3D56),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
    
                  const Spacer(),
                  Icon(
                    Icons.arrow_forward_ios,
                    color: const Color(0xFF3F3D56),
                    size: 16.sp,
                  ),
                  SizedBox(width: 10.w),
                ],
              ),
            ),
    
            SizedBox(height: 20.h),
    
            GestureDetector(
              onTap: () {
                GoRouter.of(context).push(AppRouter.favouritesScreen);
              },
              child: Container(
                padding: EdgeInsets.symmetric(
                  horizontal: 15.w,
                  vertical: 10.h,
                ),
                  
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: Row(
                  children: [
                    Row(
                      children: [
                        SvgPicture.asset(
                          width: 24.w,
                          height: 24.h,
                          fit: BoxFit.contain,
                          Assets.imagesFavoriteBlue,
                           
                        ),
                  
                        SizedBox(width: 15.w),
                  
                        Text(
                          "المفضلة",
                          style: AppStyle.styleRegular16(context).copyWith(
                            color: const Color(0xFF3F3D56),
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  
                    const Spacer(),
                    Icon(
                      Icons.arrow_forward_ios,
                      color: const Color(0xFF3F3D56),
                      size: 16.sp,
                    ),
                    SizedBox(width: 10.w),
                  ],
                ),
              ),
            ),

              SizedBox(height: 20.h),
    
            GestureDetector(
              onTap: () {
                GoRouter.of(context).push(AppRouter.cartScreen);
              },
              child: Container(
                padding: EdgeInsets.symmetric(
                  horizontal: 15.w,
                  vertical: 10.h,
                ),
                  
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: Row(
                  children: [
                    Row(
                      children: [
                        SvgPicture.asset(
                          width: 24.w,
                          height: 24.h,
                          fit: BoxFit.contain,
                          Assets.imagesProfileCart,
                          color: AppColors.accentBlue,
                        ),
                  
                        SizedBox(width: 15.w),
                  
                        Text(
                          "العربة",
                          style: AppStyle.styleRegular16(context).copyWith(
                            color: const Color(0xFF3F3D56),
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  
                    const Spacer(),
                    Icon(
                      Icons.arrow_forward_ios,
                      color: const Color(0xFF3F3D56),
                      size: 16.sp,
                    ),
                    SizedBox(width: 10.w),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
