import 'package:ardualmuearid/config/widgets/custom_box_decoration.dart';
import 'package:ardualmuearid/config/widgets/custom_cached_network_image.dart';
import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/features/user_features/cart/data/models/cart_models/cart_response_model.dart';
import 'package:ardualmuearid/features/user_features/cart/presentation/logic/cubit/cart_items_total_and_count_cubit/cart_items_total_and_count_cubit.dart';
import 'package:ardualmuearid/features/user_features/cart/presentation/logic/cubit/update_cart_quantity_cubit/update_cart_quantity_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fluttertoast/fluttertoast.dart';

class CustomCartProduct extends StatefulWidget {
  const CustomCartProduct({
    super.key,
    required this.screenWidth,
    required this.index,
    required this.cartItems,
    required this.onTapOnRemoveIcon,
  });

  final double screenWidth;
  final int index;
  final List<CartResponseModel> cartItems;
  final VoidCallback onTapOnRemoveIcon;

  @override
  State<CustomCartProduct> createState() => _CustomCartProductState();
}

class _CustomCartProductState extends State<CustomCartProduct> {
  late int currentQuantity;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    currentQuantity = widget.cartItems[widget.index].quantity ?? 1;
  }

  Widget buildCounterButton(IconData icon, bool isPlus) {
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
  Widget build(BuildContext context) {
    final String itemId = widget.cartItems[widget.index].id ?? "";

    final priceString =
        widget.cartItems[widget.index].product?.discountedPrice ?? '0';

    final priceDouble = double.tryParse(priceString) ?? 0.0;

    final totalForItem = (priceDouble * currentQuantity).toStringAsFixed(2);

    return BlocListener<UpdateCartQuantityCubit, UpdateCartQuantityState>(
      listener: (context, state) {
        if (state is UpdateCartQuantitySuccess && state.productId == itemId) {
          setState(() {
            currentQuantity = state.newQuantity;
            _isLoading = false;
          });

          context
              .read<CartItemsTotalAndCountCubit>()
              .getCartItemsTotalAndCount();
        } else if (state is UpdateCartQuantityError &&
            state.productId == itemId) {
          setState(() {
            _isLoading = false;
          });

          Fluttertoast.showToast(
            gravity: ToastGravity.TOP,
            textColor: Colors.white,
            backgroundColor: Colors.red,
            fontSize: 16.sp,
            msg: state.error.message,
          );
        } else if (state is UpdateCartQuantityLoading &&
            state.productId == itemId) {
          setState(() {
            _isLoading = true;
          });
        }
      },
      child: Container(
        decoration: getContainerBoxDecoration(),
        margin: EdgeInsets.symmetric(horizontal: 20.w),
        padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h),
        child: Stack(
          children: [
            Positioned(
              top: 0.h,
              left: 0.w,
              child: InkWell(
                onTap: widget.onTapOnRemoveIcon,
                child: Icon(
                  size: 24.sp,
                  Icons.delete_outlined,
                  color: AppColors.primaryColor,
                ),
              ),
            ),
            Column(
              children: [
                Row(
                  children: [
                    SizedBox(
                      width: widget.screenWidth > 600 ? 90.w : 66.w,
                      child: AspectRatio(
                        aspectRatio: 1.0,
                        child: CustomCachedNetworkImage(
                          imageUrl:
                              widget
                                  .cartItems[widget.index]
                                  .product
                                  ?.mainImage ??
                              "",
                        ),
                      ),
                    ),
                    SizedBox(width: 15.w),
                    Expanded(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            widget.cartItems[widget.index].product?.nameAr ??
                                "",
                            style: AppStyle.styleRegular16(context).copyWith(
                              color: const Color(0xFF3F3D56),
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          SizedBox(height: 10.h),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: List.generate(
                              widget
                                      .cartItems[widget.index]
                                      .variations
                                      ?.length ??
                                  0,
                              (index) {
                                final variation = widget
                                    .cartItems[widget.index]
                                    .variations?[index];
                                return Padding(
                                  padding: EdgeInsets.only(bottom: 5.h),
                                  child: Row(
                                    children: [
                                      Text(
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                        variation?.type == null
                                            ? ""
                                            : variation?.type == 'color'
                                            ? "اللون :"
                                            : "المقاس :",
                                        style: AppStyle.styleRegular14(context)
                                            .copyWith(
                                              color: const Color(0xFF2D2D2D),
                                              fontWeight: FontWeight.w400,
                                            ),
                                      ),
                                      SizedBox(width: 5.w),
                                      Expanded(
                                        child: Text(
                                          maxLines: 2,
                                          overflow: TextOverflow.ellipsis,
                                          variation?.value ?? "",
                                          style:
                                              AppStyle.styleRegular14(
                                                context,
                                              ).copyWith(
                                                color: const Color(0xFF2D2D2D),
                                                fontWeight: FontWeight.w400,
                                              ),
                                        ),
                                      ),
                                    ],
                                  ),
                                );
                              },
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(width: 24.w, height: 24.h),
                  ],
                ),
                SizedBox(height: 10.h),
                const Row(
                  children: [
                    Expanded(child: Divider(color: Color(0xFFF0F0F0))),
                  ],
                ),
                SizedBox(height: 5.h),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 15.w),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Text(
                            "اجمالي : ",
                            style: AppStyle.styleRegular13(context).copyWith(
                              color: AppColors.black,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          SizedBox(width: 5.w),
                          Text(
                            totalForItem,
                            style: AppStyle.styleRegular14(context).copyWith(
                              color: AppColors.accentBlue,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          SizedBox(width: 7.w),
                        ],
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
                              onTap: _isLoading
                                  ? null
                                  : () {
                                      context
                                          .read<UpdateCartQuantityCubit>()
                                          .updateCartQuantity(
                                            productId: itemId,
                                            quantity: currentQuantity + 1,
                                          );
                                    },
                              child: buildCounterButton(Icons.add, true),
                            ),
                            Container(
                              margin: EdgeInsets.symmetric(horizontal: 15.w),
                              child: Center(
                                child: _isLoading
                                    ? SizedBox(
                                        width: 20.w,
                                        height: 20.h,
                                        child: const Center(
                                          child: CircularProgressIndicator(
                                            strokeWidth: 2.0,
                                            color: AppColors.accentBlue,
                                          ),
                                        ),
                                      )
                                    : Text(
                                        '$currentQuantity',
                                        style: AppStyle.styleRegular13(context)
                                            .copyWith(
                                              fontFamily: "Inter",
                                              color: AppColors.accentBlue,
                                            ),
                                      ),
                              ),
                            ),
                            GestureDetector(
                              onTap: _isLoading || currentQuantity <= 1
                                  ? null
                                  : () {
                                      context
                                          .read<UpdateCartQuantityCubit>()
                                          .updateCartQuantity(
                                            productId: itemId,
                                            quantity: currentQuantity - 1,
                                          );
                                    },
                              child: buildCounterButton(Icons.remove, false),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
