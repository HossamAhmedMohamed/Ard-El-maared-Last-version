import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:skeletonizer/skeletonizer.dart';

class EarningSkeletonizerWidget extends StatelessWidget {
  const EarningSkeletonizerWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Skeletonizer(
      enabled: true,
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "نسبة العمولة ",
                style: AppStyle.styleRegular16(context).copyWith(
                  color: const Color(0xFF3F3D56),
                  fontWeight: FontWeight.w500,
                ),
              ),
      
              const Spacer(),
      
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    textDirection: TextDirection.ltr,
                    "15%",
                    style: AppStyle.styleRegular16(context).copyWith(
                      color: const Color(0xFF008000),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
      
                  SizedBox(height: 5.h),
      
                  Text(
                    textDirection: TextDirection.ltr,
                    "علي كل عملية شراء",
                    style: AppStyle.styleRegular12(context).copyWith(
                      color: const Color(0xFF3F3D56),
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
                child: Divider(color: const Color(0xFFDEDEDE), thickness: 1.w),
              ),
            ],
          ),
      
          SizedBox(height: 8.h),
      
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "اجمالي الربــح",
                style: AppStyle.styleRegular16(context).copyWith(
                  color: const Color(0xFF3F3D56),
                  fontWeight: FontWeight.w500,
                ),
              ),
      
              const Spacer(),
      
              Text(
                textDirection: TextDirection.ltr,
                "120 RS",
                style: AppStyle.styleRegular16(context).copyWith(
                  color: AppColors.accentBlue,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
