import 'package:ardualmuearid/config/widgets/custom_box_decoration.dart';
import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_images.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:skeletonizer/skeletonizer.dart';

class PlatformOrProducSkeletonizerWidget extends StatelessWidget {
  const PlatformOrProducSkeletonizerWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: List.generate(8, (index) {
        return Padding(
          padding: EdgeInsets.only(bottom: 25.h),
          child: Skeletonizer(
            enabled: true,
            child: Container(
              decoration: getContainerBoxDecoration(),

              padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h),
              child: Row(
                children: [
                  Expanded(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(8.r),
                      child: Image.asset(
                        width: 101.w,
                        height: 101.h,
                        fit: BoxFit.cover,
                        Assets.imagesPlatform,
                      ),
                    ),
                  ),

                  SizedBox(width: 12.w),
                  Expanded(
                    flex: 2,
                    child: Padding(
                      padding: EdgeInsets.only(left: 15.w),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                      "مثقال للعود",
                                      style: AppStyle.styleRegular16(context)
                                          .copyWith(
                                            color: Colors.black,
                                            fontWeight: FontWeight.w500,
                                          ),
                                    ),

                                    Text(
                                      "لافخم العطور",
                                      style: AppStyle.styleRegular12(context)
                                          .copyWith(
                                            color: AppColors.accentBlue,
                                            fontWeight: FontWeight.w500,
                                          ),
                                    ),
                                  ],
                                ),
                              ),

                              Container(
                                padding: EdgeInsets.all(0.r),
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: const Color(0xFFD1D1DB),
                                    width: 1.w,
                                  ),
                                ),
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(50.r),
                                  child: Image.asset(
                                    width: 20.w,
                                    height: 20.h,
                                    fit: BoxFit.contain,
                                    Assets.imagesPerfuiemOrange,
                                  ),
                                ),
                              ),
                            ],
                          ),

                          SizedBox(height: 5.h),

                          const Row(
                            children: [
                              Expanded(
                                child: Divider(color: Color(0xFFDEDEDE)),
                              ),
                            ],
                          ),
                          SizedBox(height: 5.h),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                children: [
                                  Text(
                                    '4.5',
                                    style: AppStyle.styleRegular12(
                                      context,
                                    ).copyWith(color: const Color(0xFF484C52)),
                                  ),

                                  // SizedBox(width: 5.w),
                                  Icon(
                                    Icons.star,
                                    color: Colors.amber,
                                    size: 14.sp,
                                  ),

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
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      }),
    );
  }
}
