import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_images.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/features/user_features/home/data/models/products_response_model/product_response_model.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:skeletonizer/skeletonizer.dart';

class CustomPromoterPrdouctsSharing extends StatelessWidget {
  const CustomPromoterPrdouctsSharing({
    super.key,
    required this.screenWidth,
    this.trailingWidget,
    required this.product,
  });
  final ProductResponseModel product;
  final double screenWidth;
  final Widget? trailingWidget;
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 15.w),
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
      decoration: BoxDecoration(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: const Color(0xFFDEDEDE), width: 1.w),
      ),

      child: Row(
        crossAxisAlignment: trailingWidget == null
            ? CrossAxisAlignment.center
            : CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: screenWidth > 600 ? 90.w : 75.w,
            child: AspectRatio(
              aspectRatio: 70.w / 78.h,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(8.r),
                child: CachedNetworkImage(
                  fit: BoxFit.cover,
                  imageUrl: product.mainImage ?? "",
                  imageBuilder: (context, imageProvider) => Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8.0),
                      image: DecorationImage(
                        image: imageProvider,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  placeholder: (context, url) => Skeletonizer(
                    enabled: true,
                    child: Image.asset(
                      Assets.imagesPerfuiemOrange,
                      fit: BoxFit.cover,
                    ),
                  ),
                  errorWidget: (context, url, error) =>
                      const Center(child: Icon(Icons.error)),
                ),
              ),
            ),
          ),

          SizedBox(width: 24.w),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  overflow: TextOverflow.ellipsis,
                  maxLines: 2,
                   product.nameAr,
                  style: AppStyle.styleRegular15(
                    context,
                  ).copyWith(color: Colors.black, fontWeight: FontWeight.w500),
                ),

                SizedBox(height: 8.h),

                Text(
                  textDirection: TextDirection.ltr,
                  overflow: TextOverflow.ellipsis,
                  maxLines: 2,
                 product.discountedPrice.toString(),
                  style: AppStyle.styleRegular14(context).copyWith(
                    color: const Color(0xFF6C6C89),
                    fontWeight: FontWeight.w500,
                  ),
                ),

                SizedBox(height: 8.h),

                Row(
                  children: [
                    Text(
                       product.avgRating,
                      style: AppStyle.styleRegular12(
                        context,
                      ).copyWith(color: const Color(0xFF484C52)),
                    ),

                    // SizedBox(width: 5.w),
                    Icon(Icons.star, color: Colors.amber, size: 14.sp),

                    SizedBox(width: 4.w),
                    Text(
                      "(${product.reviewCount}  تقييم)",
                      style: AppStyle.styleRegular12(
                        context,
                      ).copyWith(color: const Color(0xFFF9B023)),
                    ),
                  ],
                ),
              ],
            ),
          ),

          SizedBox(width: 5.w),

          trailingWidget ??
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        product.viewsCount.toString(),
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

                  SizedBox(height: 10.h),

                  Row(
                    children: [
                      Text(
                         product.ordersCount.toString(),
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
                ],
              ),

          SizedBox(width: trailingWidget != null ? 0 : 10.w),
        ],
      ),
    );
  }
}
