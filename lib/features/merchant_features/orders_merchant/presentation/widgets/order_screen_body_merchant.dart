import 'package:ardualmuearid/config/widgets/custom_sliver_app_bar.dart';
import 'package:ardualmuearid/core/utils/app_images.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/features/merchant_features/orders_merchant/presentation/widgets/custom_merchant_order.dart';
import 'package:ardualmuearid/features/user_features/orders/data/models/order_filter_model.dart';
import 'package:ardualmuearid/features/user_features/orders/presentation/widgets/status_nav_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class OrderScreenBodyMerchant extends StatefulWidget {
  const OrderScreenBodyMerchant({super.key});

  @override
  State<OrderScreenBodyMerchant> createState() =>
      _OrderScreenBodyMerchantState();
}

class _OrderScreenBodyMerchantState extends State<OrderScreenBodyMerchant> {
  List<OrderFilterModel> categories = [
    OrderFilterModel(onTap: () {}, title: "طلبات جديدة"),
    OrderFilterModel(
      onTap: () {},
      title: "قيد التوصيل",
      image: Assets.imagesDelivery,
    ),
    OrderFilterModel(
      onTap: () {},
      title: " طلبات مقبولة",
      image: Assets.imagesOrderCompleted,
    ),
    OrderFilterModel(
      onTap: () {},
      title: " طلبات مرفوضة",
      image: Assets.imagesOrderCanceled,
    ),
  ];

  int currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    return CustomScrollView(
      slivers: [
        CustomSliverAppBar(
          appBarHeight: 60.h,
          title: Text(
            "الطلبات",
            style: AppStyle.styleRegular16(context).copyWith(
              fontWeight: FontWeight.w500,
              color: const Color(0xFF3F3D56),
            ),
          ),

          leading: const SizedBox(),
          actions: const [],
        ),

        SliverToBoxAdapter(child: SizedBox(height: 20.h)),

        SliverToBoxAdapter(
          child: Container(
            clipBehavior: Clip.antiAlias,
            margin: EdgeInsets.symmetric(horizontal: 8.w),
            padding: EdgeInsets.symmetric(vertical: 6.h),

            decoration: ShapeDecoration(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(50.r),
              ),
              color: const Color(0xFFF4F4F4),
            ),

            child: screenWidth >= 480
                ? Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: List.generate(
                      categories.length,
                      (index) => Padding(
                        padding: EdgeInsets.only(
                          left: index == categories.length - 1 ? 6.w : 0.w,
                          right: 6.w,
                        ),
                        child: GestureDetector(
                          onTap: () {
                            setState(() {
                              currentIndex = index;
                            });
                          },

                          child: StatusNavBar(
                            isActive: currentIndex == index,
                            title: categories[index].title,
                            image: categories[index].image,
                            index: index,
                          ),
                        ),
                      ),
                    ),
                  )
                : SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: List.generate(
                        categories.length,
                        (index) => Padding(
                          padding: EdgeInsets.only(
                            left: index == categories.length - 1 ? 6.w : 0.w,
                            right: 6.w,
                          ),
                          child: GestureDetector(
                            onTap: () {
                              setState(() {
                                currentIndex = index;
                              });
                            },

                            child: StatusNavBar(
                              isActive: currentIndex == index,
                              title: categories[index].title,
                              image: categories[index].image,
                              index: index,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
          ),
        ),

        SliverToBoxAdapter(child: SizedBox(height: 20.h)),

        SliverList.builder(
          itemCount: 10,
          itemBuilder: (context, index) => Padding(
            padding: EdgeInsets.only(bottom: 20.h),
            child: CustomMerchantOrderfromUsers(index: index),
          ),
        ),

        SliverToBoxAdapter(
          child: SizedBox(height: screenWidth >= 800 ? 150.h : 135.h),
        ),
      ],
    );
  }
}
