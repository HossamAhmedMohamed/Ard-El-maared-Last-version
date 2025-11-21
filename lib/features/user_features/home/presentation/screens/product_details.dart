import 'package:ardualmuearid/config/widgets/custom_cached_network_image.dart';
import 'package:ardualmuearid/config/widgets/custom_elevated_button.dart';
import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_images.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/features/user_features/cart/presentation/logic/cubit/add_to_cart_cubit/add_to_cart_cubit.dart';
import 'package:ardualmuearid/features/user_features/cart/presentation/logic/cubit/get_cart_items_cubit/get_cart_items_cubit.dart';
import 'package:ardualmuearid/features/user_features/cart/presentation/logic/cubit/remove_from_cart_cubit/remove_from_cart_cubit.dart';
import 'package:ardualmuearid/features/user_features/favourite/presentation/logic/cubit/get_wish_list_cubit/get_wish_list_cubit.dart';
import 'package:ardualmuearid/features/user_features/home/data/models/products_response_model/sub_models/variations.dart';
import 'package:ardualmuearid/features/user_features/home/presentation/logic/cubit/add_or_remove_or_check_wish_list_cubit/add_or_remove_from_wishlist_cubit.dart';
import 'package:ardualmuearid/features/user_features/home/presentation/logic/cubit/product_by_id_cubit/product_by_id_cubit.dart';
import 'package:ardualmuearid/features/user_features/home/presentation/widgets/product_id_description.dart';
import 'package:ardualmuearid/features/user_features/home/presentation/widgets/product_id_info.dart';
import 'package:ardualmuearid/features/user_features/home/presentation/widgets/product_id_merchant_info.dart';
import 'package:ardualmuearid/features/user_features/home/presentation/widgets/product_id_ratings.dart';
import 'package:ardualmuearid/features/user_features/home/presentation/widgets/product_id_showing_variations_widget.dart';
import 'package:ardualmuearid/features/user_features/home/presentation/widgets/product_id_sliver_appbar.dart';
import 'package:ardualmuearid/features/user_features/home/presentation/widgets/product_id_widget_skeletonizer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fluttertoast/fluttertoast.dart';

class ProductDetailsScreen extends StatefulWidget {
  const ProductDetailsScreen({super.key, required this.productId});
  final String productId;
  @override
  State<ProductDetailsScreen> createState() => _ProductDetailsScreenState();
}

class _ProductDetailsScreenState extends State<ProductDetailsScreen> {
  final pageController = PageController();

  // final TextEditingController _reviewController = TextEditingController();

  int currentIndex = 0;
  int counter = 1;

  void _updateCounter(int value) {
    setState(() {
      counter = value;
    });
  }

  Variation? selectedColor;
  Variation? selectedSize;

  Widget _buildCounterButton(IconData icon, bool isPlus) {
    return Container(
      width: 25.w,
      height: 25.h,
      decoration: BoxDecoration(
        color: isPlus ? AppColors.accentBlue : Colors.white,
        borderRadius: BorderRadius.circular(50.r),
        border: Border.all(color: const Color(0xFF6C6C89), width: 0.5.w),
      ),
      child: Icon(
        icon,
        size: 14.sp,
        color: isPlus ? Colors.white : const Color(0xFF6C6C89),
      ),
    );
  }

  @override
  void initState() {
    context.read<ProductByIdCubit>().getProductById(widget.productId);
    context.read<AddOrRemoveFromWishlistCubit>().checkIsInWishList(
      widget.productId,
      "product",
    );
    super.initState();
  }

  @override
  void dispose() {
    pageController.dispose();
    // _reviewController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final List<String> variationIds = [
      if (selectedColor?.id != null) selectedColor!.id,
      if (selectedSize?.id != null) selectedSize!.id,
    ];
    final screenWidth = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: const Color(0xFFFAFAFA),
      resizeToAvoidBottomInset: false,
      body: CustomScrollView(
        slivers: [
          const ProductIdSliverAppBar(),

          SliverToBoxAdapter(child: SizedBox(height: 20.h)),

          SliverToBoxAdapter(
            child: BlocBuilder<ProductByIdCubit, ProductByIdState>(
              builder: (context, state) {
                if (state is ProductByIdLoading) {
                  return const ProductIdWidgetSkeletonizer();
                }

                if (state is ProductByIdLoaded) {
                  final prodct = state.productResponseModel;
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
                        height: 317.h,
                        width: double.infinity,

                        child: Stack(
                          children: [
                            if (selectedColor != null) ...[
                              Padding(
                                padding: EdgeInsets.symmetric(horizontal: 10.w),
                                child: CustomCachedNetworkImage(
                                  imageUrl: selectedColor?.image ?? '',
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ] else ...[
                              PageView.builder(
                                controller: pageController,
                                onPageChanged: (index) {
                                  setState(() {
                                    currentIndex = index;
                                  });
                                },
                                itemCount: prodct.galleryImages.length,
                                itemBuilder: (context, index) {
                                  return Padding(
                                    padding: EdgeInsets.symmetric(
                                      horizontal: 10.w,
                                    ),
                                    child: CustomCachedNetworkImage(
                                      imageUrl: prodct.galleryImages[index],
                                      fit: BoxFit.cover,
                                    ),
                                  );
                                },
                              ),
                            ],

                            Positioned(
                              left: 20.w,
                              top: 8.h,
                              child:
                                  BlocConsumer<
                                    AddOrRemoveFromWishlistCubit,
                                    AddOrRemoveFromWishlistState
                                  >(
                                    listener: (context, state) {
                                      if(state is AddToWishlistLoaded){
                                        context.read<GetWishListCubit>().getWishList(type: "PRODUCT");
                                      }
                                      if (state is RemoveFromCartCubit) {
                                        context.read<GetWishListCubit>().getWishList(type: "PRODUCT");
                                      }
                                    },
                                    builder: (context, state) {
                                      bool isInWishlist = false;

                                      if (state is CheckIsInWishListLoaded) {
                                        isInWishlist = state.isInWishlist;
                                      } else if (state is AddToWishlistLoaded) {
                                        isInWishlist = true;
                                      } else if (state
                                          is RemoveFromWishlistLoaded) {
                                        isInWishlist = false;
                                      }
                                      return InkWell(
                                        onTap: () {
                                          if (isInWishlist) {
                                            context
                                                .read<
                                                  AddOrRemoveFromWishlistCubit
                                                >()
                                                .removeFromWishList(
                                                  widget.productId,
                                                  "product",
                                                );
                                          } else {
                                            context
                                                .read<
                                                  AddOrRemoveFromWishlistCubit
                                                >()
                                                .addToWishList(
                                                  widget.productId,
                                                  "product",
                                                );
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
                                                  ? Assets
                                                        .imagesNewwwActiveHeart
                                                  : Assets
                                                        .imagesNewwwInactiveHeart,
                                              width: 20.w,
                                              height: 20.h,
                                            ),
                                          ),
                                        ),
                                      );
                                    },
                                  ),
                            ),
                          ],
                        ),
                      ),

                      SizedBox(height: 10.h),

                      selectedColor != null
                          ? const SizedBox()
                          : Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: List.generate(
                                prodct.galleryImages.length,
                                (index) => Container(
                                  margin: EdgeInsets.symmetric(horizontal: 2.w),
                                  width: currentIndex == index ? 26.w : 7.w,
                                  height: currentIndex == index ? 5.h : 7.h,
                                  decoration: BoxDecoration(
                                    color: currentIndex == index
                                        ? AppColors.accentBlue
                                        : const Color(0xFFD8D8D8),
                                    borderRadius: BorderRadius.circular(4.r),
                                  ),
                                ),
                              ),
                            ),

                      const SizedBox(height: 20),

                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 10.w),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            ProductIdInfo(
                              productName: prodct.nameAr,
                              discountPrice: prodct.discountedPrice,
                              originalPrice: prodct.price,
                              currency: "EGP",
                              avgRating: prodct.avgRating,
                              ratingCount: prodct.reviewCount.toString(),
                            ),

                            SizedBox(height: 20.h),

                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  "الكمية",
                                  style: AppStyle.styleRegular15(context)
                                      .copyWith(
                                        color: Colors.black,
                                        fontWeight: FontWeight.w500,
                                      ),
                                ),
                                Container(
                                  padding: EdgeInsets.symmetric(
                                    horizontal: 15.w,
                                    vertical: 10.h,
                                  ),
                                  decoration: ShapeDecoration(
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(10.r),
                                      side: BorderSide(
                                        color: const Color(0xFFDEDEDE),
                                        width: 0.84.w,
                                      ),
                                    ),
                                    color: Colors.white,
                                  ),
                                  child: Row(
                                    children: [
                                      GestureDetector(
                                        onTap: () {
                                          if (counter < 100) {
                                            _updateCounter(counter + 1);
                                          }
                                        },
                                        child: _buildCounterButton(
                                          Icons.add,
                                          true,
                                        ),
                                      ),
                                      Container(
                                        margin: EdgeInsets.symmetric(
                                          horizontal: 15.w,
                                        ),
                                        child: Center(
                                          child: Text(
                                            '$counter',
                                            style:
                                                AppStyle.styleRegular13(
                                                  context,
                                                ).copyWith(
                                                  fontFamily: "Inter",
                                                  color: AppColors.accentBlue,
                                                ),
                                          ),
                                        ),
                                      ),

                                      GestureDetector(
                                        onTap: () {
                                          if (counter > 1) {
                                            _updateCounter(counter - 1);
                                          }
                                        },
                                        child: _buildCounterButton(
                                          Icons.remove,
                                          false,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 20.h),

                            VariationsWidget(
                              variations: prodct.variations,
                              onColorSelected: (variation) {
                                setState(() {
                                  selectedColor = variation;
                                });
                              },
                              onSizeSelected: (variation) {
                                setState(() {
                                  selectedSize = variation;
                                });
                              },
                            ),

                            // SizedBox(height: 20.h),
                            const Row(
                              children: [
                                Expanded(
                                  child: Divider(
                                    color: Color(0xFFDEDEDE),
                                    thickness: 1,
                                  ),
                                ),
                              ],
                            ),

                            const SizedBox(height: 20),

                            ProductIdDescription(
                              productDescription: prodct.descriptionAr,
                            ),

                            SizedBox(height: 20.h),

                            // const ProductIdMerchantInfo(),

                            // SizedBox(height: 20.h),

                            ProductIdRatings(screenWidth: screenWidth),

                            SizedBox(height: 20.h),
                            BlocConsumer<AddToCartCubit, AddToCartState>(
                              listener: (context, state) {
                                if (state is AddToCartSuccess &&
                                    state.productId == widget.productId) {
                                  context
                                      .read<GetCartItemsCubit>()
                                      .getCartItems();
                                  Fluttertoast.showToast(
                                    gravity: ToastGravity.TOP,
                                    backgroundColor: AppColors.accentBlue,
                                    textColor: Colors.white,
                                    fontSize: 16.sp,
                                    msg: "تمت اضافة المنتج للسلة",
                                  );
                                }

                                if (state is AddToCartError) {
                                  Fluttertoast.showToast(
                                    gravity: ToastGravity.TOP,
                                    textColor: Colors.white,
                                    backgroundColor: Colors.red,
                                    msg: state.error.message,
                                    fontSize: 16.sp,
                                  );
                                }
                              },
                              builder: (context, state) {
                                if (state is AddToCartSuccess &&
                                    state.productId == widget.productId) {
                                  return SizedBox(
                                    width: double.infinity,
                                    child: CustomElevatedButton(
                                      verticalPadding: 15.h,
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Text(
                                            'أضف للعربة',
                                            style:
                                                AppStyle.styleSemiBold16(
                                                  context,
                                                ).copyWith(
                                                  fontWeight: FontWeight.w600,
                                                  color: Colors.white,
                                                ),
                                          ),

                                          SizedBox(width: 8.w),

                                          SvgPicture.asset(
                                                Assets.imagesShoppingCartWhite,
                                                width: 22.w,
                                                height: 22.h,
                                              )
                                              .animate()
                                              .shake(
                                                hz: 4,
                                                rotation: 0.1,
                                                duration: 300.ms,
                                              )
                                              .then(delay: 100.ms)
                                              .slideY(
                                                begin: -0.3,
                                                duration: 400.ms,
                                                curve: Curves.bounceOut,
                                              ),
                                        ],
                                      ),
                                      onPressed: () {
                                        if (variationIds.isNotEmpty) {
                                          context
                                              .read<AddToCartCubit>()
                                              .addToCart(
                                                productId: widget.productId,
                                                quantity: counter,
                                                variationsId: variationIds,
                                              );
                                        } else {
                                          context
                                              .read<AddToCartCubit>()
                                              .addToCart(
                                                productId: widget.productId,
                                                quantity: counter,
                                              );
                                        }
                                      },
                                    ),
                                  );
                                }
                                return SizedBox(
                                  width: double.infinity,
                                  child: CustomElevatedButton(
                                    verticalPadding: 15.h,
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Text(
                                          'أضف للعربة',
                                          style:
                                              AppStyle.styleSemiBold16(
                                                context,
                                              ).copyWith(
                                                fontWeight: FontWeight.w600,
                                                color: Colors.white,
                                              ),
                                        ),

                                        SizedBox(width: 8.w),

                                        SvgPicture.asset(
                                          Assets.imagesShoppingCartWhite,
                                          width: 22.w,
                                          height: 22.h,
                                        ),
                                      ],
                                    ),
                                    onPressed: () {
                                      if (variationIds.isNotEmpty) {
                                        context
                                            .read<AddToCartCubit>()
                                            .addToCart(
                                              productId: widget.productId,
                                              quantity: counter,
                                              variationsId: variationIds,
                                            );
                                      } else {
                                        context
                                            .read<AddToCartCubit>()
                                            .addToCart(
                                              productId: widget.productId,
                                              quantity: counter,
                                            );
                                      }
                                    },
                                  ),
                                );
                              },
                            ),
                          ],
                        ),
                      ),

                      SizedBox(height: 20.h),
                    ],
                  );
                }
                if (state is ProductByIdError) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Icon(state.error.icon, color: Colors.red, size: 50),

                        SizedBox(height: 20.h),
                        Text(
                          state.error.message,
                          style: TextStyle(fontSize: 16.sp, color: Colors.red),
                          textAlign: TextAlign.center,
                        ),

                        SizedBox(height: 10.h),

                        ElevatedButton(
                          onPressed: () {
                            context.read<ProductByIdCubit>().getProductById(
                              widget.productId,
                            );
                          },
                          child: Text(
                            'Retry',
                            style: TextStyle(fontSize: 16.sp),
                          ),
                        ),
                      ],
                    ),
                  );
                }

                return const SizedBox();
              },
            ),
          ),

          SliverToBoxAdapter(
            child: SizedBox(height: MediaQuery.of(context).viewInsets.bottom),
          ),
        ],
      ),
    );
  }
}
