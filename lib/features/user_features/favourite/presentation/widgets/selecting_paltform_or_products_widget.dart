import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/features/user_features/favourite/presentation/widgets/favourite_platform_selection.dart';
import 'package:ardualmuearid/features/user_features/favourite/presentation/widgets/favourite_products_selection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SelectingPaltformOrProductsWidget extends StatefulWidget {
  const SelectingPaltformOrProductsWidget({
    super.key,
    required this.screenWidth,
    required this.screenHeight,
  });
  final double screenWidth;
  final double screenHeight;
  @override
  State<SelectingPaltformOrProductsWidget> createState() =>
      _SelectingPaltformOrProductsWidgetState();
}

class _SelectingPaltformOrProductsWidgetState
    extends State<SelectingPaltformOrProductsWidget> {
  List<String> platformTitles = ["المنتجات", "المنصات"];
  int selectedIndex = 0;

  List<Widget> favouriteSelection = [
    const FavouriteProductsSelection(),
    const FavouritePlatformSelection(),
  ];
  @override
  Widget build(BuildContext context) {
    return SliverMainAxisGroup(
      slivers: [
        SliverToBoxAdapter(
          child: Column(
            children: [
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                child: Container(
                  clipBehavior: Clip.antiAlias,
                  width: widget.screenWidth,
                  height: widget.screenWidth > 800 ? 80.h : 60.h,
                  // padding: EdgeInsets.all(2.r),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12.r),
                    border: Border.all(color: const Color(0xFFD1D1DB), width: 1.w),
                  ),
          
                  child: Row(
                    // mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(
                      platformTitles.length,
                      (index) => Expanded(
                        child: GestureDetector(
                          onTap: () {
                            setState(() {
                              selectedIndex = index;
                            });
                          },
                          child: Container(
                            padding: EdgeInsets.symmetric(horizontal: 20.w),
                            decoration: BoxDecoration(
                              color: index == selectedIndex
                                  ? AppColors.accentBlue.withAlpha(10)
                                  : Colors.transparent,
                              border: index == selectedIndex
                                  ? Border(
                                      bottom: BorderSide(
                                        color: AppColors.accentBlue,
                                        width: 1.5.w,
                                      ),
                                    )
                                  : null,
                            ),
          
                            child: Center(
                              child: Text(
                                platformTitles[index],
                                style: AppStyle.styleRegular14(context).copyWith(
                                  fontWeight: index == selectedIndex
                                      ? FontWeight.w600
                                      : FontWeight.w400,
                                  color: index == selectedIndex
                                      ? AppColors.accentBlue
                                      : const Color(0xFF6C6C89),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
          
              SizedBox(height: 35.h),
          
              
            ],
          ),
        ),

        favouriteSelection[selectedIndex],
      ],
    );
  }
}



  // Column(
          //   children: [
          //     SizedBox(height: widget.screenHeight * 0.2),
          //     EmptyFavouriteScreen(isPlatform: selectedIndex == 1),
          //   ],
          // ),
