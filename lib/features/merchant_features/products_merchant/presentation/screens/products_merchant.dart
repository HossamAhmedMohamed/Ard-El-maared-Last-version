import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_images.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/features/merchant_features/products_merchant/presentation/widgets/custom_merchant_product.dart';
import 'package:ardualmuearid/features/merchant_features/products_merchant/presentation/widgets/custom_merchant_product_sliver_app_bar.dart';
import 'package:ardualmuearid/routing/app_router.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';

class ProductsMerchant extends StatelessWidget {
  const ProductsMerchant({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    return CustomScrollView(
      slivers: [
        const CustomMerchantProductSliverAppBar(),

        SliverToBoxAdapter(child: SizedBox(height: 35.h)),

        SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 15.w),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "منتجاتك",
                  style: AppStyle.styleBold24(context).copyWith(
                    color: const Color(0xFF3F3D56),
                    fontWeight: FontWeight.w500,
                  ),
                ),

                GestureDetector(
                  onTap: () {
                    GoRouter.of(context).push(AppRouter.addMerchantProductScreen);
                  },
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 15.w,
                      vertical: 10.h,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.accentBlue,
                      borderRadius: BorderRadius.circular(8.r),
                    ),
                    child: Row(
                      children: [
                        Container(
                          decoration: const BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.white,
                          ),
                          child: Center(
                            child: Icon(
                              Icons.add,
                              color: AppColors.accentBlue,
                              size: 20.sp,
                            ),
                          ),
                        ),

                        SizedBox(width: 10.w),

                        Text(
                          "اضافة منتج",
                          style: AppStyle.styleRegular16(context).copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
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
                  "الكل",
                  style: AppStyle.styleSemiBold20(context).copyWith(
                    color: const Color(0xFF6C6C89),
                    fontWeight: FontWeight.w500,
                  ),
                ),

                Row(
                  children: [
                    Container(
                      height: 35.h,
                      padding: EdgeInsets.symmetric(horizontal: 10.w),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        border: Border.all(
                          color: const Color(0xFF6C6C89),
                          width: 1.w,
                        ),
                        borderRadius: BorderRadius.circular(10.r),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          SvgPicture.asset(
                            Assets.imagesSort,
                            width: 16.w,
                            height: 16.h,
                            fit: BoxFit.contain,
                          ),

                          SizedBox(width: 5.w),

                          Text(
                            "ترتيب",
                            style: AppStyle.styleRegular12(context).copyWith(
                              fontFamily: "IBM Plex Sans Arabic",
                              fontWeight: FontWeight.w400,
                              color: const Color(0xFF6C6C89),
                            ),
                          ),
                        ],
                      ),
                    ),

                    SizedBox(width: 15.w),

                    Container(
                      height: 35.h,
                      padding: EdgeInsets.symmetric(horizontal: 10.w),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        border: Border.all(
                          color: const Color(0xFF6C6C89),
                          width: 1.w,
                        ),
                        borderRadius: BorderRadius.circular(10.r),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          SvgPicture.asset(
                            Assets.imagesFilter,
                            width: 19.w,
                            height: 19.h,
                            fit: BoxFit.contain,
                          ),

                          SizedBox(width: 5.w),

                          Text(
                            "تصنيف",
                            style: AppStyle.styleRegular12(context).copyWith(
                              fontFamily: "IBM Plex Sans Arabic",
                              fontWeight: FontWeight.w400,
                              color: const Color(0xFF6C6C89),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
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
              child: GestureDetector(
                onTap: () {
                  GoRouter.of(
                    context,
                  ).push(AppRouter.merchantProductDetailsScreen);
                },
                child: CustomMerchantProduct(
                  screenWidth: screenWidth,
                  index: index,
                ),
              ),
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
