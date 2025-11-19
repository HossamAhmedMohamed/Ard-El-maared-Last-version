// lib/features/user_features/competitions/presentation/widgets/progress_indicator.dart
import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProgressIndicatorWidget extends StatelessWidget {
  final int current;
  final int total;

  const ProgressIndicatorWidget({super.key, 
    required this.current,
    required this.total,
  });

  @override
  Widget build(BuildContext context) {
    final progress = current / total;
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'تم الإجابة',
              style: AppStyle.styleRegular14(context).copyWith(
                color: const Color(0xFF666666),
                fontFamily: "Almarai",
              ),
            ),
            Text(
              '$current من $total',
              style: AppStyle.styleBold14(context).copyWith(
                color: AppColors.accentBlue,
                fontFamily: "Almarai",
              ),
            ),
          ],
        ),
        SizedBox(height: 8.h),
        ClipRRect(
          borderRadius: BorderRadius.circular(10.r),
          child: LinearProgressIndicator(
            value: progress,
            minHeight: 8.h,
            backgroundColor: const Color(0xFFE0E0E0),
            valueColor: const AlwaysStoppedAnimation<Color>(
              AppColors.accentBlue,
            ),
          ),
        ),
      ],
    );
  }
}