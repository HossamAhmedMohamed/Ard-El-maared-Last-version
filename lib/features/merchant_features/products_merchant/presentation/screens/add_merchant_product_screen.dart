
import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/features/merchant_features/products_merchant/presentation/widgets/add_merchant_product_custom_sliver_app_bar.dart';
import 'package:ardualmuearid/features/merchant_features/products_merchant/presentation/widgets/add_product_form.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AddMerchantProductScreen extends StatelessWidget {
  const AddMerchantProductScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAFAFA),
      resizeToAvoidBottomInset: false,
      body: CustomScrollView(
        slivers: [
          const AddMerchantProductCustomSliverAppBar(),
          SliverToBoxAdapter(child: SizedBox(height: 25.h)),

          SliverToBoxAdapter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  " ادخل بيانات منتجك",
                  style: AppStyle.styleBold24(context).copyWith(
                    color: AppColors.accentBlue,
                    fontWeight: FontWeight.w700,
                  ),
                ),

                SizedBox(height: 10.h),
                Text(
                  " أدخل بيانات المنتج التي تريد اضافته",
                  style: AppStyle.styleRegular14(context).copyWith(
                    color: const Color(0xFF7A7A7A),
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
          ),

          SliverToBoxAdapter(child: SizedBox(height: 20.h)),

          const SliverToBoxAdapter(
            child: AddProductForm(),
          ),

          SliverToBoxAdapter(child: SizedBox(height: 25.h)),

          SliverToBoxAdapter(
            child: SizedBox(height: MediaQuery.of(context).viewInsets.bottom),
          ),
        ],
      ),
    );
  }
}
