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
  // إضافة GlobalKey للـ AnimatedList
  final GlobalKey<SliverAnimatedListState> _listKey = GlobalKey<SliverAnimatedListState>();
  List<WishListResponseModel> localWishListItems = [];

  @override
  void initState() {
    context.read<GetWishListCubit>().getWishList(type: "PRODUCT");
    super.initState();
  }

  // Function للحذف مع Animation
  Future<void> _removeItem(int index) async {
    if (index < 0 || index >= localWishListItems.length) return;

    final removedItem = localWishListItems[index];
    final originalIndex = index;

    // حذف العنصر من الـ list
    setState(() {
      localWishListItems.removeAt(index);
    });

    // تطبيق الـ animation
    _listKey.currentState?.removeItem(
      index,
      (context, animation) => _buildRemovedItem(removedItem, animation),
      duration: const Duration(milliseconds: 400),
    );

    // استدعاء API للحذف من الـ backend
    try {
      context.read<RemoveFromWishListCubit>().removeFromWishList(
        id: removedItem.productId,
        type: "product",
      );
    } catch (e) {
      // في حالة حصول خطأ، نرجع العنصر
      setState(() {
        localWishListItems.insert(originalIndex, removedItem);
      });
      _listKey.currentState?.insertItem(
        originalIndex,
        duration: const Duration(milliseconds: 400),
      );
    }
  }

  Widget _buildRemovedItem(
    WishListResponseModel item,
    Animation<double> animation,
  ) {
    return SizeTransition(
      sizeFactor: animation,
      child: FadeTransition(
        opacity: animation,
        child: Padding(
          padding: EdgeInsets.only(bottom: 25.h),
          child: WishListCustomProductItem(
            item: item,
            onTapOnIcon: () {},
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<GetWishListCubit, GetWishListState>(
      listener: (context, state) {
        if (state is GetWishListSuccess) {
          setState(() {
            localWishListItems = List.from(state.wishListItems);
          });
        }
      },
      builder: (context, state) {
        if (state is GetWishListLoading) {
          return const SliverToBoxAdapter(
            child: PlatformOrProducSkeletonizerWidget(),
          );
        }

        if (state is GetWishListSuccess) {
          if (localWishListItems.isEmpty) {
            return const SliverToBoxAdapter(
              child: EmptyFavouriteScreen(isPlatform: false),
            );
          }

          return SliverPadding(
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            sliver: SliverAnimatedList(
              key: _listKey,
              initialItemCount: localWishListItems.length,
              itemBuilder: (context, index, animation) {
                return FadeTransition(
                  opacity: animation,
                  child: Padding(
                    padding: EdgeInsets.only(bottom: 25.h),
                    child: WishListCustomProductItem(
                      item: localWishListItems[index], // ✅
                      onTapOnIcon: () => _removeItem(index),
                    ),
                  ),
                );
              },
            ),
          );
        }

        if (state is GetWishListError) {
          return SliverToBoxAdapter(
            child: Center(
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
            ),
          );
        }
        return const SliverToBoxAdapter(child: SizedBox());
      },
    );
  }
}
