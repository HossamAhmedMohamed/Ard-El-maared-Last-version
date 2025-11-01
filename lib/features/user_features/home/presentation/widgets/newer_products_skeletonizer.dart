import 'package:ardualmuearid/core/utils/app_images.dart';
import 'package:ardualmuearid/features/user_features/home/presentation/widgets/grid_item_skeletonizer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:skeletonizer/skeletonizer.dart';

class NewerProductsSkeletonizer extends StatelessWidget {
  const NewerProductsSkeletonizer({
    super.key,
    required this.screenWidth,
    required this.screenHeight,
  });
  final double screenWidth;
  final double screenHeight;
   

  @override
  Widget build(BuildContext context) {
    double childAspectRatio = (0.22.w / 0.36.h).clamp(0.5, 1);
    double itemWidth = screenWidth > 800
        ? (screenWidth / 3) - 30.w
        : (screenWidth / 2) - 30.w;
    double itemHeight = itemWidth / childAspectRatio;

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: SizedBox(
        height: itemHeight,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: List.generate(5, (index) {
           
            return Skeletonizer(
              enabled: true,
              child: Padding(
                padding: EdgeInsets.only(
                  right: 15.w,
                  left: index == 5 - 1 ? 15.w : 0,
                ),
                child: GestureDetector(
                  onTap: () {},
                  child: SizedBox(
                    height: itemHeight,
                    width: itemWidth,
                    child: GridItemSkeletonizer(
                      averageRating: "4.5",
                      productId: "123",
                      currencyCode: "RS",
                      currencySymbol: "RS",
                      imageUrl: Assets.imagesPerfuiemOrange,
                      productName: "hhhhhhhhhhhh",
                      originalPrice: "250",
                      outPrice: "300",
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
              ),
            );
          }),
        ),
      ),
    );
  }
}
