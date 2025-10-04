import 'package:ardualmuearid/core/utils/app_images.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class FixedAppBarDelegate extends SliverPersistentHeaderDelegate {
  final double height;
  final String title;
  final VoidCallback onBack;

  FixedAppBarDelegate({
    required this.height,
    required this.title,
    required this.onBack,
  });

  @override
  Widget build(BuildContext context, double shrinkOffset, bool overlapsContent) {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      title: Text(
        title,
        style: AppStyle.styleRegular14(context).copyWith(
          fontWeight: FontWeight.w500,
          color: const Color(0xFF3F3D56),
        ),
      ),
      leading: const SizedBox(),
      actions: [
        GestureDetector(
          onTap: onBack,
          child: Icon(
            Icons.arrow_forward,
            color: const Color(0xFF292D32),
            size: 24.sp,
          ),
        ),
      ],
    );
  }

  @override
  double get maxExtent => height;
  @override
  double get minExtent => height;
  @override
  bool shouldRebuild(covariant SliverPersistentHeaderDelegate oldDelegate) => false;
}

class FloatingContentDelegate extends SliverPersistentHeaderDelegate {
  final double height;

  FloatingContentDelegate({required this.height});

  @override
  Widget build(BuildContext context, double shrinkOffset, bool overlapsContent) {
    return Container(
      color: Colors.white,
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 15.h),
      child: Row(
        children: [
          ClipOval(
            child: Image.asset(
              width: 30.w,
              height: 30.h,
              fit: BoxFit.cover,
              Assets.imagesPlatform,
            ),
          ),
          SizedBox(width: 8.w),
          Text(
            "مثقال العود",
            style: AppStyle.styleRegular12(context).copyWith(
              color: const Color(0xFF3F3D56),
              fontWeight: FontWeight.w600,
              fontFamily: "Inter",
            ),
          ),
        ],
      ),
    );
  }

  @override
  double get maxExtent => height;
  @override
  double get minExtent => height;
  @override
  bool shouldRebuild(covariant SliverPersistentHeaderDelegate oldDelegate) => false;
}