import 'package:ardualmuearid/config/widgets/custom_sliver_app_bar.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/features/delivery_company_features/home_delivery/presentation/widgets/custom_order_delivery.dart';
import 'package:ardualmuearid/features/delivery_company_features/home_delivery/presentation/widgets/custom_order_tracking.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class AllOrderTrackingScreen extends StatelessWidget {
  const AllOrderTrackingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAFAFA),
      body: CustomScrollView(
        slivers: [
          CustomSliverAppBar(
            appBarHeight: 60.h,
            title: Text(
              "تتبع الشحنات",
              style: AppStyle.styleRegular16(context).copyWith(
                fontWeight: FontWeight.w500,
                color: const Color(0xFF3F3D56),
              ),
            ),

            // leading: Icon(Icons.more_vert, size: 24.sp),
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

          SliverPadding(
            padding: EdgeInsets.symmetric(horizontal: 15.w),
            sliver: SliverList.builder(
              itemBuilder: (context, index) => Padding(
                padding: EdgeInsets.only(bottom: 18.h),
                child: const CustomOrderTracking(),
              ),
              itemCount: 6,
            ),
          ),

          SliverToBoxAdapter(child: SizedBox(height: 30.h)),
        ],
      ),
    );
  }
}