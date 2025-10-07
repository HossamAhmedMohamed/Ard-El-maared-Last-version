import 'package:ardualmuearid/config/widgets/custom_box_decoration.dart';
import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_images.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomMerchantOrderDetails extends StatelessWidget {
  const CustomMerchantOrderDetails({
    super.key,
    required this.image,
    required this.title,
    required this.total,
    required this.quantity,
    required this.currency,
  });
  final String image;
  final String title;
  final String total;
  final String quantity;
  final String currency;
  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    return Container(
      decoration: getContainerBoxDecoration(),
      margin: EdgeInsets.symmetric(horizontal: 20.w),
      padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 10.h),
      child: Column(
        children: [
          Row(
            children: [
              SizedBox(
                width: screenWidth > 600 ? 90.w : 66.w,
                child: AspectRatio(
                  aspectRatio: 1.0,
                  child: Image.asset(Assets.imagesPerfuiemOrange),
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
                        Text(
                          "اللون :",
                          style: AppStyle.styleRegular12(context).copyWith(
                            color: const Color(0xFF2D2D2D),
                            fontWeight: FontWeight.w400,
                          ),
                        ),

                        SizedBox(width: 5.w),

                        Text(
                          "ابيض",
                          style: AppStyle.styleRegular12(context).copyWith(
                            color: const Color(0xFF2D2D2D),
                            fontWeight: FontWeight.w400,
                          ),
                        ),

                        SizedBox(width: 15.w),

                        Text(
                          "المقاس: 30",
                          style: AppStyle.styleRegular12(context).copyWith(
                            color: const Color(0xFF2D2D2D),
                            fontWeight: FontWeight.w400,
                          ),
                        ),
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
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 10.w),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "الكمية : $quantity",
                  style: AppStyle.styleRegular13(context).copyWith(
                    color: const Color(0xFF484C52),
                    fontWeight: FontWeight.w400,
                  ),
                ),
            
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
                      "$total ر.ق",
                      style: AppStyle.styleRegular14(context).copyWith(
                        color: AppColors.accentBlue,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
            
                    SizedBox(width: 7.w),
            
                    Text(
                      "50 ر.ق",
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
          ),
        ],
      ),
    );
  }
}
