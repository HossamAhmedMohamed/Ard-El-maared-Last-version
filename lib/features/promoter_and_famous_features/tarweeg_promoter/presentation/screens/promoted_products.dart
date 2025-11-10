import 'package:ardualmuearid/config/widgets/custom_sliver_app_bar.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/features/merchant_features/home_merchant/presentation/widgets/custom_merchant_most_sale_product.dart';
import 'package:ardualmuearid/features/promoter_and_famous_features/tarweeg_promoter/presentation/logic/get_promoted_products_cubit/get_promoted_products_cubit.dart';
import 'package:ardualmuearid/features/promoter_and_famous_features/tarweeg_promoter/presentation/widgets/custom_product_most_sale_promoter.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:skeletonizer/skeletonizer.dart';

class PromotedProducts extends StatefulWidget {
  const PromotedProducts({super.key});

  @override
  State<PromotedProducts> createState() => _PromotedProductsState();
}

class _PromotedProductsState extends State<PromotedProducts> {

  @override
  void initState() {
    context.read<GetPromotedProductsCubit>().getPromotedProducts();
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: const Color(0xFFFAFAFA),
      body: CustomScrollView(
        slivers: [
          CustomSliverAppBar(
            appBarHeight: 60.h,
            title: Text(
              "المنتجات التي روجت لها",
              style: AppStyle.styleRegular16(context).copyWith(
                fontWeight: FontWeight.w700,
                color: const Color(0xFF3F3D56),
                fontFamily: "Almarai",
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

          SliverToBoxAdapter(child: SizedBox(height: 20.h)),

          BlocBuilder<GetPromotedProductsCubit, GetPromotedProductsState>(
            builder: (context, state) {
              if (state is GetPromotedProductsLoading) {
                return SliverList.builder(
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: EdgeInsets.only(bottom: 15.w),
                      child: Skeletonizer(
                        enabled: true,
                        child: CustomMerchantMostSaleProduct(
                          screenWidth: screenWidth,
                        ),
                      ),
                    );
                  },
                );
              }

              if (state is GetPromotedProductsError) {
                return SliverToBoxAdapter(
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Icon(
                          state.apiErrorModel.icon,
                          color: Colors.red,
                          size: 50,
                        ),
                  
                        SizedBox(height: 20.h),
                        Text(
                          state.apiErrorModel.message,
                          style: TextStyle(fontSize: 16.sp, color: Colors.red),
                          textAlign: TextAlign.center,
                        ),
                  
                        SizedBox(height: 10.h),
                  
                        ElevatedButton(
                          onPressed: () {
                            context
                                .read<GetPromotedProductsCubit>()
                                .getPromotedProducts();
                          },
                          child: Text('Retry', style: TextStyle(fontSize: 16.sp)),
                        ),
                      ],
                    ),
                  ),
                );
              }

              if (state is GetPromotedProductsSuccess) {
                final productsList = state.productsList;
                return SliverList.builder(
                  itemCount: productsList.length,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: EdgeInsets.only(bottom: 15.w),
                      child: CustomProductPromoter(
                        screenWidth: screenWidth,
                        product: productsList[index],
                      ),
                    );
                  },
                );
              }
              return const SliverToBoxAdapter(child: SizedBox.shrink());
            },
          ),
        ],
      ),
    );
  }
}
