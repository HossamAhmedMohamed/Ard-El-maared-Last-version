import 'package:ardualmuearid/config/widgets/custom_sliver_app_bar.dart';
import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_images.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/features/user_features/home/data/models/fake_categories_model.dart';
import 'package:ardualmuearid/features/user_features/home/presentation/widgets/search_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class PromoterCategories extends StatelessWidget {
  const PromoterCategories({super.key});

  List<FakeCategoriesModel> get categories => [
    FakeCategoriesModel(
        onTap: () {
        
      },
      title: "اللوحات التشكيلية",
      image: Assets.imagesShaperDrawer,
    ),
    FakeCategoriesModel(
        onTap: () {
        
      },
      title: "المنتجات الصينية",
      image: Assets.imagesChineseProducts,
    ),

    FakeCategoriesModel(
        onTap: () {
        
      },
      title: "الأجهزة الإلكترونية والمنزلية",
      image: Assets.imagesDevices,
    ),
    FakeCategoriesModel(
        onTap: () {
        
      },
      title: "المنتجات الصينية",
      image: Assets.imagesShaperDrawer,
    ),
    FakeCategoriesModel(
        onTap: () {
        
      },
      title: "اللوحات التشكيلية",
      image: Assets.imagesChineseProducts,
    ),
    FakeCategoriesModel(
        onTap: () {
        
      },
      title: "المنتجات الصينية",
      image: Assets.imagesShaperDrawer,
    ),
    FakeCategoriesModel(
        onTap: () {
        
      },
      title: "المنتجات الصينية",
      image: Assets.imagesChineseProducts,
    ),
    FakeCategoriesModel(
        onTap: () {
        
      },
      title: "اللوحات التشكيلية",
      image: Assets.imagesShaperDrawer,
    ),
    FakeCategoriesModel(
        onTap: () {
        
      },
      title: "المنتجات الصينية",
      image: Assets.imagesChineseProducts,
    ),
  ];
  @override
  Widget build(BuildContext context) {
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
              crossAxisCount: screenWidth >= 800 ? 4 : 3,
              childAspectRatio: (0.23.w / 0.26.h).clamp(0.5, 1),
              crossAxisSpacing: 0.w,
              mainAxisSpacing: 0.h,
            ),
            delegate: SliverChildBuilderDelegate((context, index) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Container(
                    width: screenWidth >= 800 ? 100.w : 73.w,
                    height: screenWidth >= 800 ? 100.h : 71.h,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      border: Border.all(
                        color: const Color(0xFFD1D1DB),
                        width: 1.w,
                      ),
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                    child: Center(
                      child: SvgPicture.asset(
                        categories[index].image,

                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  SizedBox(height: 8.h),
                  Center(
                    child: SizedBox(
                      width: screenWidth >= 800 ? 180.w : 120.w,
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
              );
            }, childCount: categories.length),
          ),
        ),
      ],
    );
  }
}