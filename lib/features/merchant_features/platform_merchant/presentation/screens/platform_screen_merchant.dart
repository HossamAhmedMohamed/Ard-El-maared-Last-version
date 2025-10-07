import 'package:ardualmuearid/config/widgets/custom_sliver_app_bar.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/features/merchant_features/home_merchant/presentation/widgets/custom_merchant_most_sale_product.dart';
import 'package:ardualmuearid/features/merchant_features/home_merchant/presentation/widgets/fast_platform_summary.dart';
import 'package:ardualmuearid/features/merchant_features/platform_merchant/presentation/widgets/charts_widget.dart';
import 'package:ardualmuearid/features/merchant_features/platform_merchant/presentation/widgets/platform_merchant_info.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PlatformScreenMerchant extends StatelessWidget {
  const PlatformScreenMerchant({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    return CustomScrollView(
      slivers: [
        CustomSliverAppBar(
          appBarHeight: 60.h,
          title: Text(
            "منصتي",
            style: AppStyle.styleRegular16(context).copyWith(
              fontWeight: FontWeight.w500,
              color: const Color(0xFF3F3D56),
            ),
          ),

          leading: const SizedBox(),
          actions: const [],
        ),

        SliverToBoxAdapter(child: SizedBox(height: 20.h)),

        const SliverToBoxAdapter(child: PlatformMerchantInfo()),

        SliverToBoxAdapter(child: SizedBox(height: 35.h)),

        FastPlatformSummary(screenWidth: screenWidth),

        SliverToBoxAdapter(child: SizedBox(height: 35.h)),

        SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 15.w),
            child: ChartWidget(screenWidth: screenWidth),
          ),
        ),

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

          SliverToBoxAdapter(child: SizedBox(height: 25.h),),

        SliverList.builder(
          itemCount: 3,
          itemBuilder: (context, index) {
            return Padding(
              padding: EdgeInsets.only(bottom: 15.w),
              child: CustomMerchantMostSaleProduct(screenWidth: screenWidth),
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
