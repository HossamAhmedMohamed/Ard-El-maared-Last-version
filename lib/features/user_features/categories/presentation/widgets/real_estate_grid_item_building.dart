import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_images.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class RealEstateGridItemBuilding extends StatelessWidget {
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
  const RealEstateGridItemBuilding({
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
        Stack(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8.r),
              child: Image.asset(
                height: 134.h,
                width: double.infinity,
                imageUrl, fit: BoxFit.cover),
            ),
                
            Positioned(
              right: 10.w,
              top: 8.h,
              child: InkWell(
                onTap: onWishListTap,
                child: Container(
                  width: 27.w,
                  height: 27.h,
                  padding: EdgeInsets.all(3.r),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: const Color(0xFFD1D1DB),
                      width: 1.w,
                    ),
                  ),
                  child: Center(
                    child: SvgPicture.asset(
                      isInWishList
                          ? Assets.imagesNewwwActiveHeart
                          : Assets.imagesNewwwInactiveHeart,
                      width: 18.w,
                      height: 18.h,
                      fit: BoxFit.contain,
                    ),
                  ),
                ),
              ),
            ),
          ],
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
                            style: AppStyle.styleRegular15(context).copyWith(
                              color: const Color(0xFF3F3D56),
                              fontWeight: FontWeight.w400,
                              fontFamily: "Almarai",
                            ),
                            // textDirection: TextDirection.ltr,
                          ),

                          SizedBox(height: 8.h),

                          // Price information
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Text(
                                    "3 غرف",
                                    style: AppStyle.styleRegular12(context)
                                        .copyWith(
                                          fontFamily: "Almarai",
                                          color: const Color(0xFF6C6C89),
                                           
                                        ),
                                  ),
                                  SizedBox(width: 5.w),

                                  Container(
                                    width: 1.w,
                                    height: 12.h,
                                    color: const Color(0xFF6C6C89),
                                  ),

                                  SizedBox(width: 5.w),
                                  Text(
                                    "300 م",
                                    style: AppStyle.styleRegular12(context)
                                        .copyWith(
                                          color: const Color(0xFF6C6C89),
                                          fontFamily: "Almarai",
                                        ),
                                  ),
                                ],
                              ),
                            ],
                          ),

                            SizedBox(height: 12.h),

                            Text("215,000 د .ك", style: AppStyle.styleRegular16(context).copyWith(
                              color: AppColors.accentBlue,
                              fontWeight: FontWeight.w700,
                              fontFamily: "Almarai",
                            ),)

                          // SizedBox(height: 6.h),
                        ],
                      ),
                    ),

                   
                  ],
                ),

         
               

                 
              ],
            ),
          ),
        ),
      ],
    );
  }
}
