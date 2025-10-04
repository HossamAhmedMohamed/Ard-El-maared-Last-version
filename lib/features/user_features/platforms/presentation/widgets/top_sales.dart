import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/features/user_features/platforms/presentation/widgets/platform_products_grid_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PlatFormTopSales extends StatelessWidget {
  const PlatFormTopSales({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    return SliverToBoxAdapter(
      child: Column(
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "الاكثر مبيعا",
                  style: AppStyle.styleSemiBold20(
                    context,
                  ).copyWith(color: AppColors.black),
                ),

                Text(
                  "عرض الكل",
                  style: AppStyle.styleRegular13(context).copyWith(
                    fontWeight: FontWeight.w500,
                    color: const Color(0xFF989898),
                  ),
                ),
              ],
            ),
          ),

          // SizedBox(height: 20.h),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            child: PlatFormProductsGridView(
              screenWidth: screenWidth,
              screenHeight: screenHeight,
            ),
          ),
        ],
      ),
    );
  }
}