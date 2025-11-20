import 'package:ardualmuearid/config/widgets/custom_cached_network_image.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/features/user_features/auctions/data/models/get_auction_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AuctionGridItemBuilding extends StatelessWidget {
  final GetAuctionModel auction;
  const AuctionGridItemBuilding({super.key, required this.auction});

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
            child: CustomCachedNetworkImage(
              imageUrl: auction.mainImage,
              fit: BoxFit.cover,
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
                            auction.name,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: AppStyle.styleRegular16(context).copyWith(
                              color: const Color(0xFF3F3D56),
                              fontFamily: "Almarai",
                              fontWeight: FontWeight.w600,
                            ),
                            // textDirection: TextDirection.ltr,
                          ),

                          SizedBox(height: 4.h),

                           Text(
                            auction.description,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: AppStyle.styleRegular14(context).copyWith(
                              fontFamily: "Almarai",
                              color: const Color(0xFF3F3D56),
                              fontWeight: FontWeight.w500,
                            ),
                            // textDirection: TextDirection.ltr,
                          ),

                          SizedBox(height: 10.h),

                          // // Price information
                          // FittedBox(
                          //   child: Row(
                          //     mainAxisAlignment: MainAxisAlignment.start,
                          //     children: [
                          //       Text(
                          //         "السعر الحالي : ",
                          //         style: AppStyle.styleRegular16(context)
                          //             .copyWith(
                          //               fontWeight: FontWeight.w500,
                          //               color: const Color(0xFF008000),
                          //             ),
                          //       ),
                          //       SizedBox(width: 5.w),
                          //       Row(
                          //         children: [
                          //           Text(
                          //             "RS",
                          //             style: AppStyle.styleRegular16(context)
                          //                 .copyWith(
                          //                   color: const Color(0xFF008000),
                          //                   fontWeight: FontWeight.w600,
                          //                 ),
                          //           ),
                          //           SizedBox(width: 3.w),
                          //           Text(
                          //             originalPrice,
                          //             style: AppStyle.styleRegular16(context)
                          //                 .copyWith(
                          //                   color: const Color(0xFF008000),
                          //                   fontWeight: FontWeight.w600,
                          //                 ),
                          //           ),
                          //         ],
                          //       ),
                          //     ],
                          //   ),
                          // ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(height: 10.h),
              // CustomElevatedButtonWithoutGradient(
              //   elevation: 0,
              //   verticalPadding: 10.h,
              //   backgroundColor: AppColors.accentBlue,
              //   child: Row(
              //     children: [
              //       Text(
              //         "مزايدة الآن",
              //         style: AppStyle.styleRegular16(context).copyWith(
              //           color: Colors.white,
              //           fontWeight: FontWeight.w500,
              //         ),
              //       ),

              //       SizedBox(width: 10.w),

              //       SvgPicture.asset(
              //         Assets.imagesAuctionIcon,
              //         width: 24.w,
              //         height: 24.h,
              //         fit: BoxFit.contain,
              //       ),
              //     ],
              //   ),
              //   onPressed: () {
              //     showAuctionBottomSheet(
              //       context,
              //       currentPrice: 120.0,
              //       // onSubmitBid: (bidAmount) {},
              //     );
              //   },
              // ),
            ],
          ),
        ),
      ],
    );
  }
}
