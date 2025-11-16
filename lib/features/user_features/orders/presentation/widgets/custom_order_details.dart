import 'package:ardualmuearid/config/widgets/custom_box_decoration.dart';
import 'package:ardualmuearid/config/widgets/custom_cached_network_image.dart';
import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomOrderDetails extends StatelessWidget {
  const CustomOrderDetails({
    super.key,
    required this.image,
    required this.title,
    required this.discountedPrice,
    required this.originalrice,
    required this.quantity,
    required this.currency,
    required this.color,
    required this.hexColor,
    required this.size,
  });
  final String? image;
  final String title;
  final String discountedPrice;
  final String originalrice;
  final String quantity;
  final String currency;
  final Color? color;
  final String hexColor;
  final String size;
  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    return Container(
      decoration: getContainerBoxDecoration(),
      margin: EdgeInsets.symmetric(horizontal: 20.w),
      padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 10.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              SizedBox(
                width: screenWidth > 600 ? 90.w : 66.w,
                child: AspectRatio(
                  aspectRatio: 1.0,
                  child: CustomCachedNetworkImage(imageUrl: image ?? ""),
                ),
              ),
              SizedBox(width: 15.w),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,

                      title,
                      style: AppStyle.styleRegular12(context).copyWith(
                        color: AppColors.black,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(height: 10.h),

                    Row(
                      children: [
                        

                        if(hexColor.isNotEmpty ) ... [ 
                          Text(
                          "اللون :",
                          style: AppStyle.styleRegular12(context).copyWith(
                            color: const Color(0xFF2D2D2D),
                            fontWeight: FontWeight.w400,
                          ),
                        ),

                        SizedBox(width: 5.w),
                          Container(
                          width: 25.w,
                          height: 25.h,
                          decoration: BoxDecoration(
                            color: color,
                            shape: BoxShape.circle,
                          ),
                        ),

                        SizedBox(width: 15.w)],

                        if(size.isNotEmpty) ... [
                          Text(
                          "المقاس: $size",
                          style: AppStyle.styleRegular12(context).copyWith(
                            color: const Color(0xFF2D2D2D),
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        ]
                        
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),

          SizedBox(height: 10.h),

          const Row(
            children: [Expanded(child: Divider(color: Color(0xFFF0F0F0)))],
          ),
          SizedBox(height: 10.h),
            Text(
                  "الكمية : $quantity",
                  style: AppStyle.styleRegular13(context).copyWith(
                    color: const Color(0xFF484C52),
                    fontWeight: FontWeight.w400,
                  ),
                ),
          SizedBox(height: 10.h),
          Row(
            children: [
              Text(
                "اجمالي : ",
                style: AppStyle.styleRegular12(context).copyWith(
                  color: AppColors.black,
                  fontWeight: FontWeight.w600,
                ),
              ),
          
              // SizedBox(width: 5.w),
              // Text(
              //   currency,
              //   style: AppStyle.styleRegular14(context).copyWith(
              //     color: AppColors.accentBlue,
              //     fontWeight: FontWeight.w500,
              //   ),
              // ),
              SizedBox(width: 5.w),
              Text(
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                textDirection: TextDirection.ltr,
                "$discountedPrice $currency",
                style: AppStyle.styleRegular14(context).copyWith(
                  color: AppColors.accentBlue,
                  fontWeight: FontWeight.w500,
                ),
              ),
          
              SizedBox(width: 7.w),
          
              Text(
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                textDirection: TextDirection.ltr,
                "$originalrice $currency",
                style: AppStyle.styleRegular11(context).copyWith(
                  color: const Color(0xFFB0B0B0),
                  fontWeight: FontWeight.w600,
                  decoration: TextDecoration.lineThrough,
                  decorationColor: const Color(0xFFB0B0B0),
                  fontFamily: "IBM Plex Sans Arabic",
                ),
              ),

            ],
          ),
        ],
      ),
    );
  }
}
