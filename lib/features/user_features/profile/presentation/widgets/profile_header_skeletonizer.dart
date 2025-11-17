import 'package:ardualmuearid/core/utils/app_images.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:skeletonizer/skeletonizer.dart';

class ProfileHeaderSkeletonizer extends StatelessWidget {
  const ProfileHeaderSkeletonizer({super.key});

  @override
  Widget build(BuildContext context) {
    return Skeletonizer(
      enabled: true,
      child: Row(
        children: [
          ClipOval(
            child: Image.asset(
              width: 70.w,
              height: 70.h,
              fit: BoxFit.contain,
              Assets.imagesProfilePhoto,
            ),
          ),

          SizedBox(width: 10.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(height: 2.h),
                        Text(
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          "hhhhhhh hhhhhh",
                          style: AppStyle.styleRegular16(context).copyWith(
                            color: Colors.black,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        SizedBox(height: 3.h),

                        Text(
                          "hhhhh",
                          style: AppStyle.styleRegular12(context).copyWith(
                            color: const Color(0xFF545454),
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
