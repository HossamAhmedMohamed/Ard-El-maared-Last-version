import 'package:ardualmuearid/core/utils/app_images.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/features/merchant_features/products_merchant/presentation/logic/get_merchant_products_cubit/get_merchant_products_cubit.dart';
import 'package:ardualmuearid/features/merchant_features/products_merchant/presentation/widgets/custom_merchant_product.dart';
import 'package:ardualmuearid/features/merchant_features/products_merchant/presentation/widgets/custom_product_merchant_skeletonizer.dart';
import 'package:ardualmuearid/routing/app_router.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:skeletonizer/skeletonizer.dart';

class MerchantProductsSliverListView extends StatelessWidget {
  const MerchantProductsSliverListView({super.key, required this.screenWidth});

  final double screenWidth;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<GetMerchantProductsCubit, GetMerchantProductsState>(
      builder: (context, state) {
        // ********* Loading State *********
        if (state is GetMerchantProductsLoading) {
          return SliverList.builder(
            itemCount: 6,
            itemBuilder: (_, index) => Padding(
              padding: EdgeInsets.only(bottom: 15.h),
              child: Skeletonizer(
                enabled: true,
                child: CustomProductMerchantSkeletonizer(
                  screenWidth: screenWidth,
                  index: index,
                ),
              ),
            ),
          );
        }

        // ********* Success State *********
        if (state is GetMerchantProductsSuccess) {
          final products = state.products;
          final cubit = context.watch<GetMerchantProductsCubit>();
          final bool isLoadingMore = cubit.isLoadingMore;
          final bool hasLoadMoreError = cubit.hasLoadMoreError;

          int extraItems = 0;
          if (isLoadingMore) {
            extraItems = 2;
          } else if (hasLoadMoreError) {
            extraItems = 1;
          }
          if (products.isEmpty) {
            return SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.symmetric(vertical: 50.h),
                child: Column(
                  children: [
                    Image.asset(
                      Assets.imagesEmptyRealEstates,
                      width: 150.w,
                      height: 150.h,
                    ),
                    SizedBox(height: 20.h),
                    Text(
                      "لا توجد منتجات لعرضها حالياً.",
                      style: AppStyle.styleRegular16(
                        context,
                      ).copyWith(color: const Color(0xFF7A7A7A)),
                    ),
                  ],
                ),
              ),
            );
          }

          return SliverList.builder(
            itemCount: products.length + extraItems,
            itemBuilder: (context, index) {
              if (index < products.length) {
                return Padding(
                  padding: EdgeInsets.only(bottom: 15.h),
                  child: GestureDetector(
                    onTap: () {
                      GoRouter.of(
                        context,
                      ).push(
                        extra: products[index].id,
                        AppRouter.merchantProductDetailsScreen);
                    },
                    child: CustomMerchantProduct(
                      product: products[index],
                      screenWidth: screenWidth,
                      index: index,
                    ),
                  ),
                );}
                else if (isLoadingMore) {
                  // Show loading indicator
                  return Padding(
                    padding: EdgeInsets.symmetric(vertical: 20.h),
                    child: Skeletonizer(
                      enabled: true,
                      child: CustomProductMerchantSkeletonizer(
                        screenWidth: screenWidth,
                        index: index,
                      ),
                    ),
                  );
                }

                else if (hasLoadMoreError) {
                  return Padding(
                    padding: EdgeInsets.only(right: 15.w),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.error, color: Colors.red),
                        TextButton(
                          onPressed: () {
                            context
                                .read<GetMerchantProductsCubit>()
                                .getMerchantProducts(isLoadMore: true);
                          },
                          child: const Text('Retry'),
                        ),
                      ],
                    ),
                  );
                }

                return const SizedBox.shrink();
            
            },
          );
        }

        // ********* Error State *********
        if (state is GetMerchantProductsError) {
          return SliverToBoxAdapter(
            child: Center(
              child: Column(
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
                      context
                          .read<GetMerchantProductsCubit>()
                          .getMerchantProducts();
                    },
                    child: Text('Retry', style: TextStyle(fontSize: 16.sp)),
                  ),
                ],
              ),
            ),
          );
        }

        return const SliverToBoxAdapter(child: SizedBox());
      },
    );
  }
}
