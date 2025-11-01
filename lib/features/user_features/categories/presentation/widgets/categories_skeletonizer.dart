import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_images.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/features/user_features/home/data/models/fake_categories_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:skeletonizer/skeletonizer.dart';

class CategoriesSkeletonizer extends StatelessWidget {
  const CategoriesSkeletonizer({super.key, required this.screenWidth});

  final double screenWidth;
  static List<FakeCategoriesModel> categories = [
    FakeCategoriesModel(
      onTap: () {},
      title: "عقارات",
      image: Assets.imagesRealEstates,
    ),
    FakeCategoriesModel(
      onTap: () {},
      title: "المنتجات الصينية",
      image: Assets.imagesChineseCategoriesss,
    ),
    FakeCategoriesModel(
      onTap: () {},
      title: "المجوهرات",
      image: Assets.imagesJewels,
    ),
    FakeCategoriesModel(
      onTap: () {},
      title: "اللوحات التشكيلية",
      image: Assets.imagesDrawingShapesCategories,
    ),
    FakeCategoriesModel(
      onTap: () {},
      title: "كاتب وكتاب",
      image: Assets.imagesBooks,
    ),
    FakeCategoriesModel(
      onTap: () {},
      title: "الكترونيات",
      image: Assets.imagesDevicesCategoriesss,
    ),
    FakeCategoriesModel(
      onTap: () {},
      title: "منصات اون لاين",
      image: Assets.imagesOnlinePlatforms,
    ),
    FakeCategoriesModel(
      onTap: () {},
      title: "مستحضرات تجميل",
      image: Assets.imagesBeautifullAccessories,
    ),
    FakeCategoriesModel(
      onTap: () {},
      title: "المشاهير",
      image: Assets.imagesPromotersCategoriesss,
    ),
    FakeCategoriesModel(
      onTap: () {},
      title: "الماركات",
      image: Assets.imagesBrands,
    ),
  ];
  @override
  Widget build(BuildContext context) {
    return SliverPadding(
      padding: EdgeInsets.all(16.w),
      sliver: SliverGrid(
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 4,
          childAspectRatio: screenWidth >= 480
              ? (0.23.w / 0.3.h).clamp(0.5, 1)
              : (0.23.w / 0.36.h).clamp(0.5, 1),
          crossAxisSpacing: 0.w,
          mainAxisSpacing: 0.h,
        ),
        delegate: SliverChildBuilderDelegate((context, index) {
          return Skeletonizer(
            enabled: true,
            child: GestureDetector(
              onTap: categories[index].onTap,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SizedBox(
                    width: screenWidth >= 800 ? 150.w : 73.w,
                    height: screenWidth >= 800 ? 150.h : 71.h,
                   
                    child: Center(
                      child: Image.asset(
                       Assets.imagesChineseCategoriesss,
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
            ),
          );
        }, childCount: categories.length),
      ),
    );
  }
}
