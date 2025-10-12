import 'package:ardualmuearid/config/widgets/custom_box_decoration.dart';
import 'package:ardualmuearid/config/widgets/custom_elevated_button_without_gradient.dart';
import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_images.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class CustomOrderTracking extends StatelessWidget {
  const CustomOrderTracking({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: getContainerBoxDecoration(),

      padding: EdgeInsets.symmetric(vertical: 10.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 15.w),
            child: Row(
              children: [
                SvgPicture.asset(
                  Assets.imagesClock,
                  width: 18.w,
                  height: 18.h,
                  fit: BoxFit.contain,
                ),
                SizedBox(width: 10.w),

                Text(
                  "منذ 4 د",
                  style: AppStyle.styleRegular13(context).copyWith(
                    color: const Color(0xFF6C6C89),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),

          Padding(
            padding: EdgeInsets.symmetric(horizontal: 15.w),
            child: Row(
              children: [
                Expanded(
                  child: Row(
                    children: [
                      Text(
                        "رقم الطلب :",
                        style: AppStyle.styleRegular15(context).copyWith(
                          color: const Color(0xFF6C6C89),
                          fontWeight: FontWeight.w500,
                        ),
                      ),

                      SizedBox(width: 5.w),

                      Expanded(
                        child: Text(
                          "123456",
                          style: AppStyle.styleRegular15(context).copyWith(
                            color: const Color(0xFF3F3D56),
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                SizedBox(width: 5.w),

                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 15.w,
                    vertical: 10.h,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFDEEBFF),
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  child: Row(
                    children: [
                      SvgPicture.asset(
                        width: 20.w,
                        height: 20.h,
                        fit: BoxFit.contain,
                        Assets.imagesDeliveryMerchantProfile,
                      ),
                      SizedBox(width: 8.w),
                      Text(
                        "قيد التوصيل",
                        style: AppStyle.styleRegular12(context).copyWith(
                          color: AppColors.accentBlue,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          SizedBox(height: 12.h),

          const Row(
            children: [
              Expanded(child: Divider(color: Color(0xFFDEDEDE), thickness: 1)),
            ],
          ),

          SizedBox(height: 10.h),

          Padding(
            padding: EdgeInsets.symmetric(horizontal: 15.w),
            child: Row(
              
              children: [
                Expanded(
                  flex: 3,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "المنصة",
                        style: AppStyle.styleRegular15(context).copyWith(
                          color: const Color(0xFF6C6C89),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                  
                      SizedBox(height: 6.h),
                  
                      Row(
                        children: [
                          Image.asset(
                            Assets.imagesPlatform3od,
                            width: 40.w,
                            height: 40.h,
                            fit: BoxFit.contain,
                          ),
                  
                          SizedBox(width: 10.w),
                  
                          Expanded(
                            child: Text(
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              "مثقال للعطور",
                              style: AppStyle.styleRegular15(context).copyWith(
                                color: const Color(0xFF3F3D56),
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),


 SizedBox(width: 10.w),

// Spacer(),
                 

                Expanded(
                  flex: 2,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "المرسل اليه",
                        style: AppStyle.styleRegular15(context).copyWith(
                          color: const Color(0xFF6C6C89),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                  
                      SizedBox(height: 6.h),
                  
                      Row(
                        children: [
                          SizedBox(
                            height: 40.h,
                             
                            child: Image.asset(
                              Assets.imagesPersonAccount,
                              width: 25.w,
                              height: 25.h,
                              fit: BoxFit.contain,
                            ),
                          ),
                  
                          SizedBox(width: 10.w),
                  
                          Expanded(
                            child: Text(
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              "رحمة شهاب",
                              style: AppStyle.styleRegular15(context).copyWith(
                                color: const Color(0xFF3F3D56),
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
