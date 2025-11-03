import 'package:ardualmuearid/core/services/service_locator.dart';
import 'package:ardualmuearid/features/user_features/home/data/repository/home_repository.dart';
import 'package:ardualmuearid/features/user_features/home/presentation/logic/cubit/add_or_remove_or_check_wish_list_cubit/add_or_remove_from_wishlist_cubit.dart';
import 'package:ardualmuearid/features/user_features/home/presentation/logic/cubit/home_products_cubit/products_home_cubit.dart';
import 'package:ardualmuearid/features/user_features/home/presentation/widgets/grid_item_building_home.dart';
import 'package:ardualmuearid/features/user_features/home/presentation/widgets/newer_products_skeletonizer.dart';
import 'package:ardualmuearid/routing/app_router.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class NewerProducts extends StatefulWidget {
  const NewerProducts({
    super.key,
    required this.screenWidth,
    required this.screenHeight,
  });
  final double screenWidth;
  final double screenHeight;

  @override
  State<NewerProducts> createState() => _NewerProductsState();
}

class _NewerProductsState extends State<NewerProducts> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    _scrollController.addListener(_onScroll);
    super.initState();
  }

  void _onScroll() {
    final cubit = context.read<ProductsHomeCubit>();
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent) {
      if (cubit.hasMore && !cubit.isLoadingMore && !cubit.hasLoadMoreError) {
        cubit.getProducts(isLoadMore: true);
      }
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    double childAspectRatio = (0.22.w / 0.36.h).clamp(0.5, 1);
    double itemWidth = widget.screenWidth > 800
        ? (widget.screenWidth / 3) - 30.w
        : (widget.screenWidth / 2) - 30.w;
    double itemHeight = itemWidth / childAspectRatio;

    return SliverToBoxAdapter(
      child: BlocBuilder<ProductsHomeCubit, ProductsHomeState>(
        builder: (context, state) {
          if (state is ProductsHomeLoading) {
            return NewerProductsSkeletonizer(
              screenWidth: widget.screenWidth,
              screenHeight: widget.screenHeight,
            );
          }
          if (state is ProductsHomeSuccess) {
            final cubit = context.watch<ProductsHomeCubit>();
            final bool isLoadingMore = cubit.isLoadingMore;
            final bool hasLoadMoreError = cubit.hasLoadMoreError;
            final products = state.productsList;

            int extraItems = 0;
            if (isLoadingMore) {
              extraItems = 2;
            } else if (hasLoadMoreError) {
              extraItems = 1;
            }
            return SingleChildScrollView(
              controller: _scrollController,
              scrollDirection: Axis.horizontal,
              child: SizedBox(
                height: itemHeight,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: List.generate(products.length + extraItems, (
                    index,
                  ) {
                    if (index < products.length) {
                      final product = products[index];
                      return Padding(
                        padding: EdgeInsets.only(
                          right: 15.w,
                          left: index == products.length - 1 ? 15.w : 0,
                        ),

                        child: GestureDetector(
                          onTap: () {
                            GoRouter.of(context).push(
                              extra: product.id,
                              AppRouter.productDetailsScreen,
                            );
                          },
                          child: SizedBox(
                            height: itemHeight,
                            width: itemWidth,
                            child: BlocProvider(
                              create: (context) => AddOrRemoveFromWishlistCubit(sl<HomeRepository>())..checkIsInWishList(product.id, "product"),
                              child: GridItemBuildingHome(
                                reviewCount: product.reviewCount,
                                averageRating: product.avgRating,
                                productId: product.id,
                                currencyCode: "EGP",
                                currencySymbol: "EGP",
                                imageUrl: product.mainImage ?? '',
                                productName: product.nameAr,
                                originalPrice: product.price,
                                outPrice: product.discountedPrice,
                                onAddtoCartTap: () {
                                  // context.read<AddCartCubit>().addToCart(
                                  //   productId: product.id.toString(),
                                  //   title: product.name,
                                  //   price: product.prices.price,
                                  //   image: product.images[0].thumbnail,
                                  //   quantity: 1,
                                  // );
                                },
                              ),
                            ),
                          ),
                        ),
                      );
                    } else if (isLoadingMore) {
                      return Padding(
                        padding: EdgeInsets.only(
                          right: 15.w,
                          left: index == products.length - 1 ? 15.w : 0,
                        ),
                        child: NewerProductsSkeletonizer(
                          screenWidth: widget.screenWidth,
                          screenHeight: widget.screenHeight,
                        ),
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
                                context.read<ProductsHomeCubit>().getProducts(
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
                  }),
                ),
              ),
            );
          }

          if (state is ProductsHomeError) {
            return Center(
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
                      context.read<ProductsHomeCubit>().getProducts();
                    },
                    child: Text('Retry', style: TextStyle(fontSize: 16.sp)),
                  ),
                ],
              ),
            );
          }
          return const SizedBox();
        },
      ),
    );
  }
}
