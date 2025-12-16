import 'package:ardualmuearid/features/merchant_features/auth_merchant/data/models/get_all_shippinh_model/get_all_shipping_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/features/merchant_features/auth_merchant/presentation/logic/cubit/get_shipping_compaines_cubit/get_shipping_compaines_cubit.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CompainesWidget extends StatelessWidget {
  const CompainesWidget({
    super.key,
    required this.selectedRoleIndex,
    required this.onRoleSelected,
    required this.data,
  });
  final Map<String, dynamic> data;
  final int? selectedRoleIndex;
  final Function(int , List<GetAllShippingCompainesResponseModel>) onRoleSelected;
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<GetShippingCompainesCubit, GetShippingCompainesState>(
      builder: (context, state) {
        if (state is GetShippingCompainesLoading) {
          return const Center(
            child: CircularProgressIndicator(color: AppColors.accentBlue),
          );
        }
        if (state is GetShippingCompainesLoaded) {
          final companies = state.shippingCompainesList;
          return Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: List.generate(companies.length, (index) {
              final company = companies[index];
              final isSelected = selectedRoleIndex == index;

              return GestureDetector(
                onTap: () => onRoleSelected(index , companies),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  curve: Curves.easeInOut,
                  margin: EdgeInsets.symmetric(vertical: 12.h),
                  padding: EdgeInsets.symmetric(
                    horizontal: 10.w,
                    vertical: 10.h,
                  ),
                  decoration: BoxDecoration(
                    color: isSelected ? const Color(0xFFE8F4FD) : Colors.white,
                    borderRadius: BorderRadius.circular(16.r),
                    border: Border.all(
                      color: isSelected
                          ? AppColors.accentBlue
                          : const Color(0xFFDEDEDE),
                      width: isSelected ? 1.5.w : 1.w,
                    ),
                    boxShadow: isSelected
                        ? [
                            BoxShadow(
                              color: const Color(0xFF2196F3).withAlpha(15),
                              blurRadius: 8,
                              offset: const Offset(0, 2),
                            ),
                          ]
                        : null,
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Image.asset(
                      //   width: 53.w,
                      //   height: 53.h,
                      //   fit: BoxFit
                      //       .contain,
                      //   companies[index]
                      //       .image,
                      // ),
                      // Container(
                      //   height: 53.h,
                      //   width: 53.w,
                      //   decoration: BoxDecoration(
                      //     shape: BoxShape.circle,
                      //     color: containerColor,
                      //   ),
                      // ),
                      // SizedBox(width: 15.w),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              company.name,
                              style: AppStyle.styleRegular16(context).copyWith(
                                color: isSelected
                                    ? AppColors.accentBlue
                                    : const Color(0xFF3F3D56),
                                fontWeight: FontWeight.w600,
                              ),
                            ),

                            SizedBox(height: 4.h),

                            Text(
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              company.description,
                              style: AppStyle.styleRegular14(
                                context,
                              ).copyWith(color: const Color(0xFF484C52)),
                            ),
                            SizedBox(height: 6.h),
                            Row(
                              children: [
                                Text(
                                  "عدد الطلبات المستلمة: ",
                                  style: AppStyle.styleRegular16(
                                    context,
                                  ).copyWith(color: const Color(0xFF484C52)),
                                ),

                                SizedBox(width: 4.w),
                                Text(
                                  "(${company.monthlyOrders}  في الشهر)",
                                  style: AppStyle.styleRegular14(
                                    context,
                                  ).copyWith(color: const Color(0xFF484C52)),
                                ),
                              ],
                            ),

                            SizedBox(height: 6.h),

                            Text(
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              "الموقع : ${company.address}",
                              style: AppStyle.styleRegular14(
                                context,
                              ).copyWith(color: Colors.black),
                            ),

                            SizedBox(height: 6.h),

                            Text(
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              "رقم الهاتف : ${company.phone}",
                              style: AppStyle.styleRegular14(
                                context,
                              ).copyWith(color: Colors.black),
                            ),

                            SizedBox(height: 6.h),

                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                SizedBox(height: 10.h),

                                if (company.serviceRestrictions.isNotEmpty &&
                                    company.serviceRestrictions != []) ...[
                                  Text(
                                    "قيود الخدمة",
                                    style: AppStyle.styleRegular14(context)
                                        .copyWith(
                                          color: Colors.black,
                                          fontWeight: FontWeight.w500,
                                        ),
                                  ),
                                  SizedBox(height: 4.h),
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: List.generate(
                                      company.serviceRestrictions.length,
                                      (index) {
                                        return Padding(
                                          padding: EdgeInsets.only(bottom: 5.h),
                                          child: Text(
                                            company.serviceRestrictions[index],
                                            style: AppStyle.styleRegular13(
                                              context,
                                            ).copyWith(color: Colors.black),
                                          ),
                                        );
                                      },
                                    ),
                                  ),
                                  SizedBox(height: 10.h),
                                ],

                                Text(
                                  "الدول المتاحة",
                                  style: AppStyle.styleRegular14(context)
                                      .copyWith(
                                        color: Colors.black,
                                        fontWeight: FontWeight.w500,
                                      ),
                                ),
                                SizedBox(height: 4.h),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: List.generate(
                                    company.countries.length,
                                    (index) {
                                      return Padding(
                                        padding: EdgeInsets.only(bottom: 5.h),
                                        child: Text(
                                          company.countries[index],
                                          style: AppStyle.styleRegular13(
                                            context,
                                          ).copyWith(color: Colors.black),
                                        ),
                                      );
                                    },
                                  ),
                                ),

                                SizedBox(height: 10.h),

                                Text(
                                  "تكلفة الشحن: ${company.shippingCost}",
                                  style: AppStyle.styleRegular14(context)
                                      .copyWith(
                                        fontWeight: FontWeight.w500,
                                        color: Colors.black,
                                      ),
                                ),
                              ],
                            ),

                            // Row(
                            //   children: [
                            //     SvgPicture.asset(
                            //       width: 20.w,
                            //       height: 20.h,
                            //       fit: BoxFit.contain,
                            //       Assets.imagesDeliveryMerchantProfile,
                            //     ),

                            //     SizedBox(width: 10.w),
                            //   ],
                            // ),
                          ],
                        ),
                      ),

                      // SizedBox(width: 10.w),
                    ],
                  ),
                ),
              );
            }),
          );
        }

        if (state is GetShippingCompainesError) {
          return Center(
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
                        .read<GetShippingCompainesCubit>()
                        .getShippingCompaines(
                          countryCode: data["countryCode"],
                        );
                  },
                  child: Text('Retry', style: TextStyle(fontSize: 16.sp)),
                ),
              ],
            ),
          );
        }
        return const SizedBox();
      },
    );
  }
}
