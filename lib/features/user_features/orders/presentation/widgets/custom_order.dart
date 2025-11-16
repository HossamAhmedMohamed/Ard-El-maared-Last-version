import 'package:ardualmuearid/config/widgets/custom_box_decoration.dart';
import 'package:ardualmuearid/config/widgets/custom_elevated_button_without_gradient.dart';
import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_images.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/features/user_features/orders/data/models/orders_response_model/order_response_model.dart';
import 'package:ardualmuearid/routing/app_router.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

class CustomOrder extends StatelessWidget {
  const CustomOrder({super.key, required this.order});
  final OrdersResponseModel order;
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: getContainerBoxDecoration(),
      margin: EdgeInsets.symmetric(horizontal: 20.w),
      padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 10.h),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 6.h),
                decoration: BoxDecoration(
                  color: order.status == "CANCELLED"
                            ? const Color(0xFFF8E9E9) : const Color(0xFFCAFFAD),
                  borderRadius: BorderRadius.circular(6.r),
                ),
                child: Row(
                  children: [
                    SvgPicture.asset(
                      Assets.imagesDelivery,
                      width: 16.w,
                      height: 16.h,
                      fit: BoxFit.contain,
                    ),
                    SizedBox(width: 5.w),
                    Text(
                      order.status == "CANCELLED"
                          ? "تم الالغاء"
                          : order.status == "PENDING"
                          ? "قيد التوصيل"
                          : order.status == "DELIVERED"
                          ? "تم التوصيل"
                          : order.status ?? "",
                      style: AppStyle.styleRegular12(context).copyWith(
                        color: order.status == "CANCELLED"
                            ? const Color(0xFFB92123)
                            : const Color(0xFF1E8100),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),

              // Text(
              //   "سيصل خلال يوم",
              //   style: AppStyle.styleRegular13(
              //     context,
              //   ).copyWith(fontFamily: "Cairo", color: const Color(0xFF484C52)),
              // ),
            ],
          ),

          SizedBox(height: 20.h),

          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "رقم الطلب : ${order.orderNumber ?? ""}",
                      style: AppStyle.styleRegular14(context).copyWith(
                        color: AppColors.black,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    SizedBox(height: 7.h),
                    Text(
                      "الكمية : ${order.items?.length.toString()}",
                      style: AppStyle.styleRegular14(
                        context,
                      ).copyWith(color: const Color(0xFF484C52)),
                    ),

                    SizedBox(height: 7.h),
                    Text(
                      DateFormat('d MMMM h:mm a')
                          .format(order.createdAt ?? DateTime.now())
                          .replaceAll('ص', 'صباحاً')
                          .replaceAll('م', 'مساءً'),
                      style: AppStyle.styleRegular12(
                        context,
                      ).copyWith(color: const Color(0xFF484C52)),
                    ),
                  ],
                ),
              ),

              Row(
                children: [
                  Text(
                    "اجمالي :",
                    style: AppStyle.styleRegular14(
                      context,
                    ).copyWith(color: const Color(0xFF6C6C6C)),
                  ),
                  SizedBox(width: 8.w),
                  Text(
                    "${order.totalAmount} ج.م",
                    style: AppStyle.styleRegular14(context).copyWith(
                      color: AppColors.accentBlue,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ],
          ),

          SizedBox(height: 10.h),

          Row(
            children: [
              Expanded(
                child: Divider(
                  thickness: 1.5.w,
                  color: const Color(0xFFF0F0F0),
                ),
              ),
            ],
          ),
          SizedBox(height: 10.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              const Expanded(child: SizedBox()),

              // SizedBox(width: 15.w),
              Expanded(
                flex: 3,
                child: Row(
                  children: [
                    const Spacer(),
                    // Expanded(
                    //   child: CustomElevatedButtonWithoutGradient(
                    //     elevation: 0,
                    //     backgroundColor: AppColors.accentBlue,
                    //     verticalPadding: 5.h,
                    //     horizontalPadding: 4.w,
                    //     child: Text(
                    //       "تتبع الطلب",
                    //       style: AppStyle.styleRegular14(
                    //         context,
                    //       ).copyWith(color: AppColors.white),
                    //     ),
                    //     onPressed: () {
                    //       showOrderTrackingModal(context);
                    //     },
                    //   ),
                    // ),
                    SizedBox(width: 15.w),
                    Expanded(
                      child: CustomElevatedButtonWithoutGradient(
                        elevation: 0,
                        backgroundColor: AppColors.white,

                        borderColor: AppColors.accentBlue,
                        verticalPadding: 5.h,
                        horizontalPadding: 4.w,
                        child: Text(
                          "تفاصيل الطلب",
                          style: AppStyle.styleRegular14(
                            context,
                          ).copyWith(color: AppColors.accentBlue),
                        ),
                        onPressed: () {
                          GoRouter.of(context).push(
                            AppRouter.orderDetailsScreen,
                            extra: order,
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
