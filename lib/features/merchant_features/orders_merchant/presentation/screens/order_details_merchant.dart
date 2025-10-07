import 'package:ardualmuearid/config/widgets/custom_sliver_app_bar.dart';
import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_images.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/features/merchant_features/orders_merchant/presentation/widgets/custom_merchant_order_details.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'dart:ui' as ui;

class OrderDetailsMerchantScreen extends StatefulWidget {
  const OrderDetailsMerchantScreen({
    super.key,
    required this.numberOfOrder,
    required this.orderDate,
    required this.totalPrice,
    required this.deliveryCost,
    required this.paymentMethod,
    required this.shippingAddress,
    required this.currency,
  });

  // final List<OrderItemModel> items;
  final String numberOfOrder;
  final DateTime orderDate;
  final String totalPrice;
  final String currency;
  final String deliveryCost;
  final String paymentMethod;
  final String shippingAddress;

  @override
  State<OrderDetailsMerchantScreen> createState() =>
      _OrderDetailsMerchantScreenState();
}

class _OrderDetailsMerchantScreenState
    extends State<OrderDetailsMerchantScreen> {
  bool isShowMore = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAFAFA),
      resizeToAvoidBottomInset: false,

      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(child: SizedBox(height: 15.h)),
          CustomSliverAppBar(
            appBarHeight: 60.h,

            title: Text(
              "تفاصيل الطلب",
              style: AppStyle.styleRegular14(
                context,
              ).copyWith(color: AppColors.black, fontWeight: FontWeight.w400),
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
                                widget.numberOfOrder,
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
                            .format(DateTime.now())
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
                          color: const Color(0xFFF0F0F0),
                          borderRadius: BorderRadius.circular(6.r),
                        ),
                        child: Row(
                          children: [
                            SvgPicture.asset(Assets.imagesOrderCompleted),
                            SizedBox(width: 6.w),
                            Text(
                              "تم التوصيل",
                              style: AppStyle.styleRegular13(context).copyWith(
                                color: const Color(0xFF303030),
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ],
                        ),
                      ),

                      Row(
                        children: [
                         

                          RichText(
                            text: TextSpan(
                              children: [
                                TextSpan(
                                  text: "وصل يوم  ",
                                  style: AppStyle.styleRegular13(context)
                                      .copyWith(
                                        fontFamily: "Cairo",
                                        color: const Color(0xFF2D2D2D),
                                      ),
                                ),

                                TextSpan(
                                  text: "15 اكتوبر 11:26 صباحا",
                                  style: AppStyle.styleRegular13(context)
                                      .copyWith(
                                        color: const Color(0xFF2D2D2D),
                                        fontWeight: FontWeight.w700,
                                        fontFamily: "Cairo",
                                      ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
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
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "الطلبات",
                        style: AppStyle.styleBold16(
                          context,
                        ).copyWith(color: const Color(0xFF3F3D56)),
                      ),

                      Text(
                        "4 عناصر",
                        style: AppStyle.styleRegular15(context).copyWith(
                          fontWeight: FontWeight.w400,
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
            itemCount: isShowMore ? 6 : 2,
            itemBuilder: (context, index) {
              return Padding(
                padding: EdgeInsets.only(bottom: 15.h),
                child: GestureDetector(
                  onTap: () {},
                  child: CustomMerchantOrderDetails(
                    currency: widget.currency,
                    image: Assets.imagesPerfuiemOrange,
                    title: "دزرت كوتشي رجالي رياضي تريكو",
                    total: "40",
                    quantity: "4",
                  ),
                ),
              );
            },
          ),

          SliverToBoxAdapter(child: SizedBox(height: 15.h)),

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
                        "${(double.parse(widget.totalPrice)).toStringAsFixed(2)} ${widget.currency}",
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
                        "${widget.deliveryCost} ${widget.currency}",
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
                        "-10 ر.ق",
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
                        "${(double.parse(widget.totalPrice) + double.parse(widget.deliveryCost)).toStringAsFixed(2)} ${widget.currency}",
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

                      Row(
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
                    "19 الشيخ احمد الصاوي متفرع من مكرم عبيد المنطقة السادسة مدينة نصر . القاهرة",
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
