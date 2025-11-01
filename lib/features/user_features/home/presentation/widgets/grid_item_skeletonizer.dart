
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class GridItemSkeletonizer extends StatelessWidget {
  final String imageUrl;
  final String productName;
  final String originalPrice;
  final String averageRating;
  final String outPrice;
  final String productId;
  final VoidCallback onAddtoCartTap;
  final VoidCallback onWishListTap;
  final String currencyCode;
  final String currencySymbol;
  final bool isInWishList;
  const GridItemSkeletonizer({
    super.key,
    required this.imageUrl,
    required this.productName,
    required this.originalPrice,
    required this.onAddtoCartTap,
    required this.onWishListTap,
    required this.averageRating,
    required this.outPrice,
    required this.productId,
    required this.currencyCode,
    required this.currencySymbol,
    required this.isInWishList,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Product image and discount badge
        Container(
          decoration: BoxDecoration(
            color: Colors.transparent,
            borderRadius: BorderRadius.circular(8.r),
            border: Border.all(color: const Color(0xFFDEDEDE), width: 1.w),
          ),
          child: AspectRatio(
            aspectRatio: 1.0,
            child: Stack(children: [Image.asset(imageUrl, fit: BoxFit.cover)]),
          ),
        ),

        // Product details
        Expanded(
          child: Padding(
            padding: EdgeInsets.all(8.r),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Product name
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            productName,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: AppStyle.styleRegular14(context).copyWith(
                              color: const Color(0xFF3F3D56),
                              fontWeight: FontWeight.w500,
                            ),
                            // textDirection: TextDirection.ltr,
                          ),

                          SizedBox(height: 6.h),

                          // Price information
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Text(
                                        "RS",
                                        style: AppStyle.styleRegular14(context)
                                            .copyWith(
                                              color: const Color(0xFF3F3D56),
                                              fontWeight: FontWeight.w500,
                                            ),
                                      ),
                                      SizedBox(width: 5.w),
                                      Text(
                                        originalPrice,
                                        style: AppStyle.styleRegular14(context)
                                            .copyWith(
                                              color: const Color(0xFF3F3D56),
                                              fontWeight: FontWeight.w500,
                                            ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ],
                          ),

                          // SizedBox(height: 6.h),
                        ],
                      ),
                    ),

                    // GestureDetector(
                    //   onTap: () {
                    //     // GoRouter.of(
                    //     //   context,
                    //     // ).push(AppRouter.productDetails, extra: productId);
                    //   },
                    //   child: SvgPicture.asset(
                    //     Assets.imagesAddToCart,
                    //     width: 30.w,
                    //     height: 30.h,
                    //     fit: BoxFit.cover,
                    //   ),
                    // ),
                  ],
                ),

                SizedBox(height: 6.h),

                // const Row(
                //   children: [
                //     Expanded(
                //       child: Divider(color: Color(0xFFDEDEDE), thickness: 1),
                //     ),
                //   ],
                // ),
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 10.w,
                    vertical: 4.h,
                  ),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(6.r),
                    color: const Color(0xFFFFF4DD),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        averageRating,
                        style: AppStyle.styleRegular12(
                          context,
                        ).copyWith(color: const Color(0xFF484C52)),
                      ),
                      SizedBox(width: 2.w),
                      Icon(Icons.star, color: Colors.amber, size: 14.sp),

                      SizedBox(width: 4.w),
                      Text(
                        "(50  تقييم)",
                        style: AppStyle.styleRegular12(context).copyWith(
                          fontFamily: "Almarai",
                          color: const Color(0xFF6C6C89),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
