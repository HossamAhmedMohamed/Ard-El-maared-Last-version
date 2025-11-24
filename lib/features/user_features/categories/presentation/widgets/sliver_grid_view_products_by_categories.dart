import 'package:ardualmuearid/core/services/service_locator.dart';
import 'package:ardualmuearid/features/user_features/categories/presentation/logic/cubit/products_by_category_cubit/products_by_category_cubit.dart';
import 'package:ardualmuearid/features/user_features/categories/presentation/widgets/products_by_categories_grid_item_building.dart';
import 'package:ardualmuearid/features/user_features/home/data/repository/home_repository.dart';
import 'package:ardualmuearid/features/user_features/home/presentation/logic/cubit/add_or_remove_or_check_wish_list_cubit/add_or_remove_from_wishlist_cubit.dart';
import 'package:ardualmuearid/features/user_features/home/presentation/widgets/grid_view_item_skeletonizer.dart';
import 'package:ardualmuearid/routing/app_router.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:skeletonizer/skeletonizer.dart';

class SliverGridViewProductsByCategories extends StatelessWidget {
  const SliverGridViewProductsByCategories({
    super.key,
    required this.screenWidth,
    required this.screenHeight,
    required this.categoryId,
    this.subCategoryId,
  });

  final double screenWidth;
  final double screenHeight;
  final String categoryId;
  final String? subCategoryId;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProductsByCategoryCubit, ProductsByCategoryState>(
      builder: (context, state) {
        if (state is ProductsByCategoryLoading) {
          return SliverPadding(
            padding: EdgeInsets.symmetric(horizontal: 15.w),
            sliver: SliverGrid.builder(
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: screenWidth > 800 ? 3 : 2,
                childAspectRatio: (0.19.w / 0.36.h).clamp(0.5, 1),
                crossAxisSpacing: 15.w,
                mainAxisSpacing: 10.h,
              ),
              itemCount: 6,
              itemBuilder: (context, index) => const Skeletonizer(
                enabled: true,
                child: GridItemBuildingSkeleton(),
              ),
            ),
          );
        } else if (state is ProductsByCategoryLoaded) {
          final products = state.productsList;
          final cubit = context.watch<ProductsByCategoryCubit>();
          final bool isLoadingMore = cubit.isLoadingMore;
          final bool hasLoadMoreError = cubit.hasLoadMoreError;

          int extraItems = 0;
          if (isLoadingMore) {
            extraItems = 2;
          } else if (hasLoadMoreError) {
            extraItems = 1;
          }

          return SliverPadding(
            padding: EdgeInsets.symmetric(horizontal: 15.w),
            sliver: SliverGrid.builder(
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: screenWidth > 800 ? 3 : 2,
                childAspectRatio: (0.215.w / 0.36.h).clamp(0.5, 1),
                crossAxisSpacing: 15.w,
                mainAxisSpacing: 10.h,
              ),
              itemCount: products.length + extraItems,
              itemBuilder: (context, index) {
                if (index < products.length) {
                  final product = products[index];
                  return GestureDetector(
                    onTap: () {
                      GoRouter.of(
                        context,
                      ).push(AppRouter.productDetailsScreen, extra: product.id);
                    },
                    child: BlocProvider(
                      create: (context) =>
                          AddOrRemoveFromWishlistCubit(sl<HomeRepository>())
                            ..checkIsInWishList(product.id, "product"),
                      child: ProductsByCategoriesGridItemBuilding(
                        averageRating: product.avgRating,
                        productId: product.id,
                        currencyCode: "RS",
                        currencySymbol: "RS",
                        imageUrl: product.mainImage ?? '',
                        productName: product.nameAr,
                        originalPrice: product.price,
                        outPrice: product.discountedPrice,
                        onAddtoCartTap: () {},
                        onWishListTap: () {},
                        isInWishList: false,
                        reviewCount: 0,
                      ),
                    ),
                  );
                } else if (isLoadingMore) {
                  return const Padding(
                    padding: EdgeInsets.all(16.0),
                    child: Center(child: CircularProgressIndicator()),
                  );
                } else if (hasLoadMoreError) {
                  return Padding(
                    padding: EdgeInsets.only(right: 15.w),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.error, color: Colors.red),
                        TextButton(
                          onPressed: () {
                            context
                                .read<ProductsByCategoryCubit>()
                                .getProductsByCategoriesId(
                                  categoryId: categoryId,
                                  subCategoryId: subCategoryId,
                                  isLoadMore: true,
                                );
                          },
                          child: const Text('Retry'),
                        ),
                      ],
                    ),
                  );
                }
                return const SizedBox();
              },
            ),
          );
        } else if (state is ProductsByCategoryError) {
          return SliverToBoxAdapter(
            child: Center(
              child: Padding(
                padding: EdgeInsets.symmetric(vertical: 40.h),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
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
                            .read<ProductsByCategoryCubit>()
                            .getProductsByCategoriesId(
                              categoryId: categoryId,
                              subCategoryId: subCategoryId,
                            );
                      },
                      child: Text('Retry', style: TextStyle(fontSize: 16.sp)),
                    ),
                  ],
                ),
              ),
            ),
          );
        } else {
          return const SliverToBoxAdapter(child: SizedBox());
        }
      },
    );
  }
}
