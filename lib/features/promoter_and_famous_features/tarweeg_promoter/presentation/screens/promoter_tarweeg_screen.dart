import 'package:ardualmuearid/config/widgets/custom_sliver_app_bar.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/features/merchant_features/home_merchant/presentation/widgets/custom_merchant_most_sale_product.dart';
import 'package:ardualmuearid/features/promoter_and_famous_features/tarweeg_promoter/data/models/tarweej_main_screen_navigators_model.dart';
import 'package:ardualmuearid/features/promoter_and_famous_features/tarweeg_promoter/presentation/widgets/custom_promoter_platforms_sharing.dart';
import 'package:ardualmuearid/routing/app_router.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class PromoterTarweegScreen extends StatelessWidget {
  const PromoterTarweegScreen({super.key});
  @override
  Widget build(BuildContext context) {
    List<TarweejMainScreenNavigatorsModel> naviagtors = [
      TarweejMainScreenNavigatorsModel(
        title: "أرباحك",
        onTap: () {
          GoRouter.of(context).push(AppRouter.promoterEarningScreen);
        },
      ),
      TarweejMainScreenNavigatorsModel(
        title: "المنتجات التي روجت لها",
        onTap: () {
          GoRouter.of(context).push(AppRouter.promotedProductsScreen);
        },
      ),
      TarweejMainScreenNavigatorsModel(
        title: "المنصات التي روجت لها",
        onTap: () {
          GoRouter.of(context).push(AppRouter.promotedPlatformsScreen);
        },
      ),
    ];
    final screenWidth = MediaQuery.of(context).size.width;
    return CustomScrollView(
      slivers: [
        CustomSliverAppBar(
          appBarHeight: 60.h,
          title: Text(
            "الترويج",
            style: AppStyle.styleRegular16(context).copyWith(
              fontWeight: FontWeight.w700,
              color: const Color(0xFF3F3D56),
              fontFamily: "Almarai",
            ),
          ),

          leading: const SizedBox(),
          actions: const [],
        ),
        SliverToBoxAdapter(child: SizedBox(height: 30.h)),

        SliverList.builder(
          itemBuilder: (context, index) {
            return GestureDetector(
              onTap: naviagtors[index].onTap,
              child: Container(
                margin: EdgeInsets.only(bottom: 20.h, left: 15.w, right: 15.w),
                padding: EdgeInsets.all(20.r),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12.r),
                  border: Border.all(
                    color: const Color(0xFFDEDEDE),
                    width: 1.w,
                  ),
                ),

                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      naviagtors[index].title,
                      style: AppStyle.styleRegular16(context).copyWith(
                        fontWeight: FontWeight.w700,
                        color: const Color(0xFF3F3D56),
                        fontFamily: "Almarai",
                      ),
                    ),

                    Icon(
                      Icons.arrow_forward_ios,
                      color: const Color(0xFF3F3D56),
                      size: 16.sp,
                    ),
                  ],
                ),
              ),
            );
          },
          itemCount: naviagtors.length,
        ),
        SliverToBoxAdapter(child: SizedBox(height: 30.h)),

        // FastTarweegSummary(
        //   screenWidth: screenWidth,
        //   widget: DatePickerWidget(screenWidth: screenWidth),
        // ),

        // SliverToBoxAdapter(child: SizedBox(height: 30.h)),

        // SliverToBoxAdapter(
        //   child: Padding(
        //     padding: EdgeInsets.symmetric(horizontal: 15.w),
        //     child: const TarweejButtonsForRequesets(),
        //   ),
        // ),

        // SliverToBoxAdapter(child: SizedBox(height: 30.h)),

        // SliverToBoxAdapter(
        //   child: Padding(
        //     padding: EdgeInsets.symmetric(horizontal: 15.w),
        //     child: ChartWidget(screenWidth: screenWidth),
        //   ),
        // ),
        // SliverToBoxAdapter(child: SizedBox(height: 30.h)),
        SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 15.w),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "منتجات يمكنك الترويج لها",
                  style: AppStyle.styleSemiBold20(
                    context,
                  ).copyWith(color: const Color(0xFF2F2E41)),
                ),

                Text(
                  "عرض الكل",
                  style: AppStyle.styleRegular13(context).copyWith(
                    fontWeight: FontWeight.w500,
                    color: const Color(0xFF989898),
                  ),
                ),
              ],
            ),
          ),
        ),

        SliverToBoxAdapter(child: SizedBox(height: 25.h)),

        SliverList.builder(
          itemCount: 3,
          itemBuilder: (context, index) {
            return Padding(
              padding: EdgeInsets.only(bottom: 15.w),
              child: CustomMerchantMostSaleProduct(screenWidth: screenWidth),
            );
          },
        ),

        SliverToBoxAdapter(child: SizedBox(height: 30.h)),
        SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 15.w),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "منصات يمكنك الترويج لها",
                  style: AppStyle.styleSemiBold20(
                    context,
                  ).copyWith(color: const Color(0xFF2F2E41)),
                ),

                Text(
                  "عرض الكل",
                  style: AppStyle.styleRegular13(context).copyWith(
                    fontWeight: FontWeight.w500,
                    color: const Color(0xFF989898),
                  ),
                ),
              ],
            ),
          ),
        ),

        SliverToBoxAdapter(child: SizedBox(height: 25.h)),

        SliverList.builder(
          itemCount: 3,
          itemBuilder: (context, index) {
            return Padding(
              padding: EdgeInsets.only(bottom: 15.w),
              child: CustomPromoterPlatformsSharing(screenWidth: screenWidth),
            );
          },
        ),

        SliverToBoxAdapter(
          child: SizedBox(height: screenWidth >= 800 ? 150.h : 135.h),
        ),
      ],
    );
  }
}




// SliverToBoxAdapter(
        //   child: Padding(
        //     padding: EdgeInsets.symmetric(horizontal: 15.w),
        //     child: Row(
        //       children: [
        //         Text(
        //           "الترويج",
        //           style: AppStyle.styleBold24(
        //             context,
        //           ).copyWith(fontWeight: FontWeight.w500, color: Colors.black),
        //         ),

        //         const Spacer(),

        //         Row(
        //           children: [
        //             Container(
        //               decoration: BoxDecoration(
        //                 shape: BoxShape.circle,
        //                 border: Border.all(
        //                   color: AppColors.accentBlue,
        //                   width: 1.w,
        //                 ),
        //               ),
        //               child: ClipOval(
        //                 child: Image.asset(
        //                   width: 41.w,
        //                   height: 41.h,
        //                   fit: BoxFit.contain,
        //                   Assets.imagesProfilePhoto,
        //                 ),
        //               ),
        //             ),

        //             SizedBox(width: 10.w),
        //             Column(
        //               crossAxisAlignment: CrossAxisAlignment.start,
        //               children: [
        //                 SizedBox(height: 2.h),
        //                 Text(
        //                   maxLines: 2,
        //                   overflow: TextOverflow.ellipsis,
        //                   "أحمد محمد",
        //                   style: AppStyle.styleRegular16(context).copyWith(
        //                     color: Colors.black,
        //                     fontWeight: FontWeight.w500,
        //                   ),
        //                 ),
        //                 SizedBox(height: 3.h),

        //                 Text(
        //                   "مروج",
        //                   style: AppStyle.styleRegular12(context).copyWith(
        //                     color: const Color(0xFF545454),
        //                     fontWeight: FontWeight.w500,
        //                   ),
        //                 ),
        //               ],
        //             ),
        //           ],
        //         ),
        //       ],
        //     ),
        //   ),
        // ),
