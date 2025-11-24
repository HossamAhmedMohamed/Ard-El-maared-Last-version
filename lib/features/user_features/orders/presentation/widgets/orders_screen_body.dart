import 'package:ardualmuearid/config/widgets/custom_sliver_app_bar.dart';
import 'package:ardualmuearid/core/utils/app_images.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/features/user_features/orders/data/models/order_filter_model.dart';
import 'package:ardualmuearid/features/user_features/orders/presentation/logic/cubit/orders_cubit/orders_cubit.dart';
import 'package:ardualmuearid/features/user_features/orders/presentation/widgets/custom_order.dart';
import 'package:ardualmuearid/features/user_features/orders/presentation/widgets/custom_order_skeletonizer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:skeletonizer/skeletonizer.dart';

class OrderStatusScreenBody extends StatefulWidget {
  const OrderStatusScreenBody({super.key});

  @override
  State<OrderStatusScreenBody> createState() => _OrderStatusScreenBodyState();
}

class _OrderStatusScreenBodyState extends State<OrderStatusScreenBody> {
  List<OrderFilterModel> categories = [
    OrderFilterModel(onTap: () {}, title: "الكل"),
    OrderFilterModel(
      onTap: () {},
      title: "قيد التوصيل",
      image: Assets.imagesDelivery,
    ),
    OrderFilterModel(
      onTap: () {},
      title: "تم التوصيل",
      image: Assets.imagesOrderCompleted,
    ),
    OrderFilterModel(
      onTap: () {},
      title: "الملغية",
      image: Assets.imagesOrderCanceled,
    ),
  ];

  int currentIndex = 0;

  @override
  void initState() {
    context.read<OrdersCubit>().getAllOrders();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: const Color(0xFFFAFAFA),
      body: CustomScrollView(
        slivers: [
            SliverToBoxAdapter(child: SizedBox(height: 10.h)),
          CustomSliverAppBar(
            appBarHeight: 60.h,
            title: Text(
              "طلباتي",
              style: AppStyle.styleRegular16(context).copyWith(
                fontWeight: FontWeight.w600,
                color: const Color(0xFF3F3D56),
                fontFamily: "Almarai",
              ),
            ),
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
            leading: const SizedBox(),
          ),

          SliverToBoxAdapter(child: SizedBox(height: 20.h)),

          // SliverToBoxAdapter(
          //   child: Container(
          //     clipBehavior: Clip.antiAlias,
          //     margin: EdgeInsets.symmetric(horizontal: 8.w),
          //     padding: EdgeInsets.symmetric(vertical: 6.h),

          //     decoration: ShapeDecoration(
          //       shape: RoundedRectangleBorder(
          //         borderRadius: BorderRadius.circular(50.r),
          //       ),
          //       color: const Color(0xFFF4F4F4),
          //     ),

          //     child: screenWidth >= 480
          //         ? Row(
          //             mainAxisAlignment: MainAxisAlignment.spaceAround,
          //             children: List.generate(
          //               categories.length,
          //               (index) => Padding(
          //                 padding: EdgeInsets.only(
          //                   left: index == categories.length - 1 ? 6.w : 0.w,
          //                   right: 6.w,
          //                 ),
          //                 child: GestureDetector(
          //                   onTap: () {
          //                     setState(() {
          //                       currentIndex = index;
          //                     });
          //                   },

          //                   child: StatusNavBar(
          //                     isActive: currentIndex == index,
          //                     title: categories[index].title,
          //                     image: categories[index].image,
          //                     index: index,
          //                   ),
          //                 ),
          //               ),
          //             ),
          //           )
          //         : SingleChildScrollView(
          //             scrollDirection: Axis.horizontal,
          //             child: Row(
          //               mainAxisAlignment: MainAxisAlignment.spaceBetween,
          //               children: List.generate(
          //                 categories.length,
          //                 (index) => Padding(
          //                   padding: EdgeInsets.only(
          //                     left: index == categories.length - 1 ? 6.w : 0.w,
          //                     right: 6.w,
          //                   ),
          //                   child: GestureDetector(
          //                     onTap: () {
          //                       setState(() {
          //                         currentIndex = index;
          //                       });
          //                     },

          //                     child: StatusNavBar(
          //                       isActive: currentIndex == index,
          //                       title: categories[index].title,
          //                       image: categories[index].image,
          //                       index: index,
          //                     ),
          //                   ),
          //                 ),
          //               ),
          //             ),
          //           ),
          //   ),
          // ),

          // SliverToBoxAdapter(child: SizedBox(height: 20.h)),

          BlocBuilder<OrdersCubit, OrdersState>(
            builder: (context, state) {
              if (state is OrdersLoading) {
                return SliverList.builder(
                  itemCount: 10,
                  itemBuilder: (context, index) => Padding(
                    padding: EdgeInsets.only(bottom: 20.h),
                    child: Skeletonizer(
                      enabled: true,
                      child: CustomOrderSkeletonizer(index: index),
                    ),
                  ),
                );
              }

              if (state is OrdersLoaded) {
                final ordersList = state.ordersList;
                return SliverList.builder(
                  itemCount: ordersList.length,
                  itemBuilder: (context, index) => Padding(
                    padding: EdgeInsets.only(bottom: 20.h),
                    child: CustomOrder(order: ordersList[index] ,),
                  ),
                );
              }

              if (state is OrdersError) {
                return SliverToBoxAdapter(
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Icon(state.error.icon, color: Colors.red, size: 50),

                        SizedBox(height: 20.h),
                        Text(
                          state.error.message,
                          style: TextStyle(fontSize: 16.sp, color: Colors.red),
                          textAlign: TextAlign.center,
                        ),

                        SizedBox(height: 10.h),

                        ElevatedButton(
                          onPressed: () {
                            context.read<OrdersCubit>().getAllOrders();
                          },
                          child: Text(
                            'Retry',
                            style: TextStyle(fontSize: 16.sp),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }
              return const SliverToBoxAdapter(child: SizedBox.shrink());
            },
          ),

          SliverToBoxAdapter(
            child: SizedBox(height: screenWidth >= 800 ? 150.h : 135.h),
          ),
        ],
      ),
    );
  }
}
