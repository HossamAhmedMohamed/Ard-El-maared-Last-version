import 'package:ardualmuearid/config/widgets/custom_sliver_app_bar.dart';
import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_images.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/features/delivery_company_features/home_delivery/presentation/widgets/custom_order_delivery.dart';
import 'package:ardualmuearid/features/delivery_company_features/home_delivery/presentation/widgets/custom_order_tracking.dart';
import 'package:ardualmuearid/features/delivery_company_features/home_delivery/presentation/widgets/fast_delivery_summary.dart';
import 'package:ardualmuearid/features/delivery_company_features/home_delivery/presentation/widgets/home_delivery_appbar.dart';
import 'package:ardualmuearid/routing/app_router.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';

class HomeDeliveryScreen extends StatelessWidget {
  const HomeDeliveryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: const Color(0xFFFAFAFA),
      resizeToAvoidBottomInset: false,
      body: CustomScrollView(
        slivers: [
          const HomeDeliveryAppBar(),

          SliverToBoxAdapter(child: SizedBox(height: 20.h)),


          FastDeliverySummary(
            screenWidth: screenWidth,
          ),

          SliverToBoxAdapter(
            child: SizedBox(height: 30.h),
          ),

          SliverToBoxAdapter(
            child: Padding(
              padding:  EdgeInsets.symmetric(horizontal: 15.w),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("طلبات المنصات (3)", style: AppStyle.styleSemiBold20(context).copyWith(
                        color: const Color(0xFF2F2E41),
                        fontWeight: FontWeight.w600,
                      ),),
              
              
              
                      GestureDetector(
                        onTap: () {
                          GoRouter.of(context).push(AppRouter.allOrdersDeliveryScreen);
                        },
                        child: Text("عرض الكل", style: AppStyle.styleRegular13(context).copyWith(
                          fontWeight: FontWeight.w500,
                          color: const Color(0xFF989898),
                        ),),
                      ),
                    ],
                  ),

                  SizedBox(height: 20.h,),

                  const CustomOrderDelivery()
                ],
              ),
            ),
          ),


          SliverToBoxAdapter(
            child: SizedBox(height: 30.h),),



            SliverToBoxAdapter(
            child: Padding(
              padding:  EdgeInsets.symmetric(horizontal: 15.w),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(" تتبع الشحنات", style: AppStyle.styleSemiBold20(context).copyWith(
                        color: const Color(0xFF2F2E41),
                        fontWeight: FontWeight.w600,
                      ),),
              
              
              
                      GestureDetector(
                        onTap: () {
                           GoRouter.of(context).push(AppRouter.allOrderTrackingDeliveryScreen);
                        },
                        child: Text("عرض الكل", style: AppStyle.styleRegular13(context).copyWith(
                          fontWeight: FontWeight.w500,
                          color: const Color(0xFF989898),
                        ),),
                      ),
                    ],
                  ),

                  SizedBox(height: 20.h,),

                  const CustomOrderTracking()
                ],
              ),
            ),
          ),





          SliverToBoxAdapter(
            child: SizedBox(height: 40.h),
          )
        ],
      ),
    );
  }
}

