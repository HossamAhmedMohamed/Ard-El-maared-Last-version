import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_images.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class PurchasingDetails extends StatelessWidget {
  const PurchasingDetails({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 15.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "تفاصيل الشراء",
            style: AppStyle.styleBold24(context).copyWith(
              color: AppColors.accentBlue,
              fontWeight: FontWeight.w600,
            ),
          ),
    
          SizedBox(height: 10.h),
    
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "تم شراؤه من قبل",
                style: AppStyle.styleRegular16(context).copyWith(
                  color: Colors.black,
                  fontWeight: FontWeight.w500,
                ),
              ),
    
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: 12.w,
                  vertical: 10.h,
                ),
                decoration: BoxDecoration(
                  color: Colors.transparent,
                  borderRadius: BorderRadius.circular(12.r),
                  border: Border.all(
                    color: const Color(0xFFD1D1DB),
                    width: 1.w,
                  ),
                ),
    
                child: Row(
                  children: [
                    Text(
                      '231',
                      style: AppStyle.styleRegular16(context)
                          .copyWith(
                            fontWeight: FontWeight.w500,
                            color: AppColors.accentBlue,
                          ),
                    ),
    
                    SizedBox(width: 5.w),
                    SvgPicture.asset(
                      width: 19.w,
                      height: 19.h,
                      fit: BoxFit.contain,
                      Assets.imagesPersonAuction,
                    ),
                  ],
                ),
              ),
            ],
          ),
    
          SizedBox(height: 15.h),
    
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "تم اضافته للمفضلة",
                style: AppStyle.styleRegular16(context).copyWith(
                  color: Colors.black,
                  fontWeight: FontWeight.w500,
                ),
              ),
    
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: 12.w,
                  vertical: 10.h,
                ),
                decoration: BoxDecoration(
                  color: Colors.transparent,
                  borderRadius: BorderRadius.circular(12.r),
                  border: Border.all(
                    color: const Color(0xFFD1D1DB),
                    width: 1.w,
                  ),
                ),
    
                child: Row(
                  children: [
                    Text(
                      '21',
                      style: AppStyle.styleRegular16(context)
                          .copyWith(
                            fontWeight: FontWeight.w500,
                            color: AppColors.accentBlue,
                          ),
                    ),
    
                    SizedBox(width: 5.w),
                    SvgPicture.asset(
                      width: 19.w,
                      height: 19.h,
                      fit: BoxFit.contain,
                      Assets.imagesPersonAuction,
                    ),
                  ],
                ),
              ),
            ],
          ),
    
          SizedBox(height: 15.h),
    
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "تم ترشيحه من قبل",
                style: AppStyle.styleRegular16(context).copyWith(
                  color: Colors.black,
                  fontWeight: FontWeight.w500,
                ),
              ),
    
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: 12.w,
                  vertical: 10.h,
                ),
                decoration: BoxDecoration(
                  color: Colors.transparent,
                  borderRadius: BorderRadius.circular(12.r),
                  border: Border.all(
                    color: const Color(0xFFD1D1DB),
                    width: 1.w,
                  ),
                ),
    
                child: Row(
                  children: [
                    Text(
                      '40',
                      style: AppStyle.styleRegular16(context)
                          .copyWith(
                            fontWeight: FontWeight.w500,
                            color: AppColors.accentBlue,
                          ),
                    ),
    
                    SizedBox(width: 5.w),
                    SvgPicture.asset(
                      width: 19.w,
                      height: 19.h,
                      fit: BoxFit.contain,
                      Assets.imagesPersonAuction,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}