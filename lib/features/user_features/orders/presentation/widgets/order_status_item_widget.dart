 
import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/features/user_features/orders/data/models/order_status_item_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';

class OrderStatusItemWidget extends StatelessWidget {
  final OrderStatusItemModel item;
  final bool isFirst;
  final bool isLast;
  final bool isCurrent;

  const OrderStatusItemWidget({
    super.key,
    required this.item,
    required this.isFirst,
    required this.isLast,
    required this.isCurrent,
    // this.isCurrent = false,
  });

  @override
  Widget build(BuildContext context) {
  
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Step indicator and line
        Column(
       
          children: [
            // Circle indicator
            Container(
              width: 12.w,
              height: 12.h,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: item.isCompleted
                    ? AppColors.primaryColor
                    : AppColors.grayA6.withAlpha(127),
              ),
            ),
            // Vertical line
            if (!isLast)
              Container(
                width: 1.5.w,
                height:  50.h,
                color: isCurrent ? AppColors.primaryColor : const Color(0xFFA6A6A6),
              ),
          ],
        ),

        SizedBox(width: 16.w),

        // Content
        Expanded(
          child: Padding(
            padding: EdgeInsets.only(bottom: isLast ? 0 : 24.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Status title
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      item.title,
                      style: AppStyle.styleRegular14(context).copyWith(
                        color: item.isCompleted ? AppColors.black : const Color(0xFF6C6C6C),
                        fontWeight: FontWeight.w400,
                        fontFamily: "Cairo",
                      ),
                    ),

                    Text(
                      DateFormat('h:mm a').format( DateTime.now()),
                      style: AppStyle.styleRegular13(
                        context,
                      ).copyWith(
                        fontFamily: "Cairo",
                        color: const Color(0xFFA6A6A6)),
                    ),
                  ],
                ),

                // SizedBox(height: 4.h),

                // Date and time

                // Description if exists
                // if (item.subtitle.isNotEmpty) ...[
                //   SizedBox(height: 4.h),
                //   Text(
                //     item.subtitle,
                //     style: AppStyle.styleRegular14(
                //       context,
                //     ).copyWith(color: AppColors.grayA6.withAlpha(200)),
                //   ),
                // ],
              ],
            ),
          ),
        ),
      ],
    );
  }
}