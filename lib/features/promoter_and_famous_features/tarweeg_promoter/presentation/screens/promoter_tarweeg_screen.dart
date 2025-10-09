import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_images.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/features/merchant_features/home_merchant/presentation/widgets/custom_merchant_most_sale_product.dart';
import 'package:ardualmuearid/features/merchant_features/platform_merchant/presentation/widgets/charts_widget.dart';
import 'package:ardualmuearid/features/promoter_and_famous_features/home_promoter/presentation/widgets/fast_tarweeg_summary.dart';
import 'package:ardualmuearid/features/promoter_and_famous_features/tarweeg_promoter/presentation/widgets/custom_promoter_platforms_sharing.dart';
import 'package:ardualmuearid/features/promoter_and_famous_features/tarweeg_promoter/presentation/widgets/date_picker_widget.dart';
import 'package:ardualmuearid/features/promoter_and_famous_features/tarweeg_promoter/presentation/widgets/tarweej_buttons_for_requests.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PromoterTarweegScreen extends StatelessWidget {
  const PromoterTarweegScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    return SafeArea(
      child: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(child: SizedBox(height: 30.h)),

          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 15.w),
              child: Row(
                children: [
                  Text(
                    "الترويج",
                    style: AppStyle.styleBold24(context).copyWith(
                      fontWeight: FontWeight.w500,
                      color: Colors.black,
                    ),
                  ),

                  const Spacer(),

                  Row(
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: AppColors.accentBlue,
                            width: 1.w,
                          ),
                        ),
                        child: ClipOval(
                          child: Image.asset(
                            width: 41.w,
                            height: 41.h,
                            fit: BoxFit.contain,
                            Assets.imagesProfilePhoto,
                          ),
                        ),
                      ),

                      SizedBox(width: 10.w),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(height: 2.h),
                          Text(
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            "أحمد محمد",
                            style: AppStyle.styleRegular16(context).copyWith(
                              color: Colors.black,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          SizedBox(height: 3.h),

                          Text(
                            "مروج",
                            style: AppStyle.styleRegular12(context).copyWith(
                              color: const Color(0xFF545454),
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),

          SliverToBoxAdapter(child: SizedBox(height: 50.h)),

          FastTarweegSummary(
            screenWidth: screenWidth,
            widget:  DatePickerWidget(
              screenWidth: screenWidth,
            )
          ),

          SliverToBoxAdapter(child: SizedBox(height: 30.h)),

          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 15.w),
              child: const TarweejButtonsForRequesets(),
            ),
          ),

          SliverToBoxAdapter(child: SizedBox(height: 30.h)),

          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 15.w),
              child: ChartWidget(screenWidth: screenWidth),
            ),
          ),

          SliverToBoxAdapter(child: SizedBox(height: 30.h)),
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 15.w),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "المنتجات التي روجت لها",
                    style: AppStyle.styleSemiBold20(
                      context,
                    ).copyWith(color: const Color(0xFF2F2E41)),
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

          SliverToBoxAdapter(child: SizedBox(height: 30.h)),
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 15.w),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "المنصات التي روجت لها",
                    style: AppStyle.styleSemiBold20(
                      context,
                    ).copyWith(color: const Color(0xFF2F2E41)),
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
          ),

          SliverToBoxAdapter(child: SizedBox(height: 25.h)),

          SliverList.builder(
            itemCount: 3,
            itemBuilder: (context, index) {
              return Padding(
                padding: EdgeInsets.only(bottom: 15.w),
                child: CustomPromoterPlatformsSharing(screenWidth: screenWidth),
              );
            },
          ),

          SliverToBoxAdapter(
            child: SizedBox(height: screenWidth >= 800 ? 150.h : 135.h),
          ),
        ],
      ),
    );
  }
}
