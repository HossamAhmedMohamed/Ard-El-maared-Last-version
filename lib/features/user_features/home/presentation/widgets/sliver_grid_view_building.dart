// import 'package:ardualmuearid/core/utils/app_images.dart';
// import 'package:ardualmuearid/features/user_features/home/data/models/fake_products_model/product_model.dart';
// import 'package:ardualmuearid/features/user_features/home/presentation/widgets/grid_item_building.dart';
// import 'package:ardualmuearid/routing/app_router.dart';

// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:go_router/go_router.dart';

// class SliverGridViewBuilding extends StatelessWidget {
//   const SliverGridViewBuilding({
//     super.key,
//     required this.screenWidth,
//     required this.screenHeight,
//   });

//   final double screenWidth;
//   final double screenHeight;

//   static List<FakeProductModel> products = [
//     FakeProductModel(
//       price: "100",
//       imageUrl: Assets.imagesPerfuiemOrange,
//       title: 'OUD ISPAHAN',
//       rating: '4.5',
//     ),
//     FakeProductModel(
//       price: "350",
//       imageUrl: Assets.imagesPerfuiemBlack,
//       title: 'OUD ISPAHAN',
//       rating: '4.5',
//     ),
//     FakeProductModel(
//       price: "100",
//       imageUrl: Assets.imagesPerfuiemOrange,
//       title: 'OUD ISPAHAN',
//       rating: '4.5',
//     ),
//     FakeProductModel(
//       price: "350",
//       imageUrl: Assets.imagesPerfuiemBlack,
//       title: 'OUD ISPAHAN',
//       rating: '4.5',
//     ),
//   ];
//   @override
//   Widget build(BuildContext context) {
//     return SliverGrid.builder(
//       gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//         crossAxisCount: screenWidth > 800 ? 3 : 2,
//         childAspectRatio:
//             // isLoadingMore
//             //     ? (0.23.w / 0.45.h).clamp(0.5, 1)
//             //     :
//             (0.22.w / 0.36.h).clamp(0.5, 1),
//         crossAxisSpacing: 15.w,
//         mainAxisSpacing: 10.h,
//       ),
//       itemBuilder: (context, index) {
//         final product = products[index];
//         return GestureDetector(
//           onTap: () {
//             GoRouter.of(context).push(AppRouter.productDetailsScreen);
//           },
//           child: GridItemBuilding(
//             averageRating: product.rating,
//             productId: "123",
//             currencyCode: "RS",
//             currencySymbol: "RS",
//             imageUrl: product.imageUrl,
//             //  product.images.isEmpty
//             //     ? ''
//             //     : product.images[0].thumbnail,
//             productName: product.title,
//             originalPrice: product.price,
//             outPrice: product.price,
        
//             onAddtoCartTap: () {
//               // context.read<AddCartCubit>().addToCart(
//               //   productId: product.id.toString(),
//               //   title: product.name,
//               //   price: product.prices.price,
//               //   image: product.images[0].thumbnail,
//               //   quantity: 1,
//               // );
//             }, onWishListTap: () {  }, isInWishList: false,
//           ),
//         );
//         // if (index < products.length) {
//         //   final product = products[index];
//         //   return GestureDetector(
//         //     onTap: () {},
//         //     child: GridItemBuilding(
//         //       reviewCount: product.reviewCount.toString(),
//         //       averageRating: product.averageRating,
//         //       productId: product.id.toString(),
//         //       currencyCode: product.prices.currencyCode,
//         //       currencySymbol: product.prices.currencySymbol,
//         //       imageUrl: product.images.isEmpty
//         //           ? ''
//         //           : product.images[0].thumbnail,
//         //       productName: product.name,
//         //       originalPrice: product.prices.price.toString(),
//         //       outPrice: product.prices.regularPrice,

//         //       onAddtoCartTap: () {
//         //           // context.read<AddCartCubit>().addToCart(
//         //         //   productId: product.id.toString(),
//         //         //   title: product.name,
//         //         //   price: product.prices.price,
//         //         //   image: product.images[0].thumbnail,
//         //         //   quantity: 1,
//         //         // );
//         //         },

//         //     ),
//         //   );
//         // }
//         //  else if (isLoadingMore) {
//         //   return const Skeletonizer(
//         //     enabled: true,
//         //     child: GridItemBuildingSkeleton(),
//         //   );
//         // }
//         // return const SizedBox();
//       },
//       itemCount: products.length,
//     );
//   }
// }
