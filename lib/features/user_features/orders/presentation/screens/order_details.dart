import 'package:ardualmuearid/config/widgets/custom_sliver_app_bar.dart';
import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_images.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/features/user_features/orders/data/models/orders_response_model/order_response_model.dart';
import 'package:ardualmuearid/features/user_features/orders/presentation/widgets/custom_order_details.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'dart:ui' as ui;

class OrderDetailsScreen extends StatefulWidget {
  const OrderDetailsScreen({super.key, required this.order});

  final OrdersResponseModel order;

  @override
  State<OrderDetailsScreen> createState() => _OrderDetailsScreenState();
}

class _OrderDetailsScreenState extends State<OrderDetailsScreen> {
  bool isShowMore = false;

  Color _colorFromHex(String? hexColor) {
    if (hexColor == null || hexColor.isEmpty) {
      return Colors.grey;
    }
    final hexCode = hexColor.replaceAll('#', '');
    return Color(int.parse('FF$hexCode', radix: 16));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAFAFA),
      resizeToAvoidBottomInset: false,

      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(child: SizedBox(height: 10.h)),
          CustomSliverAppBar(
            appBarHeight: 60.h,

            title: Text(
              "تفاصيل الطلب",
              style: AppStyle.styleRegular16(
                context,
              ).copyWith(
                  fontFamily: "Almarai",
                color: AppColors.black, fontWeight: FontWeight.w600),
            ),

            leading: const SizedBox(),

            actions: [
              GestureDetector(
                onTap: () {
                  GoRouter.of(context).pop(context);
                },
                child: Icon(
                  Icons.arrow_forward,
                  color: const Color(0xFF292D32),
                  size: 24.sp,
                ),
              ),
            ],
          ),

          SliverToBoxAdapter(child: SizedBox(height: 15.h)),

          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 10.h),
                  Row(
                    children: [
                      Text(
                        "رقم الطلب : ",
                        style: AppStyle.styleRegular14(context).copyWith(
                          fontWeight: FontWeight.w500,
                          color: const Color(0xFF484C52),
                        ),
                      ),
                      SizedBox(width: 10.w),

                      Expanded(
                        child: Row(
                          children: [
                            Expanded(
                              child: Text(
                                widget.order.orderNumber ?? "",
                                maxLines: 3,
                                overflow: TextOverflow.ellipsis,
                                style: AppStyle.styleRegular14(context)
                                    .copyWith(
                                      fontWeight: FontWeight.w500,
                                      color: const Color(0xFF484C52),
                                    ),
                              ),
                            ),
                            // IconButton(
                            //   icon: const Icon(
                            //     Icons.copy,
                            //     size: 18,
                            //     color: Colors.grey,
                            //   ),
                            //   onPressed: () {
                            //     Clipboard.setData(
                            //       ClipboardData(text: numberOfOrder),
                            //     );
                            //   },
                            // ),
                          ],
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: 10.h),

                  Row(
                    children: [
                      Text(
                        "تاريخ الطلب :",
                        style: AppStyle.styleRegular14(context).copyWith(
                          fontWeight: FontWeight.w500,
                          color: const Color(0xFF484C52),
                        ),
                      ),
                      SizedBox(width: 10.w),

                      Text(
                        DateFormat('d MMMM h:mm a', 'ar')
                            .format(widget.order.createdAt ?? DateTime.now())
                            .replaceAll('ص', 'صباحاً')
                            .replaceAll('م', 'مساءً'),

                        style: AppStyle.styleRegular14(context).copyWith(
                          fontWeight: FontWeight.w500,
                          color: const Color(0xFF484C52),
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: 10.h),

                  Row(
                    children: [
                      Expanded(
                        child: Divider(
                          color: const Color(0xFFD9D9D9),
                          thickness: 1.w,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 10.h),

                  Text(
                    "حالة الطلب ",
                    style: AppStyle.styleBold16(
                      context,
                    ).copyWith(color: const Color(0xFF3F3D56)),
                  ),

                  SizedBox(height: 10.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 8.w,
                          vertical: 5.h,
                        ),
                        decoration: BoxDecoration(
                          color: widget.order.status == "CANCELLED"
                              ? const Color(0xFFF8E9E9)
                              : const Color(0xFFCAFFAD),
                          borderRadius: BorderRadius.circular(6.r),
                        ),
                        child: Row(
                          children: [
                            SvgPicture.asset(Assets.imagesDelivery),
                            SizedBox(width: 6.w),
                            Text(
                              widget.order.status == "CANCELLED"
                                  ? "تم الالغاء"
                                  : widget.order.status == "PENDING"
                                  ? "قيد التوصيل"
                                  : widget.order.status == "DELIVERED"
                                  ? "تم التوصيل"
                                  : widget.order.status ?? "",
                              style: AppStyle.styleRegular12(context).copyWith(
                                color: widget.order.status == "CANCELLED"
                                    ? const Color(0xFFB92123)
                                    : const Color(0xFF1E8100),
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),

                      // Row(
                      //   children: [
                      //     SvgPicture.asset(
                      //       Assets.imagesGreenCalender,
                      //       width: 16.w,
                      //       height: 16.h,
                      //       fit: BoxFit.contain,
                      //     ),
                      //     SizedBox(width: 6.w),
                      //     Text(
                      //       "تحصل عليه الثلاثاء 30 سبتمر",
                      //       style: AppStyle.styleRegular13(context).copyWith(
                      //         color: const Color(0xFF008000),
                      //         fontWeight: FontWeight.w400,
                      //       ),
                      //     ),
                      //   ],
                      // ),
                    ],
                  ),
                  SizedBox(height: 20.h),

                  Row(
                    children: [
                      Expanded(
                        child: Divider(
                          color: const Color(0xFFD9D9D9),
                          thickness: 1.w,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 15.h),

                  // Divider(thickness: 2.w, color: AppColors.paleGray),

                  // SizedBox(height: 8.h),
                  Row(
                    children: [
                      Text(
                        "الطلبات",
                        style: AppStyle.styleBold16(
                          context,
                        ).copyWith(color: const Color(0xFF3F3D56)),
                      ),

                      SizedBox(width: 8.w),

                      Text(
                        "(${widget.order.items.length.toString()})",
                        style: AppStyle.styleRegular16(context).copyWith(
                          fontWeight: FontWeight.w700,
                          color: const Color(0xFF484C52),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),

          SliverToBoxAdapter(child: SizedBox(height: 25.h)),

          SliverList.builder(
            itemCount: widget.order.items.length <= 2
                ? 2
                : isShowMore
                ? widget.order.items.length
                : 2,
            itemBuilder: (context, index) {
              return Padding(
                padding: EdgeInsets.only(bottom: 15.h),
                child: GestureDetector(
                  onTap: () {},
                  child: CustomOrderDetails(
                    currency: "EGP",
                    image: Assets.imagesPerfuiemOrange,
                    title: widget.order.items[index].product?.nameAr ?? "",
                    discountedPrice:
                        widget.order.items[index].product?.discountedPrice ??
                        "",
                    originalrice:
                        widget.order.items[index].product?.price ?? "",
                    quantity: widget.order.items[index].quantity.toString(),
                    color: _colorFromHex(
                      widget.order.items[index].variation?.colorCode ?? "",
                    ),
                    hexColor:
                        widget.order.items[index].variation?.colorCode ?? "",
                    size: widget.order.items[index].variation?.type == "size"
                        ? widget.order.items[index].variation?.value ?? ""
                        : "",
                  ),
                ),
              );
            },
          ),

          SliverToBoxAdapter(child: SizedBox(height: 15.h)),

          if (widget.order.items.length > 2) ...[
            SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w),

                child: GestureDetector(
                  onTap: () {
                    setState(() {
                      isShowMore = !isShowMore;
                    });
                  },
                  child: Container(
                    width: double.infinity,
                    padding: EdgeInsets.symmetric(vertical: 10.h),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(15.r),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withAlpha(15),
                          spreadRadius: 2,
                          blurRadius: 4,
                          offset: Offset(0, 2.h),
                        ),
                      ],
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          isShowMore ? "عرض اقل" : "عرض الكل",
                          style: AppStyle.styleRegular15(
                            context,
                          ).copyWith(color: const Color(0xFF484C52)),
                        ),
                        SizedBox(width: 8.w),
                        Icon(
                          isShowMore
                              ? Icons.keyboard_arrow_up
                              : Icons.keyboard_arrow_down,
                          color: const Color(0xFF484C52),
                          size: 24.sp,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),

            SliverToBoxAdapter(child: SizedBox(height: 20.h)),
          ],

          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "تفاصيل الدفع",
                    style: AppStyle.styleRegular14(context).copyWith(
                      fontWeight: FontWeight.w700,
                      color: const Color(0xFF484C52),
                    ),
                  ),

                  SizedBox(height: 14.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "اجمالي المبلغ :",
                        style: AppStyle.styleRegular14(
                          context,
                        ).copyWith(color: AppColors.black),
                      ),

                      SizedBox(width: 10.w),

                      Text(
                        "${(double.parse(widget.order.subtotal ?? "0")).toStringAsFixed(2)} EGP",
                        style: AppStyle.styleRegular16(
                          context,
                        ).copyWith(color: const Color(0xFF484C52)),
                      ),
                    ],
                  ),

                  SizedBox(height: 14.h),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "تكلفة الضريبة :",
                        style: AppStyle.styleRegular14(
                          context,
                        ).copyWith(color: AppColors.black),
                      ),

                      SizedBox(width: 10.w),

                      Text(
                        "${widget.order.taxAmount} EGP",
                        style: AppStyle.styleRegular16(
                          context,
                        ).copyWith(color: const Color(0xFF484C52)),
                      ),
                    ],
                  ),

                  SizedBox(height: 14.h),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "تكلفة التوصيل :",
                        style: AppStyle.styleRegular14(
                          context,
                        ).copyWith(color: AppColors.black),
                      ),

                      SizedBox(width: 10.w),

                      Text(
                        "${widget.order.shippingCost} EGP",
                        style: AppStyle.styleRegular16(
                          context,
                        ).copyWith(color: const Color(0xFF484C52)),
                      ),
                    ],
                  ),

                  SizedBox(height: 14.h),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "نسبة الخصم :",
                        style: AppStyle.styleRegular14(
                          context,
                        ).copyWith(color: AppColors.black),
                      ),

                      SizedBox(width: 10.w),

                      Text(
                        "${widget.order.discountAmount} EGP",
                        style: AppStyle.styleRegular16(
                          context,
                        ).copyWith(color: const Color(0xFFEB001B)),
                      ),
                    ],
                  ),

                  SizedBox(height: 14.h),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "المبلغ المدفوع :",
                        style: AppStyle.styleRegular14(
                          context,
                        ).copyWith(color: AppColors.black),
                      ),

                      SizedBox(width: 10.w),

                      Text(
                        "${(double.parse(widget.order.totalAmount ?? "0")).toStringAsFixed(2)} EGP",
                        style: AppStyle.styleRegular16(
                          context,
                        ).copyWith(color: const Color(0xFF484C52)),
                      ),
                    ],
                  ),
                  SizedBox(height: 14.h),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "طريقة الدفع",
                        style: AppStyle.styleRegular14(
                          context,
                        ).copyWith(color: AppColors.black),
                      ),

                      widget.order.paymentMethod == "CASH_ON_DELIVERY"
                          ? Text(
                              "نقدا عند الاستلام",

                              style: AppStyle.styleRegular14(
                                context,
                              ).copyWith(color: const Color(0xFF484C52)),
                            )
                          : Row(
                              children: [
                                Text(
                                  "**** **** **** 1234",
                                  textDirection: ui.TextDirection.ltr,
                                  style: AppStyle.styleRegular14(
                                    context,
                                  ).copyWith(color: const Color(0xFF484C52)),
                                ),

                                SizedBox(width: 10.w),
                                SvgPicture.asset(
                                  Assets.imagesMastercard,
                                  width: 25.w,
                                  height: 25.h,
                                  fit: BoxFit.contain,
                                ),
                              ],
                            ),
                    ],
                  ),
                  SizedBox(height: 10.h),

                  Divider(thickness: 1.w, color: const Color(0xFFD9D9D9)),

                  SizedBox(height: 10.h),

                  Text(
                    "عنوان التوصيل",
                    style: AppStyle.styleRegular14(context).copyWith(
                      fontWeight: FontWeight.w700,
                      color: const Color(0xFF484C52),
                    ),
                  ),

                  SizedBox(height: 15.h),

                  Text(
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    "${widget.order.shippingAddress?.country}, ${widget.order.shippingAddress?.city}, ${widget.order.shippingAddress?.addressLine1} ${widget.order.shippingAddress?.addressLine2}",
                    style: AppStyle.styleRegular12(
                      context,
                    ).copyWith(color: const Color(0xFF6C6C6C)),
                  ),

                  SizedBox(height: 18.h),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
