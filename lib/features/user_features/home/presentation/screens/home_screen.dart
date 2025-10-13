import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_images.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/features/user_features/home/data/models/categories_model.dart';
import 'package:ardualmuearid/features/user_features/home/presentation/widgets/home_sliver_appbar.dart';
import 'package:ardualmuearid/features/user_features/home/presentation/widgets/newer_products.dart';
import 'package:ardualmuearid/features/user_features/home/presentation/widgets/sliver_grid_view_building.dart';
import 'package:ardualmuearid/routing/app_router.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

   
  @override
  Widget build(BuildContext context) {
    List<CategoriesModel> categories = [
    CategoriesModel(
        onTap: () {
        GoRouter.of(context).push(AppRouter.realEstateDetailsScreen);
      },
      title: "عقارات", image: Assets.imagesRealEstates),
    CategoriesModel(
        onTap: () {
        
      },
      title: "المنتجات الصينية",
      image: Assets.imagesChineseCategoriesss,
    ),
    CategoriesModel(
        onTap: () {
        
      },
      title: "المجوهرات", image: Assets.imagesJewels),
    CategoriesModel(
        onTap: () {
        
      },
      title: "اللوحات التشكيلية",
      image: Assets.imagesDrawingShapesCategories,
    ),
    CategoriesModel(
        onTap: () {
        
      },
      title: "كاتب وكتاب", image: Assets.imagesBooks),
    CategoriesModel(
        onTap: () {
        
      },
      title: "الكترونيات",
      image: Assets.imagesDevicesCategoriesss,
    ),
    CategoriesModel(
        onTap: () {
        
      },
      title: "منصات اون لاين",
      image: Assets.imagesOnlinePlatforms,
    ),
    CategoriesModel(
        onTap: () {
        
      },
      title: "مستحضرات تجميل",
      image: Assets.imagesBeautifullAccessories,
    ),
    CategoriesModel(
        onTap: () {
        
      },
      title: "المشاهير",
      image: Assets.imagesPromotersCategoriesss,
    ),
    CategoriesModel(
        onTap: () {
        
      },
      title: "الماركات", image: Assets.imagesBrands),
  ];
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

        SliverToBoxAdapter(child: SizedBox(height: 35.h)),
        SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            child: Image.asset(Assets.imagesHomeDiscount, fit: BoxFit.cover),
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
                      "الاقسام",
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
            ],
          ),
        ),

        SliverToBoxAdapter(child: SizedBox(height: 20.h)),

        SliverPadding(
          padding: EdgeInsets.symmetric(horizontal: 15.w),
          sliver: SliverGrid(
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount:  4,
              childAspectRatio: screenWidth >= 480
                  ? (0.23.w / 0.3.h).clamp(0.5, 1)
                  : (0.23.w / 0.36.h).clamp(0.5, 1),
              crossAxisSpacing: 0.w,
              mainAxisSpacing: 0.h,
            ),
            delegate: SliverChildBuilderDelegate((context, index) {
              return GestureDetector(
                onTap: categories[index].onTap,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Container(
                      width: screenWidth >= 800 ? 150.w : 73.w,
                      height: screenWidth >= 800 ? 150.h : 71.h,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        border: Border.all(
                          color: const Color(0xFFD1D1DB),
                          width: 1.w,
                        ),
                        borderRadius: BorderRadius.circular(12.r),
                      ),
                      child: Center(
                        child: Image.asset(
                          categories[index].image,
                         width: 60.w,
                          height: 60.h,
                          fit: BoxFit.contain,
                        ),
                      ),
                    ),
                    SizedBox(height: 8.h),
                    Center(
                      child: SizedBox(
                        width: screenWidth >= 800 ? 150.w : null,
                        child: Text(
                          textAlign: TextAlign.center,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          categories[index].title,
                          style: AppStyle.styleRegular13(context).copyWith(
                            fontWeight: FontWeight.w500,
                            color: AppColors.accentBlue,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              );
            }, childCount: categories.length),
          ),
        ),

        SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 15.w),
            child: Row(
              children: [
                Expanded(
                  child: GestureDetector(
                    onTap: () {
                      GoRouter.of(context).push(AppRouter.auctionScreen);
                    },
                    child: Container(
                      // height: 80.h,
                      decoration: BoxDecoration(
                        color: const Color(0xFF00B548),

                        borderRadius: BorderRadius.circular(12.r),
                      ),
                      child: Stack(
                        children: [
                          Center(
                            child: Padding(
                              padding: EdgeInsets.only(right: 12.w),
                              child: Row(
                                children: [
                                  Image.asset(
                                    Assets.imagesHammer,
                                    width: 30.w,
                                    height: 30.h,
                                    fit: BoxFit.contain,
                                  ),

                                  // SizedBox(width: 12.w),
                                  Expanded(
                                    child: Padding(
                                      padding: EdgeInsets.symmetric(
                                        horizontal: 12.w,
                                        vertical: 20.h,
                                      ),
                                      child: Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                            "مزادات ومسابقات",
                                            style:
                                                AppStyle.styleRegular13(
                                                  context,
                                                ).copyWith(
                                                  fontWeight: FontWeight.w500,
                                                  color: Colors.white,
                                                ),
                                          ),

                                          Text(
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                            " أرض المعارض",
                                            style:
                                                AppStyle.styleRegular13(
                                                  context,
                                                ).copyWith(
                                                  fontWeight: FontWeight.w500,
                                                  color: Colors.white,
                                                ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),

                          Positioned(
                            bottom: -45.w,
                            left: 0.w,
                            top: 0,
                            child: Image.asset(
                              fit: BoxFit.cover,
                              width: 63.w,
                              height: 114.h,
                              Assets.imagesShadowLogoMazadat,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                SizedBox(width: 10.w),
                Expanded(
                  child: Container(
                    // height: 80.h,
                    decoration: BoxDecoration(
                      color: const Color(0xFFCAA307),

                      borderRadius: BorderRadius.circular(12.r),
                    ),
                    child: Stack(
                      children: [
                        Center(
                          child: Padding(
                            padding: EdgeInsets.only(right: 12.w),
                            child: Row(
                              children: [
                                Align(
                                  alignment: Alignment.topRight,
                                  child: Image.asset(
                                    Assets.imagesStar,
                                    width: 30.w,
                                    height: 30.h,
                                    fit: BoxFit.contain,
                                  ),
                                ),

                                Padding(
                                  padding: EdgeInsets.symmetric(
                                    horizontal: 12.w,
                                    vertical: 20.h,
                                  ),
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        "معرض",
                                        style: AppStyle.styleRegular13(context)
                                            .copyWith(
                                              fontWeight: FontWeight.w500,
                                              color: Colors.white,
                                            ),
                                      ),

                                      Text(
                                        "المشاهير",
                                        style: AppStyle.styleRegular13(context)
                                            .copyWith(
                                              fontWeight: FontWeight.w500,
                                              color: Colors.white,
                                            ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),

                        Positioned(
                          bottom: -45.w,
                          left: 10,
                          top: 0,
                          child: Image.asset(
                            fit: BoxFit.cover,
                            width: 63.w,
                            height: 114.h,
                            Assets.imagesShadowLogoMazadat,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),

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

        SliverPadding(
          padding: EdgeInsets.symmetric(horizontal: 15.w),
          sliver: SliverGridViewBuilding(
            screenWidth: screenWidth,
            screenHeight: screenHeight,
          ),
        ),

        SliverToBoxAdapter(child: SizedBox(height: 30.h)),

        SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 15.w),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "منتجات مميزة",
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

        SliverToBoxAdapter(
          child: SizedBox(height: screenWidth >= 800 ? 150.h : 135.h),
        ),
      ],
    );
  }
}
