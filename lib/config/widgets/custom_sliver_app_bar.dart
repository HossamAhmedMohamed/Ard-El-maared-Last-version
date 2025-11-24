import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_images.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/features/user_features/cart/presentation/logic/cubit/get_cart_items_cubit/get_cart_items_cubit.dart';
import 'package:ardualmuearid/routing/app_router.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';

class CustomSliverAppBar extends StatelessWidget {
  const CustomSliverAppBar({
    super.key,
    required this.title,
    this.leading,
    this.leadingWidth,
    this.cartImage,
    this.isShoppingCartShown,
    this.isShownDivider,
    this.isShownActions,
    this.readOnly,
    this.onSearchTap,
    this.flexibleSpace,
    this.appBarHeight,
    this.actions,
    this.pinned,
    this.collapsedHeight,
    this.bottom,
    this.stretch,
    this.toolbarHeight,
    this.isShownShadow,
  });

  final Widget title;
  final Widget? leading;
  final double? leadingWidth;
  final String? cartImage;
  final bool? isShoppingCartShown;
  final bool? isShownDivider;
  final bool? isShownActions;
  final bool? readOnly;
  final VoidCallback? onSearchTap;
  final Widget? flexibleSpace;
  final double? appBarHeight;
  final List<Widget>? actions;
  final bool? pinned;
  final double? collapsedHeight;
  final double? toolbarHeight;
  final Widget? bottom;
  final bool? stretch;
  final bool? isShownShadow;
  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    return SliverAppBar(
      toolbarHeight: toolbarHeight ?? kToolbarHeight,
      expandedHeight: appBarHeight ?? (screenWidth >= 600 ? 225.0.h : 195.0.h),
      collapsedHeight: collapsedHeight,
      // toolbarHeight: 70,
      floating: true,
      snap: true,
      stretch: stretch ?? false,
      pinned: pinned ?? false,
      backgroundColor: const Color(0xFFFAFAFA),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(12.r)),
      ),
      elevation: 0,
      scrolledUnderElevation: 0,
      actionsPadding: EdgeInsets.only(left: 16.w),
      leadingWidth: leadingWidth ?? 70.w,
      leading: Padding(
        padding: EdgeInsets.only(right: 15.w),
        child: leading ?? const SizedBox(),
        // Icon(Icons.menu, color: const Color(0xFF6C6C89), size: 37.sp),
      ),

      title: title,
      centerTitle: true,

      actions:
          actions ??
          [
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                // SizedBox(width: 16.w),
                // SizedBox(
                //   height: 35.h,
                //   child: Stack(
                //     children: [
                //       GestureDetector(
                //         onTap: () {
                //           GoRouter.of(
                //             context,
                //           ).push(AppRouter.notificationScreen);
                //         },
                //         child: SvgPicture.asset(
                //           Assets.imagesNotifications,
                //           width: 28.w,
                //           height: 28.h,
                //         ),
                //       ),
                //     ],
                //   ),
                // ),
                SizedBox(width: 16.w),

                SizedBox(
                  height: 40.h,
                  child: Stack(
                    clipBehavior: Clip.none,
                    children: [
                      GestureDetector(
                        onTap: () {
                          GoRouter.of(context).push(AppRouter.cartScreen);
                        },
                        child: SvgPicture.asset(
                          Assets.imagesCart,
                          width: 32.w,
                          height: 32.h,
                        ),
                      ),

                      BlocBuilder<GetCartItemsCubit, GetCartItemsState>(
                        builder: (context, state) {
                          if (state is GetCartItemsSuccess) {
                            return state.cartItems.isEmpty
                                ? const SizedBox.shrink()
                                : Positioned(
                                    top: -11.h,
                                    right: -6.w,
                                    child: Container(
                                      // width: 10,
                                      // height: 10,
                                      padding: EdgeInsets.all(6.r),
                                      decoration: const BoxDecoration(
                                        shape: BoxShape.circle,
                                        color: AppColors.accentBlue,
                                      ),
                                      child: Text(
                                        state.cartItems.length.toString(),
                                        style: AppStyle.styleRegular12(context)
                                            .copyWith(
                                              color: Colors.white,
                                              fontWeight: FontWeight.w500,
                                            ),
                                      ),
                                    ),
                                  );
                          }
                          return const SizedBox.shrink();
                        },
                      ),
                    ],
                  ),
                ),

                // SizedBox(
                //   width:
                //       context.watch<LocalizationsCubit>().state.languageCode ==
                //           'ar'
                //       ? 0
                //       : 16.w,
                // ),
              ],
            ),
          ],

      flexibleSpace: Container(
        decoration: BoxDecoration(
          color: const Color(0xFFFAFAFA),
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(12.r)),
          boxShadow: isShownShadow ?? true ?  [
            BoxShadow(
              color: Colors.black.withAlpha(10),
              spreadRadius: 0,
              blurRadius: 10,
              offset: Offset(0, 8.h),
            ),
          ] : [],
        ),
        child: flexibleSpace,
      ),

      bottom: isShownDivider == null
          ? null
          : PreferredSize(
              preferredSize: const Size.fromHeight(1),
              child: Divider(
                height: 1,
                thickness: 1,
                color: Colors.grey.shade300,
              ),
            ),
    );
  }
}
