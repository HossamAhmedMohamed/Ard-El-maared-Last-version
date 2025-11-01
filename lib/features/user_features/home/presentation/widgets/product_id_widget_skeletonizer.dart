
import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_images.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:skeletonizer/skeletonizer.dart';

class ProductIdWidgetSkeletonizer extends StatelessWidget {
  const ProductIdWidgetSkeletonizer({super.key});

  @override
  Widget build(BuildContext context) {
    return Skeletonizer(
      enabled: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: 317.h,
            width: double.infinity,
      
            child: Image.asset(Assets.imagesPerfuiemBlack, fit: BoxFit.cover),
          ),
      
          SizedBox(height: 10.h),
      
          const SizedBox(height: 20),
      
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 10.w),
            child: Column(
              children: [
                Row(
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
                                  "OUD ISPAHAN",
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
                                "350",
                                style: AppStyle.styleBold20(
                                  context,
                                ).copyWith(color: AppColors.accentBlue),
                              ),
                              SizedBox(width: 8.w),
                              Text(
                                '500',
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
                        ],
                      ),
                    ),
      
                    Row(
                      children: [
                        InkWell(
                          onTap: () {},
                          child: Icon(
                            size: 30.sp,
                            Icons.share),
                        ),
      
                        SizedBox(width: 15.w),
      
                        InkWell(
                          onTap: () {},
                          child: Icon(Icons.error , size: 30.sp,),
                        ),
      
                        SizedBox(width: 10.w),
                      ],
                    ),
                  ],
                ),
      
                SizedBox(height: 20.h),
      
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "الكمية",
                      style: AppStyle.styleRegular15(context).copyWith(
                        color: Colors.black,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 15.w,
                        vertical: 10.h,
                      ),
                      decoration: ShapeDecoration(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10.r),
                          side: BorderSide(
                            color: const Color(0xFFDEDEDE),
                            width: 0.84.w,
                          ),
                        ),
                        color: Colors.white,
                      ),
                      child: Row(
                        children: [
                          Container(
                            margin: EdgeInsets.symmetric(horizontal: 15.w),
                            child: Center(
                              child: Text(
                                '122',
                                style: AppStyle.styleRegular13(context).copyWith(
                                  fontFamily: "Inter",
                                  color: AppColors.accentBlue,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 20.h),
      
                 
      
               
               
              ],
            ),
          ),
      
          SizedBox(height: 20.h),
        ],
      ),
    );
  }
}
