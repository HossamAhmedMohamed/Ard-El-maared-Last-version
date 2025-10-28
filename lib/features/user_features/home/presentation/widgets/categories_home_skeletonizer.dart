import 'package:ardualmuearid/core/utils/app_images.dart';
import 'package:ardualmuearid/features/user_features/home/data/models/categories_model.dart';
import 'package:ardualmuearid/features/user_features/home/presentation/widgets/build_item_category.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:skeletonizer/skeletonizer.dart';

class CategoriesHomeSkeletonizer extends StatelessWidget {
  const CategoriesHomeSkeletonizer({super.key, required this.screenWidth});
  final double screenWidth;
  @override
  Widget build(BuildContext context) {
    List<CategoriesModel> categories = [
      CategoriesModel(
        onTap: () {},
        title: "عقارات",
        image: Assets.imagesRealEstates,
      ),
      CategoriesModel(
        onTap: () {},
        title: "المنتجات الصينية",
        image: Assets.imagesChineseCategoriesss,
      ),
      CategoriesModel(
        onTap: () {},
        title: "المجوهرات",
        image: Assets.imagesJewels,
      ),
      CategoriesModel(
        onTap: () {},
        title: "اللوحات التشكيلية",
        image: Assets.imagesDrawingShapesCategories,
      ),
      CategoriesModel(
        onTap: () {},
        title: "كاتب وكتاب",
        image: Assets.imagesBooks,
      ),
      CategoriesModel(
        onTap: () {},
        title: "الكترونيات",
        image: Assets.imagesDevicesCategoriesss,
      ),
      CategoriesModel(
        onTap: () {},
        title: "منصات اون لاين",
        image: Assets.imagesOnlinePlatforms,
      ),
      CategoriesModel(
        onTap: () {},
        title: "مستحضرات تجميل",
        image: Assets.imagesBeautifullAccessories,
      ),
      CategoriesModel(
        onTap: () {},
        title: "المشاهير",
        image: Assets.imagesPromotersCategoriesss,
      ),
      CategoriesModel(
        onTap: () {},
        title: "الماركات",
        image: Assets.imagesBrands,
      ),
    ];
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      physics: const BouncingScrollPhysics(),
      child: Skeletonizer(
        enabled: true,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: () {
            final int halfLength = (categories.length / 2).ceil();
            final List<dynamic> firstRow = categories.sublist(0, halfLength);
            final List<dynamic> secondRow = categories.sublist(
              halfLength,
              categories.length,
            );
              
            return List.generate(halfLength, (index) {
              return Padding(
                padding: EdgeInsets.only(
                  right: index == 0 ? 20.w : 15.w,
                  left: index == halfLength - 1 ? 20.w : 0,
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (index < firstRow.length)
                      buildSkeletonItem(firstRow[index], context, screenWidth),
              
                    SizedBox(height: 30.h),
              
                    if (index < secondRow.length)
                      buildSkeletonItem(secondRow[index], context, screenWidth),
                  ],
                ),
              );
            });
          }(),
        ),
      ),
    );
  }
}
