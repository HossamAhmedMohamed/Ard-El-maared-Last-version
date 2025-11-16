import 'package:ardualmuearid/config/widgets/custom_cached_network_image.dart';
import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/features/user_features/cart/data/models/cart_models/cart_response_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class CheckoutProducts extends StatelessWidget {
  const CheckoutProducts({super.key, required this.cartItems});
  final List<CartResponseModel> cartItems;
  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 15.w),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "المنتجات",
                  style: AppStyle.styleSemiBold16(
                    context,
                  ).copyWith(color: Colors.black),
                ),

                GestureDetector(
                  onTap: () {
                    GoRouter.of(context).pop();
                  },
                  child: Text(
                    "تعديل الطلب",
                    style: AppStyle.styleRegular12(
                      context,
                    ).copyWith(color: AppColors.accentBlue),
                  ),
                ),
              ],
            ),

            SizedBox(height: 25.h),

            Container(
              padding: EdgeInsets.symmetric(vertical: 15.h, horizontal: 15.w),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14.r),
              ),
              child: Row(
                children: [
                  Row(
                    children: List.generate(
                      cartItems.length <= 3 ? cartItems.length : 3,
                      (index) {
                        return CustomCachedNetworkImage(
                          width: 57.w,
                          height: 57.h,
                          fit: BoxFit.cover,
                          imageUrl: cartItems[index].product?.mainImage ?? "",
                        );
                      },
                    ),
                  ),
                  SizedBox(width: 10.w),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          cartItems.length <= 3
                              ? ""
                              : "+${cartItems.length - 3} اخرون",
                          style: AppStyle.styleRegular14(
                            context,
                          ).copyWith(color: const Color(0xFF484C52)),
                        ),
                        SizedBox(height: 5.h),
                        Text(
                          "اجمالي القطع : ${cartItems.length} قطع",
                          style: AppStyle.styleRegular14(context).copyWith(
                            color: const Color(0xFF484C52),
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
