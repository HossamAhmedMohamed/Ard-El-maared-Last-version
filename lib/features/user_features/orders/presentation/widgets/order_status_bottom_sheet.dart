import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/features/user_features/orders/data/models/order_status_item_model.dart';
import 'package:ardualmuearid/features/user_features/orders/presentation/widgets/order_status_item_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

// Model للبيانات

class OrderStatusBottomSheet extends StatelessWidget {
  final List<OrderStatusItemModel> trackingItems;

  const OrderStatusBottomSheet({super.key, required this.trackingItems});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.6,
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20.r),
          topRight: Radius.circular(20.r),
        ),
      ),
      child: Column(
        children: [
          // Header
          Container(
            padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "تتبع الطلب",
                  style: AppStyle.styleRegular18(context).copyWith(
                    color: AppColors.black,
                    fontWeight: FontWeight.w400,
                    fontFamily: "Cairo",
                  ),
                ),
                 const Spacer(),

                GestureDetector(
                  onTap: () => GoRouter.of(context).pop(),
                  child: Icon(Icons.close, size: 24.sp, color: AppColors.black),
                ),

                SizedBox(width: 10.w),
              ],
            ),
          ),

         

       
         Expanded(
            child: Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    padding: EdgeInsets.symmetric(
                      horizontal: 20.w,
                      vertical: 10.h,
                    ),
                    itemCount: trackingItems.length,
                    itemBuilder: (context, index) => OrderStatusItemWidget(
                      item: trackingItems[index],
                      isCurrent: index < trackingItems.length - 1
                          ? trackingItems[index].isCompleted &&
                                trackingItems[index + 1].isCompleted
                          : false,

                      isFirst: index == 0,
                      isLast: index == trackingItems.length - 1,
                      // isCurrent: index == trackingItems.length - 2, // Assuming last item is current
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
