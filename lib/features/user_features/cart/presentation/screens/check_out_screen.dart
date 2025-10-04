import 'package:ardualmuearid/config/widgets/custom_sliver_app_bar.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/features/user_features/cart/presentation/widgets/address_details.dart';
import 'package:ardualmuearid/features/user_features/cart/presentation/widgets/check_out_products.dart';
import 'package:ardualmuearid/features/user_features/cart/presentation/widgets/confirm_payment.dart';
import 'package:ardualmuearid/features/user_features/cart/presentation/widgets/coupon_code_widget.dart';
import 'package:ardualmuearid/features/user_features/cart/presentation/widgets/payments_methods.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class CheckOutScreen extends StatelessWidget {
  const CheckOutScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: const Color(0xFFFAFAFA),
      resizeToAvoidBottomInset: false,

      body: CustomScrollView(
        slivers: [
          CustomSliverAppBar(
            appBarHeight: 60.h,
            title: Text(
              "اتمام الدفع",
              style: AppStyle.styleRegular14(context).copyWith(
                fontWeight: FontWeight.w500,
                color: const Color(0xFF3F3D56),
              ),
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

          SliverToBoxAdapter(child: SizedBox(height: 25.h)),

          const CheckoutProducts(),

          SliverToBoxAdapter(child: SizedBox(height: 15.h)),

          AddressDetails(screenWidth: screenWidth),

          SliverToBoxAdapter(child: SizedBox(height: 22.h)),

          const CouponCodeWidget(),

          SliverToBoxAdapter(child: SizedBox(height: 25.h)),

          PaymentsMethodsWidget(screenWidth: screenWidth),

          SliverToBoxAdapter(child: SizedBox(height: 45.h)),

          const ConfirmPayment(),

          SliverToBoxAdapter(child: SizedBox(height: 20.h)),
        ],
      ),
    );
  }
}

