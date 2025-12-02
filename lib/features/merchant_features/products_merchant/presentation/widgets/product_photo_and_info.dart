import 'package:ardualmuearid/config/widgets/custom_cached_network_image.dart';
import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_images.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/features/merchant_features/products_merchant/data/models/merchant_single_product_model/merchant_single_product_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class ProductPhotoAndInfo extends StatefulWidget {
  const ProductPhotoAndInfo({super.key, required this.product});
  final MerchantSingleProductModel product;
  @override
  State<ProductPhotoAndInfo> createState() => _ProductPhotoAndInfoState();
}

class _ProductPhotoAndInfoState extends State<ProductPhotoAndInfo> {
  final pageController = PageController();
  int currentIndex = 0;

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 340.h,
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(30.r),
          bottomRight: Radius.circular(30.r),
        ),

        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(15),
            spreadRadius: 1,
            blurRadius: 4,
            offset: Offset(0, 1.h),
          ),
        ],
      ),
      child: Stack(
        children: [
          PageView.builder(
            controller: pageController,
            onPageChanged: (index) {
              setState(() {
                currentIndex = index;
              });
            },
            itemCount: widget.product.galleryImages.length,
            itemBuilder: (context, index) {
              return Padding(
                padding: EdgeInsets.only(left: 70.w, right: 50.w, bottom: 20.h),
                child: CustomCachedNetworkImage(
                  imageUrl: widget.product.galleryImages[index],
                ),
              );
            },
          ),

          Positioned(
            left: 20.w,
            top: 8.h,

            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                SizedBox(height: 30.h),
                Row(
                  children: [
                    Text(
                      widget.product.viewsCount.toString(),
                      style: AppStyle.styleRegular15(context).copyWith(
                        color: AppColors.accentBlue,
                        fontWeight: FontWeight.w500,
                      ),
                    ),

                    SizedBox(width: 4.w),

                    SvgPicture.asset(
                      Assets.imagesViewAuction,
                      width: 16.w,
                      height: 16.h,
                      fit: BoxFit.contain,
                    ),
                  ],
                ),

                SizedBox(height: 30.h),

                Row(
                  children: [
                    Text(
                      widget.product.ordersCount.toString(),
                      style: AppStyle.styleRegular15(context).copyWith(
                        color: AppColors.accentBlue,
                        fontWeight: FontWeight.w500,
                      ),
                    ),

                    SizedBox(width: 4.w),

                    SvgPicture.asset(
                      Assets.imagesCartAuction,
                      width: 19.w,
                      height: 19.h,
                      fit: BoxFit.contain,
                    ),
                  ],
                ),
                SizedBox(height: 30.h),

                Row(
                  children: [
                    Text(
                       widget.product.wishlistAddsCount.toString(),
                      style: AppStyle.styleRegular15(context).copyWith(
                        color: AppColors.accentBlue,
                        fontWeight: FontWeight.w500,
                      ),
                    ),

                    SizedBox(width: 4.w),

                    SvgPicture.asset(
                      Assets.imagesHeartAuction,
                      width: 17.w,
                      height: 17.h,
                      fit: BoxFit.contain,
                    ),
                  ],
                ),

                // SizedBox(height: 30.h),

                // Row(
                //   children: [
                //     Text(
                //       "40",
                //       style: AppStyle.styleRegular15(context).copyWith(
                //         color: AppColors.accentBlue,
                //         fontWeight: FontWeight.w500,
                //       ),
                //     ),

                //     SizedBox(width: 4.w),

                //     SvgPicture.asset(
                //       Assets.imagesShareAuction,
                //       width: 19.w,
                //       height: 19.h,
                //       fit: BoxFit.contain,
                //     ),
                //   ],
                // ),
              ],
            ),
          ),

          Positioned(
            bottom: 30.h,
            left: 0,
            right: 0,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                widget.product.galleryImages.length,
                (index) => Container(
                  margin: EdgeInsets.symmetric(horizontal: 2.w),
                  width: currentIndex == index ? 26.w : 7.w,
                  height: currentIndex == index ? 5.h : 7.h,
                  decoration: BoxDecoration(
                    color: currentIndex == index
                        ? AppColors.accentBlue
                        : const Color(0xFFD8D8D8),
                    borderRadius: BorderRadius.circular(4.r),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
