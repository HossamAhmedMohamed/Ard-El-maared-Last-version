import 'package:ardualmuearid/config/widgets/custom_elevated_button_without_gradient.dart';
import 'package:ardualmuearid/config/widgets/custom_sliver_app_bar.dart';
import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/features/promoter_and_famous_features/tarweeg_promoter/presentation/logic/promoter_tarweej_product_cubit/promoter_tarwwj_product_cubit.dart';
import 'package:ardualmuearid/features/promoter_and_famous_features/tarweeg_promoter/presentation/widgets/custom_promoter_prdoucts_sharing.dart';
import 'package:ardualmuearid/features/promoter_and_famous_features/tarweeg_promoter/presentation/widgets/earning_skeletonizer_widget.dart';
import 'package:ardualmuearid/features/user_features/home/data/models/products_response_model/product_response_model.dart';
import 'package:ardualmuearid/routing/app_router.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class ProductForPromotingScreen extends StatefulWidget {
  const ProductForPromotingScreen({super.key, required this.product});
  final ProductResponseModel product;

  @override
  State<ProductForPromotingScreen> createState() =>
      _ProductForPromotingScreenState();
}

class _ProductForPromotingScreenState extends State<ProductForPromotingScreen> {
  @override
  void initState() {
    context
        .read<PromoterTarwwjProductCubit>()
        .getTarweegPromotersReportsEarning();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: const Color(0xFFFAFAFA),

      body: CustomScrollView(
        slivers: [
          CustomSliverAppBar(
            appBarHeight: 60.h,
            title: Text(
              "ترويح المنتج",
              style: AppStyle.styleRegular16(context).copyWith(
                fontWeight: FontWeight.w600,
                color: const Color(0xFF3F3D56),
              ),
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

          SliverToBoxAdapter(child: SizedBox(height: 30.h)),

          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 15.w),
              child: Column(
                children: [
                  Row(
                    children: [
                      Text(
                        "المنتج المراد ترويجه",
                        style: AppStyle.styleSemiBold20(context).copyWith(
                          color: const Color(0xFF3F3D56),
                          fontWeight: FontWeight.w600,
                        ),
                      ),

                      const Spacer(),

                      Padding(
                        padding: EdgeInsets.only(top: 10.h),
                        child: GestureDetector(
                          onTap: () {
                            GoRouter.of(context).pop();
                          },
                          child: Row(
                            children: [
                              Text(
                                "تفاصيل المنتج",
                                style: AppStyle.styleRegular14(
                                  context,
                                ).copyWith(color: const Color(0xFF6C6C89)),
                              ),

                              SizedBox(width: 4.w),
                              Padding(
                                padding: EdgeInsets.only(top: 5.h),
                                child: Icon(
                                  Icons.arrow_forward,
                                  color: const Color(0xFF6C6C89),
                                  size: 15.sp,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),

          SliverToBoxAdapter(child: SizedBox(height: 20.h)),

          SliverToBoxAdapter(
            child: CustomPromoterPrdouctsSharing(
              screenWidth: screenWidth,
              product: widget.product,
            ),
          ),

          SliverToBoxAdapter(child: SizedBox(height: 30.h)),

          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 15.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "الأرباح",
                    style: AppStyle.styleSemiBold20(context).copyWith(
                      color: const Color(0xFF3F3D56),
                      fontWeight: FontWeight.w600,
                    ),
                  ),

                  SizedBox(height: 20.h),

                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 16.w,
                      vertical: 13.h,
                    ),

                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12.r),
                      border: Border.all(
                        color: const Color(0xFFDEDEDE),
                        width: 1.w,
                      ),
                    ),

                    child:
                        BlocBuilder<
                          PromoterTarwwjProductCubit,
                          PromoterTarwwjProductState
                        >(
                          builder: (context, state) {
                            if (state is PromoterTarwwjProductLoading) {
                              return const EarningSkeletonizerWidget();
                            }

                            if (state is PromoterTarwwjProductError) {
                              return Center(
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Icon(
                                      state.error.icon,
                                      color: Colors.red,
                                      size: 50,
                                    ),

                                    SizedBox(height: 20.h),
                                    Text(
                                      state.error.message,
                                      style: TextStyle(
                                        fontSize: 16.sp,
                                        color: Colors.red,
                                      ),
                                      textAlign: TextAlign.center,
                                    ),

                                    SizedBox(height: 10.h),

                                    ElevatedButton(
                                      onPressed: () {
                                        context
                                            .read<PromoterTarwwjProductCubit>()
                                            .getTarweegPromotersReportsEarning();
                                      },
                                      child: Text(
                                        'Retry',
                                        style: TextStyle(fontSize: 16.sp),
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            }

                            if (state is PromoterTarwwjProductSuccess) {
                              final productEarning =
                                  state.tarweejPromoterEarningModel;

                              return Column(
                                children: [
                                  Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        "نسبة العمولة ",
                                        style: AppStyle.styleRegular16(context)
                                            .copyWith(
                                              color: const Color(0xFF3F3D56),
                                              fontWeight: FontWeight.w500,
                                            ),
                                      ),

                                      const Spacer(),

                                      Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.end,
                                        children: [
                                          Text(
                                            textDirection: TextDirection.ltr,
                                            productEarning.affiliateEarnings.toString(),
                                            style:
                                                AppStyle.styleRegular16(
                                                  context,
                                                ).copyWith(
                                                  color: const Color(
                                                    0xFF008000,
                                                  ),
                                                  fontWeight: FontWeight.w500,
                                                ),
                                          ),

                                          SizedBox(height: 5.h),

                                          Text(
                                            textDirection: TextDirection.ltr,
                                            "علي كل عملية شراء",
                                            style:
                                                AppStyle.styleRegular12(
                                                  context,
                                                ).copyWith(
                                                  color: const Color(
                                                    0xFF3F3D56,
                                                  ),
                                                  fontWeight: FontWeight.w500,
                                                ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),

                                  SizedBox(height: 8.h),
                                  Row(
                                    children: [
                                      Expanded(
                                        child: Divider(
                                          color: const Color(0xFFDEDEDE),
                                          thickness: 1.w,
                                        ),
                                      ),
                                    ],
                                  ),

                                  SizedBox(height: 8.h),

                                  Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        "اجمالي الربــح",
                                        style: AppStyle.styleRegular16(context)
                                            .copyWith(
                                              color: const Color(0xFF3F3D56),
                                              fontWeight: FontWeight.w500,
                                            ),
                                      ),

                                      const Spacer(),

                                      Text(
                                        textDirection: TextDirection.ltr,
                                        "${productEarning.totalEarnings} EGP",
                                        style: AppStyle.styleRegular16(context)
                                            .copyWith(
                                              color: AppColors.accentBlue,
                                              fontWeight: FontWeight.w500,
                                            ),
                                      ),
                                    ],
                                  ),
                                ],
                              );
                            }
                            return const SizedBox.shrink();
                          },
                        ),
                  ),
                ],
              ),
            ),
          ),

          SliverFillRemaining(
            hasScrollBody: false,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 20.h),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,

                children: [
                  CustomElevatedButtonWithoutGradient(
                    verticalPadding: 13.h,
                    elevation: 0,
                    backgroundColor: AppColors.accentBlue,
                    child: Text(
                      "إنشاء كود",
                      style: AppStyle.styleRegular16(context).copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    onPressed: () {
                      GoRouter.of(
                        context,
                      ).push(AppRouter.createCodeForPromoting);
                    },
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
