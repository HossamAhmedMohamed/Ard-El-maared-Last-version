import 'package:ardualmuearid/config/widgets/custom_sliver_app_bar.dart';
import 'package:ardualmuearid/core/utils/app_images.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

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
      leading: const SizedBox(),
    );
  }
}
