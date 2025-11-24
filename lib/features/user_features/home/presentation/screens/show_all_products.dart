import 'package:ardualmuearid/config/widgets/custom_sliver_app_bar.dart';
import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/features/user_features/cart/presentation/logic/cubit/get_cart_items_cubit/get_cart_items_cubit.dart';
import 'package:ardualmuearid/features/user_features/favourite/presentation/logic/cubit/get_wish_list_cubit/get_wish_list_cubit.dart';
import 'package:ardualmuearid/features/user_features/home/presentation/logic/cubit/home_brands_cubit/home_brands_cubit.dart';
import 'package:ardualmuearid/features/user_features/home/presentation/logic/cubit/home_categories_cubit/home_categories_cubit.dart';
import 'package:ardualmuearid/features/user_features/home/presentation/logic/cubit/home_products_cubit/products_home_cubit.dart';
import 'package:ardualmuearid/features/user_features/home/presentation/widgets/search_bar.dart';
import 'package:ardualmuearid/features/user_features/home/presentation/widgets/sliver_grid_show_all_products.dart';
import 'package:ardualmuearid/routing/app_router.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class ShowAllProductsScreen extends StatefulWidget {
  const ShowAllProductsScreen({super.key});

  @override
  State<ShowAllProductsScreen> createState() => _ShowAllProductsScreenState();
}

class _ShowAllProductsScreenState extends State<ShowAllProductsScreen> {
  final ScrollController _scrollController = ScrollController();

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
  void initState() {
    _scrollController.addListener(_onScroll);
    context.read<HomeCategoriesCubit>().getCategories();
    context.read<HomeBrandsCubit>().fetchAllBrands();
    context.read<ProductsHomeCubit>().getProducts();
    context.read<GetWishListCubit>().getWishList(type: "PRODUCT");
    context.read<GetCartItemsCubit>().getCartItems();
    super.initState();
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    return Scaffold(
      backgroundColor: const Color(0xFFFAFAFA),
      body: RefreshIndicator(
          color: AppColors.accentBlue,
      onRefresh: () async {
        context.read<HomeCategoriesCubit>().getCategories();
        context.read<HomeBrandsCubit>().fetchAllBrands();
        context.read<ProductsHomeCubit>().getProducts();
        context.read<GetWishListCubit>().getWishList(type: "PRODUCT");
        context.read<GetCartItemsCubit>().getCartItems();
      },
        child: CustomScrollView(
          controller: _scrollController,
          slivers: [
            SliverToBoxAdapter(child: SizedBox(height: 20.h)),
            CustomSliverAppBar(
              isShownShadow: false,
              appBarHeight: 65.h,
              leading: GestureDetector(
                onTap: () {
                  GoRouter.of(context).pop(context);
                },
                child: Icon(color: Colors.black, Icons.arrow_back, size: 24.sp)),
              title: SearchAppBar(
                readOnly: true,
                onTap: () {
                  context.push(AppRouter.searchProductsScreen);
                },
              ),
            ),
            SliverToBoxAdapter(child: SizedBox(height: 20.h)),
        
            SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 15.w),
                child: Text(
                  "احدث المنتجات",
                  style: AppStyle.styleRegular16(context).copyWith(
                    fontWeight: FontWeight.w700,
                    color: const Color(0xFF3F3D56),
                    fontFamily: "Almarai",
                  ),
                ),
              ),
            ),
            SliverToBoxAdapter(child: SizedBox(height: 20.h)),
        
            SliverGridShowAllProducts(
              screenWidth: screenWidth,
              screenHeight: screenHeight,
            ),
          ],
        ),
      ),
    );
  }
}
