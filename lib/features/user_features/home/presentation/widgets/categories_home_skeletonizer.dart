import 'package:ardualmuearid/core/utils/app_images.dart';
import 'package:ardualmuearid/features/user_features/home/data/models/fake_categories_model.dart';
import 'package:ardualmuearid/features/user_features/home/presentation/widgets/build_item_category.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:skeletonizer/skeletonizer.dart';

class CategoriesHomeSkeletonizer extends StatelessWidget {
  const CategoriesHomeSkeletonizer({super.key, required this.screenWidth});
  final double screenWidth;
  @override
  Widget build(BuildContext context) {
    List<FakeCategoriesModel> categories = [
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
