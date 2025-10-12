import 'package:ardualmuearid/config/widgets/custom_box_decoration.dart';
import 'package:ardualmuearid/config/widgets/custom_elevated_button_without_gradient.dart';
import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_images.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/routing/app_router.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

class CustomOrderDelivery extends StatelessWidget {
  const CustomOrderDelivery({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: getContainerBoxDecoration(),

      padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 10.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              SvgPicture.asset(
                Assets.imagesClock,
                width: 18.w,
                height: 18.h,
                fit: BoxFit.contain,
              ),
              SizedBox(width: 10.w),

              Text(
                "منذ ساعه",
                style: AppStyle.styleRegular13(context).copyWith(
                  color: const Color(0xFF6C6C89),
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),

          SizedBox(height: 10.h),

          Row(
            children: [
              Expanded(
                child: Row(
                  children: [
                    Image.asset(
                      Assets.imagesMarket,
                      width: 38.w,
                      height: 38.h,
                      fit: BoxFit.contain,
                    ),
                    SizedBox(width: 10.w),
                    Expanded(
                      child: Text(
                        " منصة دكان",
                        style: AppStyle.styleRegular16(context).copyWith(
                          color: const Color(0xFF3F3D56),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(width: 5.w),

              Row(
                children: [
                  Text(
                    '4.5',
                    style: AppStyle.styleRegular14(
                      context,
                    ).copyWith(color: const Color(0xFF484C52)),
                  ),

                  // SizedBox(width: 5.w),
                  Icon(Icons.star, color: Colors.amber, size: 15.sp),

                  SizedBox(width: 4.w),
                  Text(
                    "(50  تقييم)",
                    style: AppStyle.styleRegular14(
                      context,
                    ).copyWith(color: const Color(0xFFF9B023)),
                  ),
                ],
              ),
            ],
          ),

          SizedBox(height: 15.h),

          Padding(
            padding: EdgeInsets.only(left: 10.w),
            child: Text(
              "تريد منصة الدكان العمل معك كشركة شحن لتوصيل منتجاتها ",
              style: AppStyle.styleRegular16(context).copyWith(
                color: const Color(0xFF3F3D56),
                fontWeight: FontWeight.w600,
              ),
            ),
          ),

          SizedBox(height: 20.h),

          Row(
            children: [
              Expanded(
                child: Row(
                  children: [
                    Icon(
                      Icons.place_outlined,
                      color: AppColors.accentBlue,
                      size: 22.sp,
                    ),

                    SizedBox(width: 10.w),

                    Expanded(
                      child: Text(
                        "السعودية",
                        style: AppStyle.styleRegular16(
                          context,
                        ).copyWith(color: const Color(0xFF3F3D56)),
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(width: 0.w),

              Expanded(
             
                child: Row(
                  children: [
                     SvgPicture.asset(Assets.imagesBox , width: 18.w,
                     height: 18.h,
                     fit: BoxFit.contain,
                     ),

                    SizedBox(width: 10.w),

                    Expanded(
                      child: Text(
                        "ملابس , احذية",
                        style: AppStyle.styleRegular16(
                          context,
                        ).copyWith(color: const Color(0xFF3F3D56)),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

         
          SizedBox(height: 25.h),
          Row(
           
            children: [
           
              Expanded(
                child: Row(
                  children: [
                    Expanded(
                      child: CustomElevatedButtonWithoutGradient(
                        elevation: 0,
                        backgroundColor: const Color(0xFF008000),
                        verticalPadding: 10.h,
                        horizontalPadding: 4.w,
                        child: Text(
                          "قبول العرض",
                          style: AppStyle.styleRegular15(
                            context,
                          ).copyWith(
                            fontWeight: FontWeight.w500,
                            color: AppColors.white),
                        ),
                        onPressed: () {},
                      ),
                    ),
                    SizedBox(width: 15.w),
                    Expanded(
                      child: CustomElevatedButtonWithoutGradient(
                        elevation: 0,
                        backgroundColor: AppColors.white,

                        borderColor: const Color(0xFF7A7A7A),
                        verticalPadding: 10.h,
                        horizontalPadding: 4.w,
                        child: Text(
                          "تفاصيل",
                          style: AppStyle.styleRegular15(
                            context,
                          ).copyWith(
                            fontWeight: FontWeight.w500,
                            color: const Color(0xFF7A7A7A)),
                        ),
                        onPressed: () {
                          GoRouter.of(context).pushNamed(AppRouter.platformDetailsScreen);
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
