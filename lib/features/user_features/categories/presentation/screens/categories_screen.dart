import 'package:ardualmuearid/config/widgets/custom_sliver_app_bar.dart';
import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_images.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/features/user_features/home/data/models/categories_model.dart';
import 'package:ardualmuearid/features/user_features/home/presentation/widgets/search_bar.dart';
import 'package:ardualmuearid/routing/app_router.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class CategoriesScreen extends StatelessWidget {
  const CategoriesScreen({super.key});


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
    return CustomScrollView(
      slivers: [
        CustomSliverAppBar(
          appBarHeight: 60.h,
          leading: const SizedBox(),
          actions: const [],

          title: Text(
            "الاقسام",
            style: AppStyle.styleRegular14(context).copyWith(
              fontWeight: FontWeight.w500,
              color: const Color(0xFF3F3D56),
            ),
          ),
        ),

        SliverToBoxAdapter(child: SizedBox(height: 15.h)),

        SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            child: SearchAppBar(
              readOnly: true,
              onTap: () {},
              hintText: "عن ماذا تبحث؟",
              isShownSuffixIcon: const SizedBox(),
            ),
          ),
        ),

        SliverToBoxAdapter(child: SizedBox(height: 25.h)),

        SliverPadding(
          padding: EdgeInsets.all(16.w),
          sliver: SliverGrid(
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount:  4 ,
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
                        width: screenWidth >= 800 ? 180.w : null,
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
      ],
    );
  }
}
