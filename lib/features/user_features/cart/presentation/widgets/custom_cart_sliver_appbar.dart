import 'package:ardualmuearid/config/widgets/custom_sliver_app_bar.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/features/user_features/cart/presentation/logic/cubit/get_cart_items_cubit/get_cart_items_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class CustomCartSliverAppBar extends StatelessWidget {
  const CustomCartSliverAppBar({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return CustomSliverAppBar(
      appBarHeight: 60.h,
      title: Text(
        "العربة",
        style: AppStyle.styleBold20(context).copyWith(
          fontWeight: FontWeight.w400,
          color: Colors.black,
        ),
      ),
    
      leading: const SizedBox(),
      actions: [
        GestureDetector(
          onTap: () {
            context.read<GetCartItemsCubit>().getCartItems();
            GoRouter.of(context).pop(context);
          },
          child: Icon(
            Icons.arrow_forward,
            color: const Color(0xFF292D32),
            size: 24.sp,
          ),
        ),
      ],
    );
  }
}


  //   SliverToBoxAdapter(
                //   child: Column(
                //     children: [
                //       SizedBox(height: screenHeight *0.2,),
                //       const EmptyCartScreen(),
                //     ],
                //   ),
                // )