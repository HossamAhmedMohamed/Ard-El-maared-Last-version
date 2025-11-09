import 'package:ardualmuearid/config/widgets/custom_sliver_app_bar.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/features/user_features/cart/presentation/widgets/custom_cart_product_skeletonizer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:skeletonizer/skeletonizer.dart';

class CartSkeletonizer extends StatelessWidget {
  const CartSkeletonizer({super.key, required this.screenWidth});
  final double screenWidth;
  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        CustomSliverAppBar(
          appBarHeight: 60.h,
          title: Text(
            "العربة",
            style: AppStyle.styleBold20(
              context,
            ).copyWith(fontWeight: FontWeight.w400, color: Colors.black),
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

        SliverToBoxAdapter(child: SizedBox(height: 20.h)),

        SliverList.builder(
          itemCount: 6,
          itemBuilder: (context, index) {
            return Padding(
              padding: EdgeInsets.only(bottom: 15.h),
              child: Skeletonizer(
                enabled: true,
                child: CustomCartProductSkeletonizer(screenWidth: screenWidth),
              ),
            );
          },
        ),

        SliverToBoxAdapter(child: SizedBox(height: 20.h)),
      ],
    );
  }
}
