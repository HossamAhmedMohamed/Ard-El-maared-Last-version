import 'package:ardualmuearid/config/widgets/custom_elevated_button_without_gradient.dart';
import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_images.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class TarweejButtonsForRequesets extends StatelessWidget {
  const TarweejButtonsForRequesets({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: CustomElevatedButtonWithoutGradient(
            verticalPadding: 13.h,
            backgroundColor: const Color(0xFFDEEBFF),
            elevation: 0,
            child: Row(
              children: [
                SvgPicture.asset(
                  Assets.imagesDocument,
                  width: 24.w,
                  height: 24.h,
                  fit: BoxFit.contain,
                ),
                SizedBox(width: 10.w),
                Text(
                  "طلب تقرير",
                  style: AppStyle.styleRegular16(context).copyWith(
                    color: AppColors.accentBlue,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
            onPressed: (){},
          ),
        ),
    
        SizedBox(width: 15.w),
    
        Expanded(child: CustomElevatedButtonWithoutGradient(
          verticalPadding: 13.h,
            backgroundColor: AppColors.accentBlue,
            elevation: 0,
            child: Row(
              children: [
                SvgPicture.asset(
                  Assets.imagesWithdrawIcon,
                  width: 24.w,
                  height: 24.h,
                  fit: BoxFit.contain,
                ),
                SizedBox(width: 10.w),
                Text(
                  "طلب سحب",
                  style: AppStyle.styleRegular16(context).copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
            onPressed: (){},
          ),),
      ],
    );
  }
}
