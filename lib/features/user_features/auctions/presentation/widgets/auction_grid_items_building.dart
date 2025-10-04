import 'package:ardualmuearid/config/widgets/custom_elevated_button_without_gradient.dart';
import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_images.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/features/user_features/auctions/presentation/widgets/provide_auction_bottom_sheet_widget.dart';
import 'package:ardualmuearid/features/user_features/auctions/presentation/widgets/timer_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class AuctionGridItemBuilding extends StatelessWidget {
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
  final int index;
  final Color? containerTimerColor;
  const AuctionGridItemBuilding({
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
    required this.index,
    this.containerTimerColor,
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
            child: Stack(
              children: [
                Image.asset(imageUrl, fit: BoxFit.cover),

                Positioned(
                  bottom: 8.h,
                  right: 0,
                  left: 0,
                  child: Align(
                    alignment: Alignment.center,
                    child: AdvancedTimerContainer(
                      initialDuration: const Duration(
                        hours: 13,
                        minutes: 34,
                        seconds: 2,
                      ),

                      onClose: () {
                        // Handle close
                      },
                      backgroundColor:
                          containerTimerColor ?? const Color(0xFFFF0004),
                      textColor: Colors.white,
                    ),
                  ),
                ),
                Positioned(
                  left: 10.w,
                  top: 8.h,
                  child: InkWell(
                    onTap: onWishListTap,
                    child: Container(
                      width: 31.w,
                      height: 31.h,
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
                          width: 20.w,
                          height: 20.h,
                        ),
                      ),
                    ),
                  ),
                ),

                // CachedNetworkImage(
                //   fit: BoxFit.cover,
                //   imageUrl: imageUrl,
                //   imageBuilder: (context, imageProvider) => Container(
                //     decoration: BoxDecoration(
                //       borderRadius: BorderRadius.circular(8.0),
                //       image: DecorationImage(
                //         image: imageProvider,
                //         fit: BoxFit.cover,
                //       ),
                //     ),
                //   ),
                //   placeholder: (context, url) => Skeletonizer(
                //     enabled: true,
                //     child: AspectRatio(
                //       aspectRatio: 1.0,
                //       child: Image.asset(Assets.imagesPerfuiemOrange, fit: BoxFit.cover),
                //     ),
                //   ),
                //   errorWidget: (context, url, error) => const Center(child: Icon(Icons.error)),
                // ),
              ],
            ),
          ),
        ),

        // Product details
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Product name
              Padding(
                padding: EdgeInsets.all(8.r),
                child: Row(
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
                              fontWeight: FontWeight.w500,
                            ),
                            // textDirection: TextDirection.ltr,
                          ),

                          SizedBox(height: 4.h),

                          Row(
                            children: [
                              Text(
                                averageRating,
                                style: AppStyle.styleRegular14(
                                  context,
                                ).copyWith(color: const Color(0xFF484C52)),
                              ),
                              SizedBox(width: 2.w),
                              Icon(
                                Icons.star,
                                color: Colors.amber,
                                size: 14.sp,
                              ),

                              SizedBox(width: 4.w),
                              Text(
                                "(50  تقييم)",
                                style: AppStyle.styleRegular13(
                                  context,
                                ).copyWith(color: const Color(0xFFF9B023)),
                              ),
                            ],
                          ),

                          SizedBox(height: 10.h),

                          // Price information
                          FittedBox(
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Text(
                                  "السعر الحالي : ",
                                  style: AppStyle.styleRegular16(context)
                                      .copyWith(
                                        fontWeight: FontWeight.w500,
                                        color: const Color(0xFF008000),
                                      ),
                                ),
                                SizedBox(width: 5.w),
                                Row(
                                  children: [
                                    Text(
                                      "RS",
                                      style: AppStyle.styleRegular16(context)
                                          .copyWith(
                                            color: const Color(0xFF008000),
                                            fontWeight: FontWeight.w600,
                                          ),
                                    ),
                                    SizedBox(width: 3.w),
                                    Text(
                                      originalPrice,
                                      style: AppStyle.styleRegular16(context)
                                          .copyWith(
                                            color: const Color(0xFF008000),
                                            fontWeight: FontWeight.w600,
                                          ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(height: 10.h),
              CustomElevatedButtonWithoutGradient(
                elevation: 0,
                verticalPadding: 10.h,
                backgroundColor: AppColors.accentBlue,
                child: Row(
                  children: [
                    Text(
                      "مزايدة الآن",
                      style: AppStyle.styleRegular16(context).copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w500,
                      ),
                    ),

                    SizedBox(width: 10.w),

                    SvgPicture.asset(
                      Assets.imagesAuctionIcon,
                      width: 24.w,
                      height: 24.h,
                      fit: BoxFit.contain,
                    ),
                  ],
                ),
                onPressed: () {
                  showAuctionBottomSheet(
                    context,
                    currentPrice: 120.0,
                    // onSubmitBid: (bidAmount) {},
                  );
                },
              ),
            ],
          ),
        ),
      ],
    );
  }
}
