import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_images.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class UploadingCaption extends StatelessWidget {
  const UploadingCaption({
    super.key, required this.uploadingCaption,
  });

  final String uploadingCaption;
  @override
  Widget build(BuildContext context) {
    return Row(
    children: [
      Text(
        uploadingCaption,
        style:
            AppStyle.styleRegular14(
              context,
            ).copyWith(
              fontWeight:
                  FontWeight.w500,
              fontFamily:
                  "IBM Plex Sans Arabic",
              color:
                  AppColors.black,
            ),
      ),
      SizedBox(width: 5.w),
      Text(
        "*",
        style:
            AppStyle.styleRegular14(
              context,
            ).copyWith(
              fontWeight:
                  FontWeight.w500,
              fontFamily:
                  "IBM Plex Sans Arabic",
              color: AppColors
                  .primaryColor,
            ),
      ),
    
      SizedBox(width: 5.w),
    
      SvgPicture.asset(Assets.imagesUploadingSurprise,
      width: 24.w,
      height: 24.h,
      )
    ],
                                                  );
  }
}