import 'package:ardualmuearid/config/widgets/custom_elevated_button.dart';
import 'package:ardualmuearid/core/utils/app_images.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/features/user_features/cart/presentation/widgets/custom_cart_sliver_appbar.dart';
import 'package:ardualmuearid/routing/app_router.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class EmptyCartScreen extends StatelessWidget {
  const EmptyCartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        const CustomCartSliverAppBar(),
        SliverToBoxAdapter(child: SizedBox(height: 150.h)),
        SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 30.w),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  padding: EdgeInsets.all(4.r),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12.r),
                    border: Border.all(
                      color: const Color(0xFFDEDEDE),
                      width: 1.w,
                    ),
                  ),
                  child: Image.asset(
                    Assets.imagesEmptyCartX,
                    fit: BoxFit.contain,
                    width: 60.w,
                    height: 60.h,
                  ),
                ),

                SizedBox(height: 20.h),
                Text(
                  "لا توجد طلبات",
                  style: AppStyle.styleRegular16(context).copyWith(
                    color: const Color(0xFF3F3D56),
                    fontWeight: FontWeight.w500,
                  ),
                ),

                SizedBox(height: 8.h),
                Text(
                  "استكشف منتجاتنا واطلب الان",
                  style: AppStyle.styleRegular16(context).copyWith(
                    color: const Color(0xFF6C6C89),
                    fontWeight: FontWeight.w500,
                  ),
                ),

                SizedBox(height: 30.h),

                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 30.w),
                  child: CustomElevatedButton(
                    child: Text(
                      "تسوق الان",
                      style: AppStyle.styleRegular16(
                        context,
                      ).copyWith(color: Colors.white),
                    ),
                    onPressed: () {
                      GoRouter.of(
                        context,
                      ).goNamed(AppRouter.selectingFromBottomNavBar);
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
