import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HelperPrivacyWidget extends StatelessWidget {
  const HelperPrivacyWidget({
    super.key,
    required this.text,
    required this.description,
  });
  final String text;
  final String description;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          text,
          style: AppStyle.styleRegular16(context).copyWith(
            color: AppColors.accentBlue,
            fontWeight: FontWeight.w700,
            fontFamily: "Almarai",
          ),
        ),

        SizedBox(height: 8.h),

        Text(
          description,
          style: AppStyle.styleRegular16(context).copyWith(
            color: const Color(0xFF3F3D56),
            fontWeight: FontWeight.w400,
            fontFamily: "Almarai",
          ),
        ),

        SizedBox(height: 20.h),
      ],
    );
  }
}
