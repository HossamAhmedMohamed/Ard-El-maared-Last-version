import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_images.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class SettingMerchantInfo extends StatelessWidget {
  const SettingMerchantInfo({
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
              "الاعدادات",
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
                        Assets.imagesGlobal,
                        color: AppColors.accentBlue,
                      ),
    
                      SizedBox(width: 15.w),
    
                      Text(
                        "اللغة",
                        style: AppStyle.styleRegular16(context).copyWith(
                          color: const Color(0xFF3F3D56),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
    
                  const Spacer(),
                  Row(
                    children: [
                      Text("العربية", style: AppStyle.styleRegular16(context).copyWith(
                        color: const Color(0xFF6C6C89),
                      ),),
                      SizedBox(width: 10.w),
                      Icon(
                        Icons.arrow_forward_ios,
                        color: const Color(0xFF3F3D56),
                        size: 16.sp,
                      ),
                    ],
                  ),
                  SizedBox(width: 10.w),
                ],
              ),
            ),
    
            SizedBox(height: 20.h),
    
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
                        Assets.imagesWallet,
                      ),
    
                      SizedBox(width: 15.w),
    
                      Text(
                        "الدولة",
                        style: AppStyle.styleRegular16(context).copyWith(
                          color: const Color(0xFF3F3D56),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
    
                  const Spacer(),
                  Row(
                    children: [
                         Text(
                           "🇪🇬",
                          style: TextStyle(fontSize: 20.sp),
                        ),
                      SizedBox(width: 10.w,),
                      Icon(
                        Icons.arrow_forward_ios,
                        color: const Color(0xFF3F3D56),
                        size: 16.sp,
                      ),
                    ],
                  ),
                  SizedBox(width: 10.w),
                ],
              ),
            ),


            SizedBox(height: 20.h),
    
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
                        Assets.imagesCurrencyDollar,
                        color: AppColors.accentBlue,
                      ),
    
                      SizedBox(width: 15.w),
    
                      Text(
                        "العملة",
                        style: AppStyle.styleRegular16(context).copyWith(
                          color: const Color(0xFF3F3D56),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
    
                  const Spacer(),
                  Row(
                    children: [
                        Text("EGP", style: AppStyle.styleRegular16(context).copyWith(
                        color: const Color(0xFF6C6C89),
                      ),),
                      SizedBox(width: 10.w),
                      Icon(
                        Icons.arrow_forward_ios,
                        color: const Color(0xFF3F3D56),
                        size: 16.sp,
                      ),
                    ],
                  ),
                  SizedBox(width: 10.w),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
