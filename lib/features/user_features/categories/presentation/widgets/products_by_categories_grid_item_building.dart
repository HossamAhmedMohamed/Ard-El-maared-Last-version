import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_images.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/features/user_features/cart/presentation/logic/cubit/add_to_cart_cubit/add_to_cart_cubit.dart';
import 'package:ardualmuearid/features/user_features/cart/presentation/logic/cubit/get_cart_items_cubit/get_cart_items_cubit.dart';
import 'package:ardualmuearid/features/user_features/home/presentation/logic/cubit/add_or_remove_or_check_wish_list_cubit/add_or_remove_from_wishlist_cubit.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:skeletonizer/skeletonizer.dart';

class ProductsByCategoriesGridItemBuilding extends StatelessWidget {
  final String imageUrl;
  final String productName;
  final String originalPrice;
  final String averageRating;
  final num reviewCount;
  final String outPrice;
  final String productId;
  final VoidCallback onAddtoCartTap;
  final VoidCallback onWishListTap;
  final String currencyCode;
  final String currencySymbol;
  final bool isInWishList;
  const ProductsByCategoriesGridItemBuilding({
    super.key,
    required this.imageUrl,
    required this.productName,
    required this.originalPrice,
    required this.onAddtoCartTap,
    required this.onWishListTap,
    required this.averageRating,
    required this.outPrice,
    required this.productId,
    required this.currencyCode,
    required this.currencySymbol,
    required this.isInWishList,
    required this.reviewCount,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Product image and discount badge
        Container(
          decoration: BoxDecoration(
            color: Colors.transparent,
            borderRadius: BorderRadius.circular(8.r),
            border: Border.all(color: const Color(0xFFDEDEDE), width: 1.w),
          ),
          child: AspectRatio(
            aspectRatio: 1.0,
            child: Stack(
              children: [
                CachedNetworkImage(
                  fit: BoxFit.cover,
                  imageUrl: imageUrl,
                  imageBuilder: (context, imageProvider) => Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8.0),
                      image: DecorationImage(
                        image: imageProvider,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  placeholder: (context, url) => Skeletonizer(
                    enabled: true,
                    child: AspectRatio(
                      aspectRatio: 1.0,
                      child: Image.asset(
                        Assets.imagesPerfuiemOrange,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  errorWidget: (context, url, error) =>
                      const Center(child: Icon(Icons.error)),
                ),

                Positioned(
                  left: 10.w,
                  top: 8.h,
                  child:
                      BlocBuilder<
                        AddOrRemoveFromWishlistCubit,
                        AddOrRemoveFromWishlistState
                      >(
                        builder: (context, state) {
                          bool isInWishlist = false;

                          if (state is CheckIsInWishListLoaded) {
                            isInWishlist = state.isInWishlist;
                          } else if (state is AddToWishlistLoaded) {
                            isInWishlist = true;
                          } else if (state is RemoveFromWishlistLoaded) {
                            isInWishlist = false;
                          }
                          return InkWell(
                            onTap: () {
                              if (isInWishlist) {
                                context
                                    .read<AddOrRemoveFromWishlistCubit>()
                                    .removeFromWishList(productId, "product");
                              } else {
                                context
                                    .read<AddOrRemoveFromWishlistCubit>()
                                    .addToWishList(productId, "product");
                              }
                            },
                            child: Container(
                              width: 31.w,
                              height: 31.h,
                              padding: EdgeInsets.all(3.r),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: const Color(0xFFD1D1DB),
                                  width: 1.w,
                                ),
                              ),
                              child: Center(
                                child: SvgPicture.asset(
                                  isInWishlist
                                      ? Assets.imagesNewwwActiveHeart
                                      : Assets.imagesNewwwInactiveHeart,
                                  width: 20.w,
                                  height: 20.h,
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                ),

                Positioned(
                  left: 10.w,
                  bottom: 12.h,
                  child: BlocConsumer<AddToCartCubit, AddToCartState>(
                    listener: (context, state) {
                      if (state is AddToCartSuccess &&
                          state.productId == productId) {
                        context.read<GetCartItemsCubit>().getCartItems();
                        Fluttertoast.showToast(
                          gravity: ToastGravity.TOP,
                          backgroundColor: AppColors.accentBlue,
                          textColor: Colors.white,
                          fontSize: 16.sp,
                          msg: "تمت اضافة المنتج للسلة",
                        );
                      }
                    },
                    builder: (context, state) {
                      if (state is AddToCartSuccess &&
                          state.productId == productId) {
                        return GestureDetector(
                              onTap: () {
                                context.read<AddToCartCubit>().addToCart(
                                  productId: productId,
                                  quantity: 1,
                                );
                              },
                              child: Container(
                                padding: EdgeInsets.all(6.r),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  shape: BoxShape.circle,
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.grey.withAlpha(70),
                                      spreadRadius: 1,
                                      blurRadius: 1,
                                      offset: Offset(0, 2.h),
                                    ),
                                  ],
                                ),
                                child: SvgPicture.asset(
                                  Assets.imagesAddToCart,
                                  width: 30.w,
                                  height: 30.h,
                                  fit: BoxFit.cover,
                                ),
                              ),
                            )
                            .animate()
                            .shake(hz: 4, rotation: 0.1, duration: 300.ms)
                            .then(delay: 100.ms)
                            .slideY(
                              begin: -0.3,
                              duration: 400.ms,
                              curve: Curves.bounceOut,
                            );
                      }
                      return GestureDetector(
                        onTap: () async {
                          await context.read<AddToCartCubit>().addToCart(
                            productId: productId,
                            quantity: 1,
                          );

                          context.read<GetCartItemsCubit>().getCartItems();
                        },
                        child: Container(
                          padding: EdgeInsets.all(6.r),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: Colors.grey.withAlpha(70),
                                spreadRadius: 1,
                                blurRadius: 1,
                                offset: Offset(0, 2.h),
                              ),
                            ],
                          ),
                          child: SvgPicture.asset(
                            Assets.imagesAddToCart,
                            width: 30.w,
                            height: 30.h,
                            fit: BoxFit.cover,
                          ),
                        ),
                      );
                    },
                  ),
                ),

                // Positioned(
                //   right: 10.w,
                //   top: 12.h,
                //   child: Container(
                //     padding: EdgeInsets.symmetric(
                //       horizontal: 10.w,
                //       vertical: 4.h,
                //     ),
                //     decoration: BoxDecoration(
                //       color: const Color(0xFF1851D5),

                //       borderRadius: BorderRadius.circular(8.r),
                //     ),
                //     child: Text(
                //       "New",
                //       style: AppStyle.styleBold12(
                //         context,
                //       ).copyWith(color: Colors.white),
                //     ),
                //   ),
                // ),
              ],
            ),
          ),
        ),

        // Product details
        Expanded(
          child: Padding(
            padding: EdgeInsets.all(8.r),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Product name
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            productName,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: AppStyle.styleRegular14(context).copyWith(
                              color: const Color(0xFF3F3D56),
                              fontWeight: FontWeight.w500,
                            ),
                            // textDirection: TextDirection.ltr,
                          ),

                          SizedBox(height: 6.h),

                          // Price information
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Text(
                                        currencyCode,
                                        style: AppStyle.styleRegular16(context)
                                            .copyWith(
                                              fontFamily: "Almarai",
                                              color: AppColors.accentBlue,
                                              fontWeight: FontWeight.w400,
                                            ),
                                      ),
                                      SizedBox(width: 5.w),
                                      Text(
                                        originalPrice,
                                        style: AppStyle.styleRegular16(context)
                                            .copyWith(
                                              fontFamily: "Almarai",
                                              color: AppColors.accentBlue,
                                              fontWeight: FontWeight.w700,
                                            ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ],
                          ),

                          // SizedBox(height: 6.h),
                        ],
                      ),
                    ),

                    // GestureDetector(
                    //   onTap: () {
                    //     // GoRouter.of(
                    //     //   context,
                    //     // ).push(AppRouter.productDetails, extra: productId);
                    //   },
                    //   child: SvgPicture.asset(
                    //     Assets.imagesAddToCart,
                    //     width: 30.w,
                    //     height: 30.h,
                    //     fit: BoxFit.cover,
                    //   ),
                    // ),
                  ],
                ),

                SizedBox(height: 6.h),

                // const Row(
                //   children: [
                //     Expanded(
                //       child: Divider(color: Color(0xFFDEDEDE), thickness: 1),
                //     ),
                //   ],
                // ),
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 10.w,
                    vertical: 4.h,
                  ),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(6.r),
                    color: const Color(0xFFFFF4DD),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        averageRating,
                        style: AppStyle.styleRegular14(context).copyWith(
                          fontFamily: "Almarai",
                          color: const Color(0xFF484C52),
                        ),
                      ),
                      SizedBox(width: 2.w),
                      Icon(Icons.star, color: Colors.amber, size: 17.sp),

                      SizedBox(width: 4.w),
                      Text(
                        "$reviewCount",
                        style: AppStyle.styleRegular12(context).copyWith(
                          fontFamily: "Almarai",
                          color: const Color(0xFF6C6C89),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
