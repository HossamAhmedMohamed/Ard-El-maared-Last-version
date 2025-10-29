import 'package:ardualmuearid/core/services/service_locator.dart';
import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_images.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/features/user_features/home/data/repository/home_repository.dart';
import 'package:ardualmuearid/features/user_features/home/presentation/logic/cubit/home_brands_cubit/home_brands_cubit.dart';
import 'package:ardualmuearid/features/user_features/home/presentation/logic/cubit/home_categories_cubit/home_categories_cubit.dart';
import 'package:ardualmuearid/features/user_features/home/presentation/widgets/auctions_and_competetions_widget.dart';
import 'package:ardualmuearid/features/user_features/home/presentation/widgets/brands_widget.dart';
import 'package:ardualmuearid/features/user_features/home/presentation/widgets/categories_home_widget.dart';
import 'package:ardualmuearid/features/user_features/home/presentation/widgets/home_sliver_appbar.dart';
import 'package:ardualmuearid/features/user_features/home/presentation/widgets/newer_products.dart';
import 'package:ardualmuearid/features/user_features/home/presentation/widgets/sliver_grid_view_building.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:marquee/marquee.dart';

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
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(child: SizedBox(height: 15.h)),
        HomeSliverAppBar(
          onSearchTap: () {
            // context.push(AppRouter.searchScreenWithProducts);
          },
          readOnly: true,
        ),

        SliverToBoxAdapter(child: SizedBox(height: 10.h)),
        SliverToBoxAdapter(
          child: Column(
            children: [
              Image.asset(Assets.imagesDiscountsHome, fit: BoxFit.cover),
              Container(
                height: 50, 
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                       Color(0xFF3546D7),
                       Color(0xFF345A93)
                 
                    ],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  )
                ),  
                child: Marquee(
                 
                  text:
                      '   اعرض اعلاناتك الان                ✨           ',
                  style: AppStyle.styleRegular16(context).copyWith(
                    color: Colors.white,
                    fontFamily: "Almarai",
                  ),
                   
                  velocity: 50.0,
                 
                  blankSpace: 0.w,
                 
                  pauseAfterRound: const Duration(seconds: 0),
               
                  textDirection: TextDirection.rtl,
                ),
              ),
            ],
          ),
        ),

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

                Text(
                  "عرض الكل",
                  style: AppStyle.styleRegular13(context).copyWith(
                    fontWeight: FontWeight.w500,
                    color: const Color(0xFF989898),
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

                Text(
                  "عرض الكل",
                  style: AppStyle.styleRegular13(context).copyWith(
                    fontWeight: FontWeight.w500,
                    color: const Color(0xFF989898),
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
    );
  }
}
