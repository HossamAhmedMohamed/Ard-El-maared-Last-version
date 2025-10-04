import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class StatusNavBar extends StatelessWidget {
  const StatusNavBar({
    super.key,
    required this.isActive,
    required this.title,
    required this.index,
    this.image,
  });

  final bool isActive;
  final String title;
  final String? image;
  final int index;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: !isActive ? 10.w : 20.w,
        vertical: 13.h,
      ),
      decoration: ShapeDecoration(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(25.r),
        ),

        color: isActive ? AppColors.accentBlue : Colors.transparent,
      ),
      child: Row(
        children: [
          image != null
              ? SvgPicture.asset(
                  image!,
                  width: index == 3 ? 20.w : 16.w,
                  height: index == 3 ? 20.h : 16.h,
                  fit: BoxFit.contain,
                  color: isActive ? AppColors.white : null
                )
              : const SizedBox.shrink(),

          if (image != null) SizedBox(width: 5.w),
          Center(
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                title,
                style: AppStyle.styleRegular14(
                  context,
                ).copyWith(
                  fontWeight: isActive ? FontWeight.w500 : FontWeight.w400,
                  color: isActive ? AppColors.white : const Color(0xFF515151)),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
