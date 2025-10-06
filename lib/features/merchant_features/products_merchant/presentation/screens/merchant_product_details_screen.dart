import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_images.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/features/merchant_features/products_merchant/presentation/widgets/merchant_product_details_custom_sliver_appbar.dart';
import 'package:ardualmuearid/features/merchant_features/products_merchant/presentation/widgets/people_rates_widget.dart';
import 'package:ardualmuearid/features/merchant_features/products_merchant/presentation/widgets/product_description.dart';
import 'package:ardualmuearid/features/merchant_features/products_merchant/presentation/widgets/product_name_widget.dart';
import 'package:ardualmuearid/features/merchant_features/products_merchant/presentation/widgets/product_photo_and_info.dart';
import 'package:ardualmuearid/features/merchant_features/products_merchant/presentation/widgets/product_price_widget.dart';
import 'package:ardualmuearid/features/merchant_features/products_merchant/presentation/widgets/product_ratings.dart';
import 'package:ardualmuearid/features/merchant_features/products_merchant/presentation/widgets/purchasing_details_widget.dart';
import 'package:ardualmuearid/features/merchant_features/products_merchant/presentation/widgets/quality_remaining_widget.dart';
import 'package:ardualmuearid/features/merchant_features/products_merchant/presentation/widgets/show_merchant_product_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class MerchantProductDetailsScreen extends StatelessWidget {
  const MerchantProductDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // final screenWidth = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: const Color(0xFFFAFAFA),
      resizeToAvoidBottomInset: false,
      body: CustomScrollView(
        slivers: [
          const MerchantProductDetailsCustomSliverAppBar(),

          SliverToBoxAdapter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const ProductPhotoAndInfo(),

                SizedBox(height: 25.h),

                const ProductName(),

                SizedBox(height: 18.h),

                const ProductPrice(),

                SizedBox(height: 18.h),

                Container(
                  width: double.infinity,
                  margin: EdgeInsets.symmetric(horizontal: 15.w),
                  padding: EdgeInsets.symmetric(vertical: 10.h),
                  decoration: BoxDecoration(
                    color: Colors.transparent,
                    borderRadius: BorderRadius.circular(10.r),
                    border: Border.all(color: AppColors.accentBlue, width: 1.w),
                  ),

                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SvgPicture.asset(
                        width: 24.w,
                        height: 24.h,
                        fit: BoxFit.contain,
                        Assets.imagesAddOffer,
                      ),

                      SizedBox(width: 10.w),

                      Text(
                        "اضافة عرض",
                        style: AppStyle.styleRegular16(context).copyWith(
                          color: AppColors.accentBlue,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),

                SizedBox(height: 20.h),

                const QuantityRemaining(),

                SizedBox(height: 12.h),

                const ShowMerchantProductWidget(),

                SizedBox(height: 12.h),

                const ProductRatings(),

                SizedBox(height: 18.h),

                const ProductDescription(),

                SizedBox(height: 25.h),

                const PurchasingDetails(),

                SizedBox(height: 25.h),

                const PeopleRatesWidget(),

                SizedBox(height: 18.h),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
