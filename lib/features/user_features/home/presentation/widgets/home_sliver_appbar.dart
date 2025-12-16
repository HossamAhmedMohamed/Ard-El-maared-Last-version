import 'package:ardualmuearid/config/widgets/custom_sliver_app_bar.dart';
import 'package:ardualmuearid/core/utils/app_images.dart';
import 'package:ardualmuearid/routing/app_router.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class HomeSliverAppBar extends StatelessWidget {
  const HomeSliverAppBar({
    super.key,
    this.isShownDivider,
    this.onSearchTap,
    this.readOnly,
  });

  final bool? isShownDivider;
  final VoidCallback? onSearchTap;
  final bool? readOnly;
  @override
  Widget build(BuildContext context) {
    return CustomSliverAppBar(
      isShownShadow: false,
      appBarHeight: 65.h,
      title: Image.asset(
        width: 130.w,
        height: 60.h,
        Assets.imagesNewwwHomeAppBarLogo,
        fit: BoxFit.contain,
      ),
      leading: Align(
        alignment: Alignment.centerRight,
        child: Padding(
          padding: EdgeInsets.only(bottom: 10.h),
          child: GestureDetector(
            onTap: () {
              context.push(AppRouter.profileScreen);
            },
            child: Icon(
              Icons.menu,
              size: 30.sp,
              color: const Color(0xFF6C6C89),
            ),
          ),
        ),
      ),
    );
  }
}
