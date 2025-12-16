import 'package:ardualmuearid/features/merchant_features/products_merchant/presentation/logic/merchant_single_product_cubit/merchant_single_product_cubit.dart';
import 'package:ardualmuearid/features/merchant_features/products_merchant/presentation/widgets/edit_product_button_widget.dart';
import 'package:ardualmuearid/features/merchant_features/products_merchant/presentation/widgets/merchant_product_details_custom_sliver_appbar.dart';
import 'package:ardualmuearid/features/merchant_features/products_merchant/presentation/widgets/product_brand_widget.dart';
import 'package:ardualmuearid/features/merchant_features/products_merchant/presentation/widgets/product_countries_widget.dart';
import 'package:ardualmuearid/features/merchant_features/products_merchant/presentation/widgets/product_description.dart';
import 'package:ardualmuearid/features/merchant_features/products_merchant/presentation/widgets/product_main_category_widget.dart';
import 'package:ardualmuearid/features/merchant_features/products_merchant/presentation/widgets/product_name_widget.dart';
import 'package:ardualmuearid/features/merchant_features/products_merchant/presentation/widgets/product_photo_and_info.dart';
import 'package:ardualmuearid/features/merchant_features/products_merchant/presentation/widgets/product_price_widget.dart';
import 'package:ardualmuearid/features/merchant_features/products_merchant/presentation/widgets/product_ratings.dart';
import 'package:ardualmuearid/features/merchant_features/products_merchant/presentation/widgets/product_sub_category_widget.dart';
import 'package:ardualmuearid/features/merchant_features/products_merchant/presentation/widgets/product_variations_widget.dart'
    show ProductVariationsDisplayWidget;
import 'package:ardualmuearid/features/merchant_features/products_merchant/presentation/widgets/product_weight.dart';
import 'package:ardualmuearid/features/merchant_features/products_merchant/presentation/widgets/quality_remaining_widget.dart';
import 'package:ardualmuearid/features/merchant_features/products_merchant/presentation/widgets/show_merchant_product_widget.dart';
import 'package:ardualmuearid/features/user_features/home/presentation/widgets/product_id_widget_skeletonizer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class MerchantProductDetailsScreen extends StatefulWidget {
  const MerchantProductDetailsScreen({super.key, required this.productId});
  final String productId;
  @override
  State<MerchantProductDetailsScreen> createState() =>
      _MerchantProductDetailsScreenState();
}

class _MerchantProductDetailsScreenState
    extends State<MerchantProductDetailsScreen> {
  @override
  void initState() {
    context.read<MerchantSingleProductCubit>().fetchSingleMerchantProduct(
      productId: widget.productId,
    );
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    // final screenWidth = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: const Color(0xFFFAFAFA),
      resizeToAvoidBottomInset: false,
      body: BlocBuilder<MerchantSingleProductCubit, MerchantSingleProductState>(
        builder: (context, state) {
          if (state is MerchantSingleProductLoading) {
            return const CustomScrollView(
              slivers: [
                MerchantProductDetailsCustomSliverAppBar(
                  leading: SizedBox()),
                SliverToBoxAdapter(child: ProductIdWidgetSkeletonizer()),
              ],
            );
          }

          if (state is MerchantSingleProductLoaded) {
            final product = state.product;
            return Column(
              children: [
                Expanded(
                  child: CustomScrollView(
                    slivers: [
                       MerchantProductDetailsCustomSliverAppBar(
                         product: product,
                       ),
                      SliverToBoxAdapter(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            ProductPhotoAndInfo(product: product),

                            SizedBox(height: 25.h),

                            ProductName(product: product),

                            SizedBox(height: 20.h),

                            ProductDescription(product: product),

                            SizedBox(height: 18.h),

                            ProductPrice(product: product),

                            SizedBox(height: 20.h),

                            QuantityRemaining(product: product),

                            SizedBox(height: 20.h),

                            ProductWeight(product: product),

                            SizedBox(height: 20.h),

                            ProductMainCategoryWidget(product: product),
                            SizedBox(height: 20.h),
                             ShowMerchantProductWidget(
                              product: product,
                             ),
                            SizedBox(height: 20.h),

                            ProductSubCategoryWidget(product: product),
                            SizedBox(height: 20.h),

                            ProductBrandWidget(product: product),
                            SizedBox(height: 20.h),
                            ProductCountriesWidget(
                              label: "الدول المتاحة للمنتج:",
                              initialCountryCodes: product.availableCountries,
                              isReadOnly: true,
                            ),
                            SizedBox(height: 20.h),

                            ProductRatings(product: product),

                            SizedBox(height: 20.h),

                            ProductVariationsDisplayWidget(
                              variations: product.variations,
                            ),

                            SizedBox(height: 18.h),

                            //   SizedBox(height: 25.h),

                            //  PurchasingDetails(),
                            SizedBox(height: 25.h),

                            // const PeopleRatesWidget(),

                            // SizedBox(height: 18.h),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                 EditProductButtonWidget(
                   product: product,
                 ),
              ],
            );
          }

          if (state is MerchantSingleProductError) {
            return CustomScrollView(
              slivers: [
                const MerchantProductDetailsCustomSliverAppBar(
                  leading: SizedBox(),
                ),
                SliverToBoxAdapter(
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
                            context
                                .read<MerchantSingleProductCubit>()
                                .fetchSingleMerchantProduct(
                                  productId: widget.productId,
                                );
                          },
                          child: Text(
                            'Retry',
                            style: TextStyle(fontSize: 16.sp),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            );
          }
          return const SizedBox();
        },
      ),
    );
  }
}
