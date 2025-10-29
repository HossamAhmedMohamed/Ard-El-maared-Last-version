import 'package:ardualmuearid/core/utils/app_images.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:skeletonizer/skeletonizer.dart';

class BrandsWidgetSkeletonizer extends StatelessWidget {
  const BrandsWidgetSkeletonizer({
    super.key,
    required this.screenWidth,
    required this.screenHeight,
  });
  final double screenWidth;
  final double screenHeight;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: SizedBox(
        height: 210.h,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: List.generate(4, (index) {
            return Padding(
              padding: EdgeInsets.only(
                right: 15.w,
                left: index == 4 - 1 ? 15.w : 0,
              ),
              child: Skeletonizer(
                enabled: true,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(16.r),
                  child: AspectRatio(
                    aspectRatio: 167.w / 210.h,
                    child: Image.asset(
                      fit: BoxFit.cover,
                      Assets.imagesPerfuiemOrange),
                  ),
                ),
              ),
            );
          }),
        ),
      ),
    );
  }
}
