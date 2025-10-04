import 'package:ardualmuearid/config/widgets/custom_box_decoration.dart';
import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_images.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class FavouriteProductsSelection extends StatelessWidget {
  const FavouriteProductsSelection({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      child: Column(
        children: List.generate(3, (index) {
          return Padding(
            padding: EdgeInsets.only(bottom: 25.h),
            child: Container(
              decoration: getContainerBoxDecoration(),

              padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h),
              child: Row(
                children: [
                  Expanded(
                    child: Image.asset(
                      width: 101.w,
                      height: 101.h,
                      fit: BoxFit.fill,
                      Assets.imagesPerfuiemOrange,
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
                                    SizedBox(height: 2.h),
                                    Text(
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                      "Perfume",
                                      style: AppStyle.styleRegular14(context)
                                          .copyWith(
                                            color: const Color(0xFF3F3D56),
                                            fontWeight: FontWeight.w500,
                                          ),
                                    ),
                                    SizedBox(height: 3.h),
                                
                                    Text(
                                      "60 ر.ق",
                                      style: AppStyle.styleRegular14(context)
                                          .copyWith(
                                            color: AppColors.accentBlue,
                                            fontWeight: FontWeight.w500,
                                          ),
                                    ),
                                  ],
                                ),
                              ),

                              Container(
                                padding: EdgeInsets.all(4.r),
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: const Color(0xFFD1D1DB),
                                    width: 1.w,
                                  ),
                                ),
                                child: SvgPicture.asset(
                                  width: 20.w,
                                  height: 20.h,
                                  fit: BoxFit.contain,
                                  Assets.imagesNewwwActiveHeart,
                                ),
                              ),
                            ],
                          ),

                          SizedBox(height: 4.h),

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

                              SvgPicture.asset(
                                width: 29.w,
                                height: 29.h,
                                fit: BoxFit.contain,
                                Assets.imagesAddToCart,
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
          );
        }),
      ),
    );
  }
}
