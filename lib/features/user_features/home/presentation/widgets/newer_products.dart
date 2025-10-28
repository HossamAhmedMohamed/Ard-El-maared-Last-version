import 'package:ardualmuearid/core/utils/app_images.dart';
import 'package:ardualmuearid/features/user_features/home/data/models/products_model/product_model.dart';
import 'package:ardualmuearid/features/user_features/home/presentation/widgets/grid_item_building.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class NewerProducts extends StatelessWidget {
  const NewerProducts({
    super.key,
    required this.screenWidth,
    required this.screenHeight,
  });
  final double screenWidth;
  final double screenHeight;
  static List<ProductModel> products = [
    ProductModel(
      price: "100",
      imageUrl: Assets.imagesPerfuiemOrange,
      title: 'OUD ISPAHAN',
      rating: '4.5',
    ),
    ProductModel(
      price: "350",
      imageUrl: Assets.imagesPerfuiemBlack,
      title: 'OUD ISPAHAN',
      rating: '4.5',
    ),
    ProductModel(
      price: "100",
      imageUrl: Assets.imagesPerfuiemOrange,
      title: 'OUD ISPAHAN',
      rating: '4.5',
    ),
    ProductModel(
      price: "350",
      imageUrl: Assets.imagesPerfuiemBlack,
      title: 'OUD ISPAHAN',
      rating: '4.5',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    double childAspectRatio = (0.22.w / 0.36.h).clamp(0.5, 1);
    double itemWidth = screenWidth > 800
        ? (screenWidth / 3) - 30.w
        : (screenWidth / 2) - 30.w;
    double itemHeight = itemWidth / childAspectRatio;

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
                  onTap: () {},
                  child: SizedBox(
                    height: itemHeight,
                    width: itemWidth,
                    child: GridItemBuilding(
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
