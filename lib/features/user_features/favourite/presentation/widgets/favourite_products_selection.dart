import 'package:ardualmuearid/features/user_features/favourite/data/models/wishlist_response_model.dart';
import 'package:ardualmuearid/features/user_features/favourite/presentation/logic/cubit/get_wish_list_cubit/get_wish_list_cubit.dart';
import 'package:ardualmuearid/features/user_features/favourite/presentation/logic/cubit/remove_from_wish_list_cubit/remove_from_wish_list_cubit.dart';
import 'package:ardualmuearid/features/user_features/favourite/presentation/widgets/empty_favourite_screen.dart';
import 'package:ardualmuearid/features/user_features/favourite/presentation/widgets/platform_skeletonizer_widget.dart';
import 'package:ardualmuearid/features/user_features/favourite/presentation/widgets/wish_list_custom_product_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class FavouriteProductsSelection extends StatefulWidget {
  const FavouriteProductsSelection({super.key});

  @override
  State<FavouriteProductsSelection> createState() =>
      _FavouriteProductsSelectionState();
}

class _FavouriteProductsSelectionState
    extends State<FavouriteProductsSelection> {
  @override
  void initState() {
    context.read<GetWishListCubit>().getWishList(type: "PRODUCT");
    super.initState();
  }

  List<WishListResponseModel> localWishListItems = [];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      child: BlocConsumer<GetWishListCubit, GetWishListState>(
        listener: (context, state) {
          if (state is GetWishListSuccess) {
            setState(() {
              localWishListItems = List.from(state.wishListItems);
            });
          }
        },
        builder: (context, state) {
          if (state is GetWishListLoading) {
            return const PlatformOrProducSkeletonizerWidget();
          }

          if (state is GetWishListSuccess) {
            if (localWishListItems.isEmpty) {
              return const EmptyFavouriteScreen(isPlatform: false);
            }
            return AnimatedSwitcher(
              duration: const Duration(milliseconds: 400),
              transitionBuilder: (child, animation) {
                return FadeTransition(
                  opacity: animation,
                  child: SizeTransition(
                    sizeFactor: animation,
                    axisAlignment: 0.0,
                    child: child,
                  ),
                );
              },
              child: Column(
                // key: ValueKey(localWishListItems.length),
                children: List.generate(localWishListItems.length, (index) {
                  return Padding(
                    padding: EdgeInsets.only(bottom: 25.h),
                    child: WishListCustomProductItem(
                      index: index,
                      wishListItems: localWishListItems,
                      onTapOnIcon: () {
                        context
                            .read<RemoveFromWishListCubit>()
                            .removeFromWishList(
                              id: localWishListItems[index].productId,
                              type: "product",
                            );
                        setState(() {
                          localWishListItems.removeAt(index);
                        });
                      },
                    ),
                  );
                }),
              ),
            );
          }

          if (state is GetWishListError) {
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
                      context.read<GetWishListCubit>().getWishList(
                        type: "PRODUCT",
                      );
                    },
                    child: Text('Retry', style: TextStyle(fontSize: 16.sp)),
                  ),
                ],
              ),
            );
          }
          return const SizedBox();
        },
      ),
    );
  }
}
