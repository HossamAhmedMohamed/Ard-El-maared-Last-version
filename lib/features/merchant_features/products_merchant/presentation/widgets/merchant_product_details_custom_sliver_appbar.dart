import 'package:ardualmuearid/config/widgets/custom_sliver_app_bar.dart';
import 'package:ardualmuearid/core/utils/app_images.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/routing/app_router.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';

class MerchantProductDetailsCustomSliverAppBar extends StatelessWidget {
  const MerchantProductDetailsCustomSliverAppBar({super.key, this.title, this.leading});
  final String? title;
  final Widget? leading;
  
  @override
  Widget build(BuildContext context) {
    return CustomSliverAppBar(
      appBarHeight: 60.h,
      title: Text(
        title ?? "تفاصيل المنتج",
        style: AppStyle.styleRegular16(
          context,
        ).copyWith(fontWeight: FontWeight.w500, color: const Color(0xFF3F3D56)),
      ),

      leading: leading ?? Padding(
        padding: EdgeInsets.all(13.r),
        child: GestureDetector(
          onTap: () {
            GoRouter.of(context).push(AppRouter.editMerchantProductScreen);
          },
          child: SvgPicture.asset(
            Assets.imagesEdit,
            width: 22.w,
            height: 22.h,
            fit: BoxFit.contain,
          ),
        ),
      ),
      actions: [
        GestureDetector(
          onTap: () {
            GoRouter.of(context).pop(context);
          },
          child: Icon(
            Icons.arrow_forward,
            color: const Color(0xFF292D32),
            size: 24.sp,
          ),
        ),
      ],
    );
  }
}
