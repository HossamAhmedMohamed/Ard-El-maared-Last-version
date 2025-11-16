import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/features/user_features/cart/data/models/cart_models/cart_response_model.dart';
import 'package:ardualmuearid/features/user_features/cart/presentation/logic/cubit/cart_items_total_and_count_cubit/cart_items_total_and_count_cubit.dart';
import 'package:ardualmuearid/features/user_features/cart/presentation/logic/cubit/get_cart_items_cubit/get_cart_items_cubit.dart';
import 'package:ardualmuearid/features/user_features/cart/presentation/logic/cubit/remove_from_cart_cubit/remove_from_cart_cubit.dart';
import 'package:ardualmuearid/features/user_features/cart/presentation/widgets/cart_error_widget.dart';
import 'package:ardualmuearid/features/user_features/cart/presentation/widgets/cart_skeletonizer.dart';
import 'package:ardualmuearid/features/user_features/cart/presentation/widgets/custom_cart_product.dart';
import 'package:ardualmuearid/features/user_features/cart/presentation/widgets/custom_cart_sliver_appbar.dart';
import 'package:ardualmuearid/features/user_features/cart/presentation/widgets/empty_cart_screen.dart';
import 'package:ardualmuearid/routing/app_router.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:go_router/go_router.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  final GlobalKey<SliverAnimatedListState> _listKey =
      GlobalKey<SliverAnimatedListState>();
  List<CartResponseModel> localCartItems = [];
  @override
  void initState() {
    context.read<GetCartItemsCubit>().getCartItems();
    context.read<CartItemsTotalAndCountCubit>().getCartItemsTotalAndCount();
    super.initState();
  }

  Future<void> _removeItem(int index) async {
    if (index < 0 || index >= localCartItems.length) return;

    final removedItem = localCartItems[index];
    final originalIndex = index;

    setState(() {
      localCartItems.removeAt(index);
    });
    _listKey.currentState?.removeItem(
      index,
      (context, animation) => _buildRemovedItem(removedItem, animation),
      duration: const Duration(milliseconds: 400),
    );

    try {
      context.read<RemoveFromCartCubit>().removeFromCart(
        productId: removedItem.id!,
      );
    } catch (e) {
      setState(() {
        localCartItems.insert(originalIndex, removedItem);
      });
      _listKey.currentState?.insertItem(
        originalIndex,
        duration: const Duration(milliseconds: 400),
      );
    }
  }

  Widget _buildRemovedItem(
    CartResponseModel item,
    Animation<double> animation,
  ) {
    return SizeTransition(
      sizeFactor: animation,
      child: FadeTransition(
        opacity: animation,
        child: Padding(
          padding: EdgeInsets.only(bottom: 15.h),
          child: CustomCartProduct(
            screenWidth: MediaQuery.of(context).size.width,
            index: 0,
            cartItems: [item],
            onTapOnRemoveIcon: () {},
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: const Color(0xFFFAFAFA),
      body: BlocListener<RemoveFromCartCubit, RemoveFromCartState>(
        listener: (context, state) {
          if (state is RemoveFromCartSuccess) {
            context
                .read<CartItemsTotalAndCountCubit>()
                .getCartItemsTotalAndCount();
          }

          if (state is RemoveFromCartError) {
            Fluttertoast.showToast(
              gravity: ToastGravity.TOP,
              textColor: Colors.white,
              backgroundColor: Colors.red,
              msg: state.error.message,
              fontSize: 16.sp,
            );
          }
        },
        child: BlocConsumer<GetCartItemsCubit, GetCartItemsState>(
          listener: (context, state) {
            if (state is GetCartItemsSuccess) {
              setState(() {
                localCartItems = List.from(state.cartItems);
              });
            }
          },
          builder: (context, state) {
            if (state is GetCartItemsLoading && localCartItems.isEmpty) {
              CartSkeletonizer(screenWidth: screenWidth);
            }

            if (state is GetCartItemsError && localCartItems.isEmpty) {
              return CartErrorWidget(
                screenWidth: screenWidth,
                icon: state.error.icon ?? Icons.warning,
                message: state.error.message,
              );
            }

            if (state is GetCartItemsSuccess) {
              // final cartItems = state.cartItems;
              if (localCartItems.isEmpty) {
                return const EmptyCartScreen();
              }
              return Column(
                children: [
                  Expanded(
                    child: CustomScrollView(
                      slivers: [
                        const CustomCartSliverAppBar(),

                        SliverToBoxAdapter(child: SizedBox(height: 20.h)),

                        SliverAnimatedList(
                          key: _listKey,
                          initialItemCount: localCartItems.length,
                          itemBuilder: (context, index, animation) {
                            return FadeTransition(
                              opacity: animation,
                              child: Padding(
                                padding: EdgeInsets.only(bottom: 15.h),
                                child: CustomCartProduct(
                                  screenWidth: screenWidth,
                                  index: index,
                                  cartItems: localCartItems,
                                  onTapOnRemoveIcon: () => _removeItem(index),
                                ),
                              ),
                            );
                          },
                        ),

                        SliverToBoxAdapter(child: SizedBox(height: 20.h)),
                      ],
                    ),
                  ),

                  Align(
                    alignment: Alignment.bottomCenter,
                    child: Container(
                      color: const Color(0xFFFAFAFA),
                      child: Column(
                        children: [
                          Padding(
                            padding: EdgeInsets.symmetric(
                              horizontal: 35.w,
                              vertical: 12.h,
                            ),
                            child: const Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // Row(
                                //   mainAxisAlignment:
                                //       MainAxisAlignment.spaceBetween,
                                //   children: [
                                //     Text(
                                //       "اجمالي",
                                //       style: AppStyle.styleRegular14(context)
                                //           .copyWith(
                                //             fontWeight: FontWeight.w500,
                                //             color: const Color(0xFF484C52),
                                //           ),
                                //     ),

                                //     SizedBox(width: 10.w),

                                //     Text(
                                //       "90 ر.ق",
                                //       style: AppStyle.styleRegular14(context)
                                //           .copyWith(
                                //             fontWeight: FontWeight.w500,
                                //             color: const Color(0xFF484C52),
                                //           ),
                                //     ),
                                //   ],
                                // ),

                                // SizedBox(height: 14.h),

                                // Row(
                                //   mainAxisAlignment:
                                //       MainAxisAlignment.spaceBetween,
                                //   children: [
                                //     Text(
                                //       "التوصيل",
                                //       style: AppStyle.styleRegular14(context)
                                //           .copyWith(
                                //             fontWeight: FontWeight.w500,
                                //             color: const Color(0xFF484C52),
                                //           ),
                                //     ),

                                //     Text(
                                //       "10 ر.ق",
                                //       style: AppStyle.styleRegular14(context)
                                //           .copyWith(
                                //             fontWeight: FontWeight.w500,
                                //             color: const Color(0xFF484C52),
                                //           ),
                                //     ),
                                //   ],
                                // ),
                                // SizedBox(height: 10.h),

                                // Divider(
                                //   thickness: 1.w,
                                //   color: const Color(0xFFD9D9D9),
                                // ),

                                // Row(
                                //   mainAxisAlignment:
                                //       MainAxisAlignment.spaceBetween,
                                //   children: [
                                //     Text(
                                //       "اجمال الكل",
                                //       style: AppStyle.styleRegular14(context)
                                //           .copyWith(
                                //             fontWeight: FontWeight.w500,
                                //             color: const Color(0xFF484C52),
                                //           ),
                                //     ),

                                //     Text(
                                //       "100 ر.ق",
                                //       style: AppStyle.styleRegular14(context)
                                //           .copyWith(
                                //             fontWeight: FontWeight.w500,
                                //             color: const Color(0xFFB92123),
                                //           ),
                                //     ),
                                //   ],
                                // ),
                                // SizedBox(height: 25.h),

                                // Row(
                                //   mainAxisAlignment: MainAxisAlignment.center,
                                //   children: [
                                //     // Expanded(child: SizedBox()),
                                //     SvgPicture.asset(
                                //       Assets.imagesDeliveryCart,
                                //       width: 21.w,
                                //       height: 21.h,
                                //       fit: BoxFit.contain,
                                //     ),

                                //     SizedBox(width: 8.w),
                                //     Flexible(
                                //       child: Text(
                                //         maxLines: 2,
                                //         overflow: TextOverflow.ellipsis,
                                //         "تحصل عليه الثلاثاء 30 سبتمر",
                                //         style: AppStyle.styleRegular13(context)
                                //             .copyWith(
                                //               color: const Color(0xFF6C6C89),
                                //             ),
                                //       ),
                                //     ),

                                //     // Expanded(child: SizedBox()),
                                //   ],
                                // ),

                                // SizedBox(height: 18.h),
                              ],
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.only(
                              left: 15.w,
                              right: 15.w,
                              bottom: 20.h,
                            ),
                            child: Container(
                              width: double.infinity,
                              decoration: BoxDecoration(
                                gradient: const LinearGradient(
                                  colors: [
                                    Color(0xFF3546D7),
                                    Color(0xFF345A93),
                                  ],
                                ),
                                borderRadius: BorderRadius.circular(13.r),
                              ),
                              child: ElevatedButton(
                                onPressed: () {
                                  GoRouter.of(context).push(
                                    extra: localCartItems,
                                    AppRouter.checkoutScreen,
                                  );
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.transparent,
                                  shadowColor: Colors.transparent,
                                  padding: EdgeInsets.symmetric(
                                    vertical: 16.h,
                                    horizontal: 0,
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(13.r),
                                  ),
                                  elevation: 0,
                                ),
                                child: Padding(
                                  padding: EdgeInsets.symmetric(
                                    horizontal: 30.w,
                                  ),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        "المتابعة للدفع",
                                        style: AppStyle.styleRegular14(context)
                                            .copyWith(
                                              fontWeight: FontWeight.w700,
                                              color: Colors.white,
                                            ),
                                      ),
                                      // SizedBox(width: 130.w),
                                      BlocBuilder<
                                        CartItemsTotalAndCountCubit,
                                        CartItemsTotalAndCountState
                                      >(
                                        builder: (context, state) {
                                          String total = "";
                                          if (state
                                              is CartItemsTotalAndCountSuccess) {
                                            total = state
                                                .cartItemsTotalAndCount["total"]
                                                .toString();
                                          }
                                          return state
                                                  is CartItemsTotalAndCountLoading
                                              ? SizedBox(
                                                  width: 20.w,
                                                  height: 20.h,
                                                  child:
                                                      CircularProgressIndicator(
                                                        strokeWidth: 2.w,
                                                        color: Colors.white,
                                                      ),
                                                )
                                              : Text(
                                                  total,
                                                  style:
                                                      AppStyle.styleRegular14(
                                                        context,
                                                      ).copyWith(
                                                        fontWeight:
                                                            FontWeight.w700,
                                                        color: Colors.white,
                                                      ),
                                                );
                                        },
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              );
            }
            return CartSkeletonizer(screenWidth: screenWidth);
          },
        ),
      ),
    );
  }
}
