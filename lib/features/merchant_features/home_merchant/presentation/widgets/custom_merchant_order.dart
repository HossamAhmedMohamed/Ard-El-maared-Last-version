 
import 'package:ardualmuearid/config/widgets/custom_elevated_button_without_gradient.dart';
import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_images.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class CustomMerchantOrder extends StatefulWidget {
  const CustomMerchantOrder({super.key, required this.index});
  final int index;

  @override
  State<CustomMerchantOrder> createState() => _CustomMerchantOrderState();
}

class _CustomMerchantOrderState extends State<CustomMerchantOrder> {
  List<String> orders = [
    "عطر بروج Brouj",
    "عطر أفنان Afnan",
    "عطر سواد سواد",
    "عطر سواد سواد",
    "عطر سواد سواد",
  ];
  bool showMore = false;
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration:  BoxDecoration(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(14.r),
        border: Border.all(
          color: const Color(0xFFDEDEDE),
          width: 1.w
        )
      ),
      margin: EdgeInsets.symmetric(horizontal: 15.w),
      padding: EdgeInsets.symmetric(vertical: 15.h),
      child: Column(
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 15.w),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Image.asset(
                      width: 25.w,
                      height: 25.h,
                      fit: BoxFit.contain,
                      Assets.imagesPersonAccount,
                    ),

                    SizedBox(width: 8.w),
                    Text(
                      'رحمة شهاب',
                      style: AppStyle.styleRegular14(context).copyWith(
                        fontWeight: FontWeight.w500,
                        color: const Color(0XFF6C6C89),
                      ),
                    ),
                  ],
                ),

                Row(
                  children: [
                    SvgPicture.asset(
                      width: 16.w,
                      height: 16.h,
                      fit: BoxFit.contain,
                      Assets.imagesClock,
                    ),

                    SizedBox(width: 5.w),

                    Text(
                      "منذ 4 د",
                      style: AppStyle.styleRegular14(context).copyWith(
                        color: const Color(0xFFB2B2B2),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          SizedBox(height: 15.h),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 15.w),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "تفاصيل الطلب",
                  style: AppStyle.styleRegular15(context).copyWith(
                    fontWeight: FontWeight.w500,
                    color: AppColors.accentBlue,
                  ),
                ),

                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 15.w,
                    vertical: 10.h,
                  ),
                  decoration: BoxDecoration(
                    color: widget.index == 1
                        ? const Color(0xFFF8E9E9)
                        : const Color(0xFFDEEBFF),
                    borderRadius: BorderRadius.circular(30.r),
                  ),
                  child: Text(
                    widget.index == 1 ? "ملغي" : "قيد التوصيل",
                    style: AppStyle.styleRegular12(context).copyWith(
                      color: widget.index == 1
                          ? const Color(0xFFB92123)
                          : AppColors.accentBlue,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
          ),

          SizedBox(height: 7.h),

          Row(
            children: [
              Expanded(
                child: Divider(thickness: 1.w, color: const Color(0xFFDEDEDE)),
              ),
            ],
          ),

          SizedBox(height: 10.h),

          Padding(
            padding: EdgeInsets.symmetric(horizontal: 15.w),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: List.generate(
                      orders.length > 2
                          ? showMore
                                ? orders.length
                                : 2
                          : orders.length,
                      (index) {
                        return Padding(
                          padding: EdgeInsets.only(bottom: 10.h),
                          child: Text(
                            "${index + 1}- ${orders[index]}",
                            overflow: TextOverflow.ellipsis,
                            maxLines: 2,
                            style: AppStyle.styleRegular13(context).copyWith(
                              fontWeight: FontWeight.w500,
                              color: const Color(0xFF6C6C89),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),

                Column(
                  children: [
                    Text(
                      "اجمالي المبلغ",
                      style: AppStyle.styleRegular14(
                        context,
                      ).copyWith(
                          fontWeight: FontWeight.w500,
                        color: const Color(0xFF6C6C89)),
                    ),
                    SizedBox(height: 8.w),
                    Text(
                      "120 ج.م",
                      style: AppStyle.styleRegular15(context).copyWith(
                        color: AppColors.accentBlue,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          SizedBox(height: 5.h),

          Padding(
            padding: EdgeInsets.symmetric(horizontal: 15.w),
            child: CustomElevatedButtonWithoutGradient(
              verticalPadding: 5.h,
              elevation: 0,
              raduis: 13.r,
              backgroundColor: const Color(0xFFF2F2F2),
              onPressed: () {
                setState(() {
                  showMore = !showMore;
                });
              },
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    showMore ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down,
                    size: 20.sp,
                    color: const Color(0xFF3F3D56),
                  ),
                  SizedBox(width: 8.w),

                  Text(
                    showMore ? "عرض اقل" : "عرض المزيد",
                    style: AppStyle.styleRegular13(context).copyWith(
                      fontWeight: FontWeight.w600,
                      color: const Color(0xFF3F3D56),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
