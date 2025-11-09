import 'package:ardualmuearid/config/widgets/custom_sliver_app_bar.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/features/user_features/cart/presentation/logic/cubit/get_cart_items_cubit/get_cart_items_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class CartErrorWidget extends StatelessWidget {
  const CartErrorWidget({super.key, required this.screenWidth, required this.icon, required this.message});
  final double screenWidth;
  final IconData icon;
  final String message;
  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        CustomSliverAppBar(
          appBarHeight: 60.h,
          title: Text(
            "العربة",
            style: AppStyle.styleBold20(
              context,
            ).copyWith(fontWeight: FontWeight.w400, color: Colors.black),
          ),

          leading: const SizedBox(),
          actions: [
            GestureDetector(
              onTap: () {
                GoRouter.of(context).pop(context);
              },
              child: Icon(
                Icons.arrow_forward,
                color: const Color(0xFF292D32),
                size: 24.sp,
              ),
            ),
          ],
        ),

        SliverToBoxAdapter(child: SizedBox(height: 20.h)),

        SliverToBoxAdapter(
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Icon( icon, color: Colors.red, size: 50),

                SizedBox(height: 20.h),
                Text(
                  message,
                  style: TextStyle(fontSize: 16.sp, color: Colors.red),
                  textAlign: TextAlign.center,
                ),

                SizedBox(height: 10.h),

                ElevatedButton(
                  onPressed: () {
                    context.read<GetCartItemsCubit>().getCartItems();
                  },
                  child: Text('Retry', style: TextStyle(fontSize: 16.sp)),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
