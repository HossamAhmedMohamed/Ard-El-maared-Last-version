import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/features/merchant_features/home_merchant/presentation/widgets/custom_merchant_order.dart';
import 'package:ardualmuearid/features/merchant_features/home_merchant/presentation/widgets/custom_merchant_most_sale_product.dart';
import 'package:ardualmuearid/features/merchant_features/home_merchant/presentation/widgets/fast_platform_summary.dart';
import 'package:ardualmuearid/features/merchant_features/home_merchant/presentation/widgets/merchant_home_sliver_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HomeMerchantScreen extends StatelessWidget {
  const HomeMerchantScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    return CustomScrollView(
      slivers: [
        const MerchantHomeSliverAppBar(),

        SliverToBoxAdapter(child: SizedBox(height: 35.h)),

        FastPlatformSummary(screenWidth: screenWidth),

        SliverToBoxAdapter(child: SizedBox(height: 40.h)),

        SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 15.w),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "المنتجات الاكثر طلبا",
                  style: AppStyle.styleSemiBold20(
                    context,
                  ).copyWith(color: const Color(0xFF2F2E41)),
                ),


                  Text(
                  "عرض الكل",
                  style: AppStyle.styleRegular13(
                    context,
                  ).copyWith(
                    fontWeight: FontWeight.w500,
                    color: const Color(0xFF989898),),
                ),
              ],
            ),
          ),
        ),

        SliverToBoxAdapter(child: SizedBox(height: 25.h)),

        SliverList.builder(
          itemCount: 3,
          itemBuilder: (context, index) {
            return Padding(
              padding: EdgeInsets.only(bottom: 15.w),
              child: CustomMerchantMostSaleProduct(screenWidth: screenWidth),
            );
          },
        ),

        SliverToBoxAdapter(child: SizedBox(height: 25.h)),
        SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 15.w),
            child: Align(
              alignment: Alignment.centerRight,
              child: Text(
                "طلبات اليوم",
                style: AppStyle.styleSemiBold20(
                  context,
                ).copyWith(color: const Color(0xFF2F2E41)),
              ),
            ),
          ),
        ),

        SliverToBoxAdapter(child: SizedBox(height: 20.h)),

        SliverList.builder(
          itemCount: 3,
          itemBuilder: (context, index) {
            return Padding(
              padding: EdgeInsets.only(bottom: 15.w),
              child: CustomMerchantOrder(index: index),
            );
          },
        ),

        SliverToBoxAdapter(
          child: SizedBox(height: screenWidth >= 800 ? 150.h : 135.h),
        ),
      ],
    );
  }
}
