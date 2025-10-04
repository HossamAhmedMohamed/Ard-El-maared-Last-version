 import 'package:ardualmuearid/config/widgets/custom_sliver_app_bar.dart';
import 'package:ardualmuearid/core/utils/app_images.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/features/user_features/cart/presentation/widgets/custom_cart_product.dart';
import 'package:ardualmuearid/routing/app_router.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: const Color(0xFFFAFAFA),
      body: Column(
        children: [
          Expanded(
            child: CustomScrollView(
              slivers: [
                CustomSliverAppBar(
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

                SliverList.builder(
                  itemCount: 5,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: EdgeInsets.only(bottom: 15.h),
                      child: CustomCartProduct(screenWidth: screenWidth),
                    );
                  },
                ),

                SliverToBoxAdapter(child: SizedBox(height: 20.h)),

              
              ],
            ),
          ),

          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              color: const Color(0xFFFAFAFA),
              child: Column(
                children: [
                  Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: 35.w,
                      vertical: 12.h,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              "اجمالي",
                              style: AppStyle.styleRegular14(context).copyWith(
                                fontWeight: FontWeight.w500,
                                color: const Color(0xFF484C52),
                              ),
                            ),

                            SizedBox(width: 10.w),

                            Text(
                              "90 ر.ق",
                              style: AppStyle.styleRegular14(context).copyWith(
                                fontWeight: FontWeight.w500,
                                color: const Color(0xFF484C52),
                              ),
                            ),
                          ],
                        ),

                        SizedBox(height: 14.h),

                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              "التوصيل",
                              style: AppStyle.styleRegular14(context).copyWith(
                                fontWeight: FontWeight.w500,
                                color: const Color(0xFF484C52),
                              ),
                            ),

                            Text(
                              "10 ر.ق",
                              style: AppStyle.styleRegular14(context).copyWith(
                                fontWeight: FontWeight.w500,
                                color: const Color(0xFF484C52),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 10.h),

                        Divider(thickness: 1.w, color: const Color(0xFFD9D9D9)),

                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              "اجمال الكل",
                              style: AppStyle.styleRegular14(context).copyWith(
                                fontWeight: FontWeight.w500,
                                color: const Color(0xFF484C52),
                              ),
                            ),

                            Text(
                              "100 ر.ق",
                              style: AppStyle.styleRegular14(context).copyWith(
                                fontWeight: FontWeight.w500,
                                color: const Color(0xFFB92123),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 25.h),

                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            // Expanded(child: SizedBox()),
                            SvgPicture.asset(
                              Assets.imagesDeliveryCart,
                              width: 21.w,
                              height: 21.h,
                              fit: BoxFit.contain,
                            ),

                            SizedBox(width: 8.w),
                            Flexible(
                              child: Text(
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                "تحصل عليه الثلاثاء 30 سبتمر",
                                style: AppStyle.styleRegular13(
                                  context,
                                ).copyWith(color: const Color(0xFF6C6C89)),
                              ),
                            ),

                            // Expanded(child: SizedBox()),
                          ],
                        ),

                        SizedBox(height: 18.h),
                      ],
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.only(
                      left: 15.w,
                      right: 15.w,
                      bottom: 20.h,
                    ),
                    child: Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [Color(0xFF3546D7), Color(0xFF345A93)],
                        ),
                        borderRadius: BorderRadius.circular(13.r),
                      ),
                      child: ElevatedButton(
                        onPressed: () {
                          GoRouter.of(context).push(AppRouter.checkoutScreen);
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.transparent,
                          shadowColor: Colors.transparent,
                          padding: EdgeInsets.symmetric(
                            vertical: 16.h,
                            horizontal: 0,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(13.r),
                          ),
                          elevation: 0,
                        ),
                        child: Padding(
                          padding:  EdgeInsets.symmetric(horizontal: 30.w),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                "المتابعة للدفع",
                                style: AppStyle.styleRegular14(context).copyWith(
                                  fontWeight: FontWeight.w700,
                                  color: Colors.white,
                                ),
                              ),
                              // SizedBox(width: 130.w),
                              Text(
                                "100 ر.ق",
                                style: AppStyle.styleRegular14(context).copyWith(
                                  fontWeight: FontWeight.w700,
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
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


  //   SliverToBoxAdapter(
                //   child: Column(
                //     children: [
                //       SizedBox(height: screenHeight *0.2,),
                //       const EmptyCartScreen(),
                //     ],
                //   ),
                // )