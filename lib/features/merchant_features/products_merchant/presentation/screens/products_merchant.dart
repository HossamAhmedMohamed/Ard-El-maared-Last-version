import 'package:ardualmuearid/core/services/service_locator.dart';
import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/features/merchant_features/products_merchant/data/repository/product_merchant_repository.dart';
import 'package:ardualmuearid/features/merchant_features/products_merchant/presentation/logic/get_merchant_products_cubit/get_merchant_products_cubit.dart';
import 'package:ardualmuearid/features/merchant_features/products_merchant/presentation/widgets/custom_merchant_product_sliver_app_bar.dart';
import 'package:ardualmuearid/features/merchant_features/products_merchant/presentation/widgets/merchant_products_sliver_list_view.dart';
import 'package:ardualmuearid/routing/app_router.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class ProductsMerchant extends StatelessWidget {
  const ProductsMerchant({super.key});

  @override
  Widget build(BuildContext context) {
    return const ProductsMerchantBody();
  }
}

class ProductsMerchantBody extends StatefulWidget {
  const ProductsMerchantBody({super.key});

  @override
  State<ProductsMerchantBody> createState() => _ProductsMerchantBodyState();
}

class _ProductsMerchantBodyState extends State<ProductsMerchantBody> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    _scrollController.addListener(_onScroll);
    context.read<GetMerchantProductsCubit>().getMerchantProducts();
    super.initState();
  }

  void _onScroll() {
    final cubit = context.read<GetMerchantProductsCubit>();
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent) {
      if (cubit.hasMore && !cubit.isLoadingMore && !cubit.hasLoadMoreError) {
        cubit.getMerchantProducts(isLoadMore: true);
      }
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    return RefreshIndicator(
      color: AppColors.accentBlue,

      onRefresh: () =>
          context.read<GetMerchantProductsCubit>().getMerchantProducts(),
      child: CustomScrollView(
        controller: _scrollController,
        slivers: [
          const CustomMerchantProductSliverAppBar(),

          SliverToBoxAdapter(child: SizedBox(height: 35.h)),

          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 15.w),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "منتجاتك",
                    style: AppStyle.styleBold24(context).copyWith(
                      color: const Color(0xFF3F3D56),
                      fontWeight: FontWeight.w500,
                    ),
                  ),

                  GestureDetector(
                    onTap: () {
                      GoRouter.of(
                        context,
                      ).push(AppRouter.addMerchantProductScreen);
                    },
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 15.w,
                        vertical: 10.h,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.accentBlue,
                        borderRadius: BorderRadius.circular(8.r),
                      ),
                      child: Row(
                        children: [
                          Container(
                            decoration: const BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.white,
                            ),
                            child: Center(
                              child: Icon(
                                Icons.add,
                                color: AppColors.accentBlue,
                                size: 20.sp,
                              ),
                            ),
                          ),

                          SizedBox(width: 10.w),

                          Text(
                            "اضافة منتج",
                            style: AppStyle.styleRegular16(context).copyWith(
                              color: Colors.white,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          SliverToBoxAdapter(child: SizedBox(height: 30.h)),

          MerchantProductsSliverListView(screenWidth: screenWidth),

          SliverToBoxAdapter(
            child: SizedBox(height: screenWidth >= 800 ? 150.h : 135.h),
          ),
        ],
      ),
    );
  }
}
