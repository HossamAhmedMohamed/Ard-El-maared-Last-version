import 'package:ardualmuearid/core/utils/app_colors.dart';

import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/features/promoter_and_famous_features/tarweeg_promoter/presentation/logic/promoter_tarweej_product_cubit/promoter_tarwwj_product_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class FastTarweegSummary extends StatelessWidget {
  const FastTarweegSummary({super.key, required this.screenWidth, this.widget});

  final double screenWidth;
  final Widget? widget;
  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 15.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Row(
            //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
            //   children: [
            //     Text(
            //       "ملخص سريع",
            //       style: AppStyle.styleSemiBold20(context).copyWith(
            //         color: AppColors.accentBlue,
            //         fontWeight: FontWeight.w700,
            //         fontFamily: "Almarai",
            //       ),
            //     ),

            //     if (widget != null) widget!,
            //   ],
            // ),

            // SizedBox(height: 20.h),
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12.r),
              ),

              child: Row(
                // mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Expanded(
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: 20.w,
                        vertical: 15.h,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "إجمالي الأرباح",
                            style: AppStyle.styleRegular16(context).copyWith(
                              color: const Color(0xFF3F3D56),
                              fontWeight: FontWeight.w400,
                              fontFamily: "Almarai",
                            ),
                          ),

                          SizedBox(height: 10.h),

                          BlocBuilder<
                            PromoterTarwwjProductCubit,
                            PromoterTarwwjProductState
                          >(
                            builder: (context, state) {
                              if (state is PromoterTarwwjProductLoading) {
                                return SizedBox(
                                  height: 20.h,
                                  width: 20.w,
                                  child: const CircularProgressIndicator(
                                    color: AppColors.accentBlue,
                                  ),
                                );
                              }
                              if (state is PromoterTarwwjProductSuccess) {
                                final data = state.tarweejPromoterEarningModel;
                                return Row(
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  children: [
                                    Text(
                                      "KWD",
                                      style: AppStyle.styleRegular16(context)
                                          .copyWith(
                                            color: AppColors.accentBlue,
                                            fontWeight: FontWeight.w400,
                                            fontFamily: "Almarai",
                                          ),
                                    ),
                                    SizedBox(width: 6.w),
                                    Text(
                                      data.totalEarnings.toString(),
                                      style: AppStyle.styleBold30(context)
                                          .copyWith(
                                            color: AppColors.accentBlue,
                                            fontWeight: FontWeight.w400,
                                            fontFamily: "Almarai",
                                          ),
                                    ),
                                  ],
                                );
                              }
                              return const SizedBox.shrink();
                            },
                          ),
                        ],
                      ),
                    ),
                  ),

                  ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.accentBlue,
                      padding: EdgeInsets.symmetric(
                        vertical: 10.h,
                        horizontal: 16.w,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10.r),
                      ),

                      elevation: 0,
                    ),
                    child: Text(
                      "سحب الرصيد",
                      style: AppStyle.styleRegular14(
                        context,
                      ).copyWith(color: Colors.white, fontFamily: "Almarai"),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
