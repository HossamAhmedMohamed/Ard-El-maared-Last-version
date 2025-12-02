import 'package:ardualmuearid/core/services/service_locator.dart';
import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_images.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/features/user_features/cart/data/repository/cart_repository.dart';
import 'package:ardualmuearid/features/user_features/cart/presentation/logic/cubit/add_to_cart_cubit/add_to_cart_cubit.dart';
import 'package:ardualmuearid/features/user_features/cart/presentation/logic/cubit/get_cart_items_cubit/get_cart_items_cubit.dart';
import 'package:ardualmuearid/features/user_features/favourite/presentation/logic/cubit/get_wish_list_cubit/get_wish_list_cubit.dart';
import 'package:ardualmuearid/features/user_features/home/data/repository/home_repository.dart';
import 'package:ardualmuearid/features/user_features/home/presentation/logic/cubit/add_or_remove_or_check_wish_list_cubit/add_or_remove_from_wishlist_cubit.dart';
import 'package:ardualmuearid/features/user_features/home/presentation/logic/cubit/get_all_sub_categories_cubit/get_all_sub_categories_cubit.dart';
import 'package:ardualmuearid/features/user_features/home/presentation/logic/cubit/home_brands_cubit/home_brands_cubit.dart';
import 'package:ardualmuearid/features/user_features/home/presentation/logic/cubit/home_categories_cubit/home_categories_cubit.dart';
import 'package:ardualmuearid/features/user_features/home/presentation/logic/cubit/home_products_cubit/products_home_cubit.dart';
import 'package:ardualmuearid/features/user_features/home/presentation/widgets/auctions_and_competetions_widget.dart';
import 'package:ardualmuearid/features/user_features/home/presentation/widgets/brands_widget.dart';
import 'package:ardualmuearid/features/user_features/home/presentation/widgets/categories_home_widget.dart';
import 'package:ardualmuearid/features/user_features/home/presentation/widgets/home_sliver_appbar.dart';
import 'package:ardualmuearid/features/user_features/home/presentation/widgets/newer_products.dart';
import 'package:ardualmuearid/features/user_features/home/presentation/widgets/search_bar.dart';
import 'package:ardualmuearid/features/user_features/home/presentation/widgets/show_your_advertisement_widget.dart';
import 'package:ardualmuearid/routing/app_router.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => HomeCategoriesCubit(sl<HomeRepository>()),
        ),
        BlocProvider(
          create: (context) => HomeBrandsCubit(sl<HomeRepository>()),
        ),

        BlocProvider(
          create: (context) => GetAllSubCategoriesCubit(sl<HomeRepository>()),
        ),

        BlocProvider(
          create: (context) => ProductsHomeCubit(sl<HomeRepository>()),
        ),

        BlocProvider(
          create: (context) =>
              AddOrRemoveFromWishlistCubit(sl<HomeRepository>()),
        ),

        BlocProvider(create: (context) => AddToCartCubit(sl<CartRepository>())),
      ],
      child: const HomeScreenBody(),
    );
  }
}

class HomeScreenBody extends StatefulWidget {
  const HomeScreenBody({super.key});

  @override
  State<HomeScreenBody> createState() => _HomeScreenBodyState();
}

class _HomeScreenBodyState extends State<HomeScreenBody> {
  @override
  void initState() {
    context.read<HomeCategoriesCubit>().getCategories();
    context.read<HomeBrandsCubit>().fetchAllBrands();
    context.read<ProductsHomeCubit>().getProducts();
    context.read<GetWishListCubit>().getWishList(type: "PRODUCT");
    context.read<GetCartItemsCubit>().getCartItems();
    context.read<GetAllSubCategoriesCubit>().getAllSubCategories();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    return RefreshIndicator(
      color: AppColors.accentBlue,
      onRefresh: () async {
        context.read<HomeCategoriesCubit>().getCategories();
        context.read<HomeBrandsCubit>().fetchAllBrands();
        context.read<ProductsHomeCubit>().getProducts();
        context.read<GetWishListCubit>().getWishList(type: "PRODUCT");
        context.read<GetCartItemsCubit>().getCartItems();
        context.read<GetAllSubCategoriesCubit>().getAllSubCategories();
      },
      child: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(child: SizedBox(height: 15.h)),
          const HomeSliverAppBar(),

          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 25.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Divider(
                  //     height: 1,
                  //     thickness: 1,
                  //     color: Colors.grey.shade300,
                  //   ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Image.asset(
                            Assets.imagesWaveHandPng,
                            width: 25.w,
                            height: 25.h,
                          ),

                          SizedBox(width: 10.w),

                          RichText(
                            text: TextSpan(
                              children: [
                                TextSpan(
                                  text: 'مرحبا بك ',
                                  style: AppStyle.styleRegular15(context)
                                      .copyWith(
                                        fontWeight: FontWeight.w500,
                                        color: const Color(0xFF6C6C89),
                                      ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),

                  SizedBox(height: 20.h),
                  SearchAppBar(
                    readOnly: true,
                    onTap: () {
                      context.push(AppRouter.searchProductsScreen);
                    },
                  ),

                  SizedBox(height: 15.h),
                ],
              ),
            ),
          ),

          SliverToBoxAdapter(child: SizedBox(height: 10.h)),
          const ShowYourAdvertisementWidget(),

          SliverToBoxAdapter(child: SizedBox(height: 25.h)),
          SliverToBoxAdapter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20.w),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "المعارض",
                        style: AppStyle.styleSemiBold20(
                          context,
                        ).copyWith(color: AppColors.black),
                      ),

                      // Text(
                      //   "عرض الكل",
                      //   style: AppStyle.styleRegular13(context).copyWith(
                      //     fontWeight: FontWeight.w500,
                      //     color: const Color(0xFF989898),
                      //   ),
                      // ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          SliverToBoxAdapter(child: SizedBox(height: 20.h)),

          CategoriesHomeWidget(screenWidth: screenWidth),

          SliverToBoxAdapter(child: SizedBox(height: 20.h)),

          AuctionsAndCompetetionsWidget(screenWidth: screenWidth),

          // SliverToBoxAdapter(child: SizedBox(height: 30.h)),

          // SliverToBoxAdapter(
          //   child: Padding(
          //     padding: EdgeInsets.symmetric(horizontal: 15.w),
          //     child: Row(
          //       mainAxisAlignment: MainAxisAlignment.spaceBetween,
          //       children: [
          //         Text(
          //           "احدث المنتجات",
          //           style: AppStyle.styleSemiBold20(
          //             context,
          //           ).copyWith(color: AppColors.black),
          //         ),

          //         Text(
          //           "عرض الكل",
          //           style: AppStyle.styleRegular13(context).copyWith(
          //             fontWeight: FontWeight.w500,
          //             color: const Color(0xFF989898),
          //           ),
          //         ),
          //       ],
          //     ),
          //   ),
          // ),

          // SliverToBoxAdapter(child: SizedBox(height: 20.h)),

          // SliverPadding(
          //   padding: EdgeInsets.symmetric(horizontal: 15.w),
          //   sliver: SliverGridViewBuilding(
          //     screenWidth: screenWidth,
          //     screenHeight: screenHeight,
          //   ),
          // ),
          SliverToBoxAdapter(child: SizedBox(height: 30.h)),

          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 15.w),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "احدث المنتجات",
                    style: AppStyle.styleSemiBold20(
                      context,
                    ).copyWith(color: AppColors.black),
                  ),

                  GestureDetector(
                    onTap: () {
                      GoRouter.of(context).push(AppRouter.showAllProducts);
                    },
                    child: Text(
                      "عرض الكل",
                      style: AppStyle.styleRegular13(context).copyWith(
                        fontWeight: FontWeight.w500,
                        color: const Color(0xFF989898),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          SliverToBoxAdapter(child: SizedBox(height: 20.h)),

          NewerProducts(screenWidth: screenWidth, screenHeight: screenHeight),

          SliverToBoxAdapter(child: SizedBox(height: 30.h)),

          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 15.w),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "أفضل الماركات",
                    style: AppStyle.styleSemiBold20(
                      context,
                    ).copyWith(color: AppColors.black),
                  ),

                  GestureDetector(
                    onTap: () {
                      GoRouter.of(context).push(AppRouter.showBrands);
                    },
                    child: Text(
                      "عرض الكل",
                      style: AppStyle.styleRegular13(context).copyWith(
                        fontWeight: FontWeight.w500,
                        color: const Color(0xFF989898),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          SliverToBoxAdapter(child: SizedBox(height: 20.h)),

          BrandsWidget(screenWidth: screenWidth, screenHeight: screenHeight),

          SliverToBoxAdapter(
            child: SizedBox(height: screenWidth >= 800 ? 150.h : 135.h),
          ),
        ],
      ),
    );
  }
}
