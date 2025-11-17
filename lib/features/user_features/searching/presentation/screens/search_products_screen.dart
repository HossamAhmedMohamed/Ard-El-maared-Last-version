import 'package:ardualmuearid/config/widgets/custom_text_form_field.dart';
import 'package:ardualmuearid/core/utils/app_images.dart';
import 'package:ardualmuearid/features/user_features/categories/presentation/widgets/products_by_categories_grid_item_building.dart';
import 'package:ardualmuearid/features/user_features/home/presentation/widgets/grid_view_item_skeletonizer.dart';
import 'package:ardualmuearid/features/user_features/searching/presentation/logic/cubit/search_products_cubit/search_products_cubit.dart';
import 'package:ardualmuearid/routing/app_router.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:skeletonizer/skeletonizer.dart';

class SearchProductsScreen extends StatefulWidget {
  const SearchProductsScreen({super.key});

  @override
  State<SearchProductsScreen> createState() => _SearchProductsScreenState();
}

class _SearchProductsScreenState extends State<SearchProductsScreen> {
  final TextEditingController _searchController = TextEditingController();
  final FocusNode _focusNode = FocusNode();

  final ScrollController _scrollController = ScrollController();

  void _onScroll() {
    final cubit = context.read<SearchProductsCubit>();
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent) {
      if (cubit.hasMore && !cubit.isLoadingMore && !cubit.hasLoadMoreError) {
        cubit.searchProducts(isLoadMore: true, query: _searchController.text);
      }
    }
  }

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
    _focusNode.requestFocus();
  }

  @override
  void dispose() {
    _searchController.dispose();
    _focusNode.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: Colors.white,
      resizeToAvoidBottomInset: false,
      body: CustomScrollView(
        controller: _scrollController,
        slivers: [
          SliverToBoxAdapter(child: SizedBox(height: 15.h)),
          SliverAppBar(
            pinned: true,
            floating: false,
            automaticallyImplyLeading: false,
            backgroundColor: Colors.white,
            elevation: 0,
            scrolledUnderElevation: 0,
            title: CustomTextFormField(
              autoFocus: true,
              controller: _searchController,
              focusNode: _focusNode,
              hintText: "عن ماذا تبحث؟",
              onChanged: (value) {
                context.read<SearchProductsCubit>().searchProducts(
                  query: value,
                );
                setState(() {
                  _searchController.text = value;
                });
              },
              prefixIcon: Padding(
                padding: EdgeInsets.symmetric(horizontal: 10.w),
                child: SvgPicture.asset(
                  Assets.imagesSearch,
                  width: 24.w,
                  height: 24.h,
                ),
              ),
            ),

            actions: [
              Padding(
                padding: EdgeInsets.only(left: 10.h),
                child: GestureDetector(
                  onTap: () {
                    GoRouter.of(context).pop();
                  },
                  child: Icon(
                    Icons.arrow_forward,
                    color: Colors.black,
                    size: 25.sp,
                  ),
                ),
              ),
            ],
          ),

          SliverToBoxAdapter(child: SizedBox(height: 20.h)),

          BlocBuilder<SearchProductsCubit, SearchProductsState>(
            builder: (context, state) {
              if (state is SearchProductsLoading) {
                return SliverGrid.builder(
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: screenWidth > 800 ? 3 : 2,
                    childAspectRatio: (0.23.w / 0.45.h).clamp(0.5, 1),
                    crossAxisSpacing: 20.w,
                    mainAxisSpacing: 10.h,
                  ),
                  itemBuilder: (context, index) {
                    return const Skeletonizer(
                      enabled: true,
                      child: GridItemBuildingSkeleton(),
                    );
                  },
                  itemCount: 20,
                );
              }

              if (state is SearchProductsLoaded) {
                final products = state.productsList;
                final cubit = context.watch<SearchProductsCubit>();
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
                            GoRouter.of(context).push(
                              AppRouter.productDetailsScreen,
                              extra: product.id,
                            );
                          },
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
                        );
                      } else if (isLoadingMore) {
                        return const SliverToBoxAdapter(
                          child: Padding(
                            padding: EdgeInsets.all(16.0),
                            child: Center(child: CircularProgressIndicator()),
                          ),
                        );
                      } else if (hasLoadMoreError) {
                        return Padding(
                          padding: EdgeInsets.only(right: 15.w),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Icon(Icons.error, color: Colors.red),
                              ElevatedButton(
                                onPressed: () {
                                  cubit.searchProducts(
                                    query: _searchController.text,
                                    isLoadMore: true,
                                  );
                                },
                                child: Text(
                                  'Retry',
                                  style: TextStyle(fontSize: 16.sp),
                                ),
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

              if (state is SearchProductsError) {
                return SliverToBoxAdapter(
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Icon(state.error.icon, color: Colors.red, size: 50),
                        SizedBox(height: 20.h),
                        Text(
                          textAlign: TextAlign.center,
                          state.error.message,
                          style: TextStyle(fontSize: 16.sp, color: Colors.red),
                        ),
                        SizedBox(height: 10.h),

                        ElevatedButton(
                          onPressed: () {
                            context.read<SearchProductsCubit>().searchProducts(
                              query: _searchController.text,
                            );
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
        ],
      ),
    );
  }
}
