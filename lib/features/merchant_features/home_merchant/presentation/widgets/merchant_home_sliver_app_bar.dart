import 'package:ardualmuearid/config/widgets/custom_sliver_app_bar.dart';
import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_images.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/routing/app_router.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';

class MerchantHomeSliverAppBar extends StatelessWidget {
  const MerchantHomeSliverAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomSliverAppBar(
      toolbarHeight: 80.h,
      appBarHeight: 180.h,
      collapsedHeight: 120.h,
      title: Image.asset(
        width: 53.w,
        height: 67.h,
        Assets.imagesColoredLogo,
        fit: BoxFit.contain,
      ),

      actions: [
        Padding(
          padding: EdgeInsets.only(left: 10.w),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              GestureDetector(
                onTap: () {},
                child: SvgPicture.asset(
                  Assets.imagesMerchantChat,
                  width: 26.w,
                  height: 26.h,
                ),
              ),

              SizedBox(width: 26.w),

              GestureDetector(
                onTap: () {
                  GoRouter.of(context).push(AppRouter.merchantNotificationScreen);
                },
                child: SvgPicture.asset(
                  Assets.imagesNotifications,
                  width: 28.w,
                  height: 28.h,
                ),
              ),
            ],
          ),
        ),
      ],
      flexibleSpace: FlexibleSpaceBar(
        centerTitle: true,
        background: Padding(
          padding: EdgeInsets.symmetric(horizontal: 25.w),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Image.asset(
                        Assets.imagesWaveHandPng,
                        width: 25.w,
                        height: 25.h,
                      ),

                      SizedBox(width: 10.w),

                      RichText(
                        text: TextSpan(
                          children: [
                            TextSpan(
                              text: ' مرحبا بك في منصتك , ',
                              style: AppStyle.styleRegular15(context).copyWith(
                                fontWeight: FontWeight.w500,
                                color: const Color(0xFF6C6C89),
                              ),
                            ),
                            TextSpan(
                              text: 'محمد',
                              style: AppStyle.styleRegular15(context).copyWith(
                                fontWeight: FontWeight.w500,
                                color: AppColors.accentBlue,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),

              SizedBox(height: 10.h),

              Row(
                children: [
                  Image.asset(
                    Assets.imagesMarket,
                    width: 38.w,
                    height: 38.h,
                    fit: BoxFit.contain,
                  ),
                  SizedBox(width: 10.w),
                  Text(
                    "دكان",
                    style: AppStyle.styleRegular16(context).copyWith(
                      color: AppColors.accentBlue,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),

              SizedBox(height: 10.h),
            ],
          ),
        ),
      ),
    );
  }
}
