import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_images.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class PromoterCustomBottomNavBar extends StatefulWidget {
  final int selectedIndex;
  final Function(int) onItemTapped;

  const PromoterCustomBottomNavBar({
    super.key,
    required this.selectedIndex,
    required this.onItemTapped,
  });

  @override
  State<PromoterCustomBottomNavBar> createState() => _PromoterCustomBottomNavBarState();
}

class _PromoterCustomBottomNavBarState extends State<PromoterCustomBottomNavBar> {
  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    return Container(
      height: screenWidth >= 800 ? 120.h : 105.h,
      // padding: EdgeInsets.only(bottom: 12.h),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withAlpha(50),
            spreadRadius: 1,
            blurRadius: 10,
          ),
        ],
      ),
      child: Stack(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildNavItem(
                0,
                widget.selectedIndex == 0
                    ? Assets.imagesActivePlatformNavBar
                    : Assets.imagesInActivePlatform,
                'المنصات',
              ),

              _buildNavItem(
                1,
                widget.selectedIndex == 1
                    ? Assets.imagesActiveMenuNavBar
                    : Assets.imagesInActiveMenuNavBar,
                'المعارض',
              ),

              widget.selectedIndex == 2
                  ? SizedBox(width: 60.w)
                  : _buildInActiveMainNavItem(
                      2,
                      Assets.imagesInActiveMainNavBarPng,
                      "الرئيسية",
                    ),
              _buildNavItem(
                3,
                widget.selectedIndex == 3
                    ? Assets.imagesActiveTarweeg
                    : Assets.imagesTarweeg,
                'الترويج',
              ),

              _buildNavItem(
                4,
                widget.selectedIndex == 4
                    ? Assets.imagesActiveProfileNavBar
                    : Assets.imagesProfileNavBar,
                'حسابي',
              ),
            ],
          ),
          widget.selectedIndex == 2
              ? Positioned(
                  left: screenWidth / 4,
                  right: screenWidth / 4,
                  top: 0,
                  child: GestureDetector(
                    onTap: () => widget.onItemTapped(2),
                    child: Column(
                      children: [
                        Container(
                          width: 72.w,
                          height: 72.h,
                          padding: EdgeInsets.all(7.r),
                          decoration: BoxDecoration(
                            gradient: widget.selectedIndex == 2
                                ? const LinearGradient(
                                    colors: [
                                      Color(0xFF3546D7),
                                      Color(0xFF345A93),
                                    ],
                                  )
                                : const LinearGradient(
                                    colors: [Colors.white, Colors.white],
                                  ),
                            shape: BoxShape.circle,
                          ),
                          child: widget.selectedIndex == 2
                              ? Image.asset(
                                  width: 33.w,
                                  height: 59.h,
                                  Assets.imagesActiveMainNavBarPng,
                                  fit: BoxFit.contain,
                                )
                              : Image.asset(
                                  width: 26.w,
                                  height: 46.h,
                                  Assets.imagesInActiveMainNavBarPng,
                                  fit: BoxFit.contain,
                                ),
                        ),
                        SizedBox(height: 4.h),
                        Text(
                          'الرئيسية',
                          style: AppStyle.styleRegular14(context).copyWith(
                            fontWeight: FontWeight.w500,
                            color: widget.selectedIndex == 2
                                ? AppColors.accentBlue
                                : const Color(0xFF6C6C89),
                          ),
                        ),
                      ],
                    ),
                  ),
                )
              : const SizedBox(),
        ],
      ),
    );
  }

  Widget _buildNavItem(int index, String image, String title) {
    bool isSelected = widget.selectedIndex == index;
    return GestureDetector(
      onTap: () => widget.onItemTapped(index),
      child: Center(
        child: Container(
          padding: EdgeInsets.symmetric(vertical: 8.h),
          child: Column(
            // mainAxisSize: MainAxisSize.min,
            // mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: EdgeInsets.fromLTRB(8.w, 8.h, 8.w, 8.h),
                decoration: BoxDecoration(
                  gradient: isSelected
                      ? const LinearGradient(
                          colors: [Color(0xFF3546D7), Color(0xFF345A93)],
                        )
                      : const LinearGradient(
                          colors: [Colors.white, Colors.white],
                        ),
                  shape: BoxShape.circle,
                ),

                child: SvgPicture.asset(
                  width: 32.w,
                  height: 32.h,
                  image,
                  fit: BoxFit.contain,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                title,
                style: AppStyle.styleRegular14(context).copyWith(
                  fontWeight: FontWeight.w500,

                  color: isSelected
                      ? AppColors.accentBlue
                      : const Color(0xFF6C6C89),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInActiveMainNavItem(int index, String image, String title) {
    bool isSelected = widget.selectedIndex == index;
    return GestureDetector(
      onTap: () => widget.onItemTapped(index),
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 8.h),
        child: Column(
          // mainAxisSize: MainAxisSize.min,
          // mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(width: 26.w, height: 52.h, image, fit: BoxFit.contain),
            // SizedBox(height: 4.h),
            Text(
              title,
              style: AppStyle.styleRegular14(context).copyWith(
                fontWeight: FontWeight.w500,

                color: isSelected
                    ? AppColors.accentBlue
                    : const Color(0xFF6C6C89),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
