import 'dart:convert';

import 'package:ardualmuearid/core/cache/secure_cache_storage.dart';
import 'package:ardualmuearid/core/services/service_locator.dart';
import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/features/user_features/cart/data/models/cart_models/cart_response_model.dart';
import 'package:ardualmuearid/features/user_features/cart/data/models/shipping_address_model/shipping_address_model.dart';
import 'package:ardualmuearid/features/user_features/cart/presentation/logic/cubit/create_order_cubit/create_order_cubit.dart';
import 'package:ardualmuearid/features/user_features/cart/presentation/widgets/coupon_code_widget.dart';
import 'package:ardualmuearid/routing/app_router.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:go_router/go_router.dart';

class ConfirmPaymentANdAddressDetailsAndCoupounCode extends StatefulWidget {
  const ConfirmPaymentANdAddressDetailsAndCoupounCode({
    super.key,
    required this.items,
    required this.screenWidth,
  });
  final List<CartResponseModel> items;
  final double screenWidth;

  @override
  State<ConfirmPaymentANdAddressDetailsAndCoupounCode> createState() =>
      _ConfirmPaymentANdAddressDetailsAndCoupounCodeState();
}

class _ConfirmPaymentANdAddressDetailsAndCoupounCodeState
    extends State<ConfirmPaymentANdAddressDetailsAndCoupounCode> {
  ShippingAddress? shippingAddress;
  String updatedAddress = '';
  Future<void> getAddress() async {
    final address = await sl<SecureCacheHelper>().getData(
      key: 'shipping_address_data',
    );

    if (address != null && address.isNotEmpty) {
      final savedAddress = ShippingAddress.fromJson(jsonDecode(address));
      setState(() {
        shippingAddress = savedAddress;
        updatedAddress = savedAddress.address1;
      });
    }
  }

  @override
  void initState() {
    getAddress();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 15.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "تفاصيل العنوان",
                  style: AppStyle.styleSemiBold16(
                    context,
                  ).copyWith(color: Colors.black),
                ),

                GestureDetector(
                  onTap: () async {
                    final result = await GoRouter.of(
                      context,
                    ).push(AppRouter.shippingAddressScreen);

                    if (result == true) {
                      await getAddress();
                    }
                  },
                  child: Text(
                    "تعديل العنوان",
                    style: AppStyle.styleRegular12(
                      context,
                    ).copyWith(color: AppColors.accentBlue),
                  ),
                ),
              ],
            ),

            SizedBox(height: 20.h),

            SizedBox(
              width: widget.screenWidth * 0.8,
              child: Text(
                updatedAddress,
                style: AppStyle.styleRegular15(context).copyWith(
                  fontWeight: FontWeight.w500,
                  color: const Color(0xFF6C6C6C),
                ),
              ),
            ),

            SizedBox(height: 22.h),

            const CouponCodeWidget(),

            SizedBox(height: 45.h),
            Container(
              width: double.infinity,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF3546D7), Color(0xFF345A93)],
                ),
                borderRadius: BorderRadius.circular(12.r),
              ),
              child: BlocConsumer<CreateOrderCubit, CreateOrderState>(
                listener: (context, state) {
                  if (state is CreateOrderError) {
                    Fluttertoast.showToast(
                      gravity: ToastGravity.TOP,
                      textColor: Colors.white,
                      toastLength: Toast.LENGTH_LONG,
                      backgroundColor: Colors.red,
                      fontSize: 16.sp,
                      msg: state.error.message,
                    );
                  }

                  if (state is CreateOrderSuccess) {
                    Fluttertoast.showToast(
                      gravity: ToastGravity.TOP,
                      textColor: Colors.white,
                      backgroundColor: Colors.blue,
                      fontSize: 16.sp,
                      msg: "تم تقديم الطلب بنجاح",
                    );

                    context.push(AppRouter.successfullyCheckoutScreen);
                  }
                },
                builder: (context, state) {
                  return ElevatedButton(
                    onPressed: () {
                      if (shippingAddress == null) {
                        if (shippingAddress == null) {
                          Fluttertoast.showToast(
                            gravity: ToastGravity.TOP,
                            textColor: Colors.white,
                            backgroundColor: Colors.red,
                            msg: "يرجى تحديد العنوان",
                          );
                        }
                        return;
                      } else {
                        context.read<CreateOrderCubit>().createOrder(
                          fullName: shippingAddress!.fullName,
                          phoneNumber: shippingAddress!.phoneNumber,
                          email: shippingAddress!.email,
                          addressLine1: shippingAddress!.address1,
                          addressLine2: shippingAddress!.address2,
                          city: shippingAddress!.city,
                          state: shippingAddress!.state,
                          country: shippingAddress!.country,
                          postalCode: shippingAddress!.postcode,
                          items: widget.items,
                        );
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.transparent,
                      shadowColor: Colors.transparent,
                      padding: EdgeInsets.symmetric(
                        vertical: 12.h,
                        horizontal: 0,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12.r),
                      ),
                      elevation: 0,
                    ),
                    child: state is CreateOrderLoading
                        ? SizedBox(
                            width: 20.w,
                            height: 20.h,
                            child: const CircularProgressIndicator(
                              color: Colors.white,
                            ),
                          )
                        : Text(
                            "تأكيد الدفع",
                            style: AppStyle.styleRegular16(
                              context,
                            ).copyWith(color: Colors.white),
                          ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
