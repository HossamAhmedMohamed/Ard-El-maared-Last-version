import 'package:ardualmuearid/config/widgets/custom_box_decoration.dart';
import 'package:ardualmuearid/config/widgets/custom_elevated_button_without_gradient.dart';
import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_images.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/routing/app_router.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

class CustomMerchantOrderfromUsers extends StatelessWidget {
  const CustomMerchantOrderfromUsers({super.key, required this.index});
  final int index;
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
                padding: EdgeInsets.symmetric(
                  horizontal: index == 1 ? 10.w : 4.w,
                  vertical: 6.h,
                ),
                decoration: BoxDecoration(
                  color: index == 1
                      ? const Color(0xFFF8E9E9)
                      : const Color(0xFFCAFFAD),
                  borderRadius: BorderRadius.circular(6.r),
                ),
                child: Row(
                  children: [
                    index == 1
                        ? SvgPicture.asset(
                            Assets.imagesOrderCanceled,
                            width: 20.w,
                            height: 20.h,
                            fit: BoxFit.contain,
                            color: const Color(0xFFB92123),
                          )
                        : SvgPicture.asset(
                            Assets.imagesDelivery,
                            width: 16.w,
                            height: 16.h,
                            fit: BoxFit.contain,
                          ),
                    SizedBox(width: 5.w),
                    Text(
                      index == 1 ? "تم الالغاء" : "قيد التوصيل",
                      style: AppStyle.styleRegular12(context).copyWith(
                        color: index == 1
                            ? const Color(0xFFB92123)
                            : const Color(0xFF1E8100),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),

              index == 1 ? RichText(
                text: TextSpan(
                  children: [
                    TextSpan(
                      text: "تم الالغاء يوم ",
                      style: AppStyle.styleRegular12(context).copyWith(
                        fontFamily: "Cairo",
                        color: const Color(0xFF2D2D2D),
                      ),
                    ),

                    TextSpan(
                      text: "15 اكتوبر 11:26 صباحا",
                      style: AppStyle.styleRegular12(context).copyWith(
                        color: const Color(0xFF2D2D2D),
                        fontWeight: FontWeight.w700,
                        fontFamily: "Cairo",
                      ),
                    ),
                  ],
                ),
              ) : const SizedBox(),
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
                      "رقم الطلب : 1548964132",
                      style: AppStyle.styleRegular14(context).copyWith(
                        color: AppColors.black,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    SizedBox(height: 7.h),
                    Text(
                      "الكمية : 4",
                      style: AppStyle.styleRegular14(
                        context,
                      ).copyWith(color: const Color(0xFF484C52)),
                    ),

                    SizedBox(height: 7.h),
                    Text(
                      "تم الطلب في 15 اكتوبر 11:26 صباحا",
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
                    "120 ج.م",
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
                    index == 1
                        ? const Spacer()
                        : Expanded(
                            child: CustomElevatedButtonWithoutGradient(
                              elevation: 0,
                              backgroundColor: AppColors.accentBlue,
                              verticalPadding: 5.h,
                              horizontalPadding: 4.w,
                              child: Text(
                                "قبول الطلب",
                                style: AppStyle.styleRegular14(
                                  context,
                                ).copyWith(color: AppColors.white),
                              ),
                              onPressed: () {},
                            ),
                          ),
                    SizedBox(width: 15.w),
                    Expanded(
                      child: CustomElevatedButtonWithoutGradient(
                        elevation: 0,
                        backgroundColor: AppColors.white,

                        borderColor: index == 1
                            ? AppColors.accentBlue
                            : const Color(0xFFD80027),
                        verticalPadding: 5.h,
                        horizontalPadding: 4.w,
                        child: Text(
                          index == 1 ? "تفاصيل الطلب" : "رفض الطلب",
                          style: AppStyle.styleRegular14(context).copyWith(
                            color: index == 1
                                ? AppColors.accentBlue
                                : const Color(0xFFD80027),
                          ),
                        ),
                        onPressed: () {
                          if (index == 1) {
                            GoRouter.of(context).push(
                              AppRouter.orderDetailsMerchantScreen,
                              extra: {
                                "numberOfOrder": "1548964132",
                                "orderDate": DateTime.now(),
                                "totalPrice": "120",
                                "deliveryCost": "30",
                                "paymentMethod": "cash",
                                "shippingAddress": "القاهرة",
                                "currency": "ر.ق",
                              },
                            );
                          }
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
