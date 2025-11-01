import 'package:ardualmuearid/core/utils/app_images.dart';
import 'package:ardualmuearid/features/user_features/categories/presentation/widgets/real_estate_grid_item_building.dart';
import 'package:ardualmuearid/features/user_features/home/data/models/fake_products_model/product_model.dart';
import 'package:ardualmuearid/routing/app_router.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class AdvertisementsEstates extends StatelessWidget {
  const AdvertisementsEstates({
    super.key,
    required this.screenWidth,
    required this.screenHeight,
  });
  final double screenWidth;
  final double screenHeight;
  static List<FakeProductModel> products = [
    FakeProductModel(
      price: "100",
      imageUrl: Assets.imagesEstate1,
      title: 'للبيع بيت في صباح السالم 300 متر زاويه داخليه',
      rating: '4.5',
    ),
    FakeProductModel(
      price: "350",
      imageUrl: Assets.imagesEstate2,
      title: 'بيت سكني للبيع في العاصمة, كيفان, قطعة 4',
      rating: '4.5',
    ),
    FakeProductModel(
      price: "100",
      imageUrl: Assets.imagesEstate1,
      title: 'للبيع بيت في صباح السالم 300 متر زاويه داخليه',
      rating: '4.5',
    ),
    FakeProductModel(
      price: "350",
      imageUrl: Assets.imagesEstate2,
      title: 'بيت سكني للبيع في العاصمة, كيفان, قطعة 4',
      rating: '4.5',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    // double childAspectRatio = screenWidth >= 1000
    //     ? (0.23.w / 0.3.h).clamp(0.5, 1)
    //     : screenWidth >= 480 && screenWidth < 1000 ?  (0.23.w / 0.3.h).clamp(0.5, 1): (0.23.w / 0.35.h).clamp(0.5, 1);
    double itemWidth = screenWidth > 800
        ? (screenWidth / 3) - 30.w
        : (screenWidth / 2) + 10.w;
    double itemHeight = screenWidth >= 1000
        ? 350.h
        : screenWidth >= 480 && screenWidth < 650
        ? 300.h
        : screenWidth >= 650 && screenWidth < 1000
        ? 330.h
        : 260.h;
    // itemWidth / childAspectRatio;

    return SliverToBoxAdapter(
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: SizedBox(
          height: itemHeight,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: List.generate(products.length, (index) {
              final product = products[index];
              return Padding(
                padding: EdgeInsets.only(
                  right: 15.w,
                  left: index == products.length - 1 ? 15.w : 0,
                ),
                child: GestureDetector(
                  onTap: () {
                    GoRouter.of(context).push(AppRouter.realEstateDetailsScreen);
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(15.r),
                    ),
                    height: itemHeight,
                    width: itemWidth,
                    child: RealEstateGridItemBuilding(
                      averageRating: product.rating,
                      productId: "123",
                      currencyCode: "RS",
                      currencySymbol: "RS",
                      imageUrl: product.imageUrl,
                      productName: product.title,
                      originalPrice: product.price,
                      outPrice: product.price,
                      onAddtoCartTap: () {
                        // context.read<AddCartCubit>().addToCart(
                        //   productId: product.id.toString(),
                        //   title: product.name,
                        //   price: product.prices.price,
                        //   image: product.images[0].thumbnail,
                        //   quantity: 1,
                        // );
                      },
                      onWishListTap: () {},
                      isInWishList: false,
                    ),
                  ),
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}
