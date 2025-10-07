import 'package:ardualmuearid/config/widgets/custom_sliver_app_bar.dart';

import 'package:ardualmuearid/core/utils/app_images.dart';
import 'package:ardualmuearid/routing/app_router.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';

class CustomMerchantProductSliverAppBar extends StatelessWidget {
  const CustomMerchantProductSliverAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomSliverAppBar(
      toolbarHeight: 80.h,
      appBarHeight: 90.h,
      collapsedHeight: 90.h,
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
       
    );
  }
}
