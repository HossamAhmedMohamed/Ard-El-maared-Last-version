import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/features/merchant_features/products_merchant/data/models/merchant_single_product_model/merchant_single_product_model.dart';
import 'package:ardualmuearid/features/merchant_features/products_merchant/presentation/logic/update_merchant_product_cubit/update_merchant_product_cubit.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_switch/flutter_switch.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:go_router/go_router.dart';

class ShowMerchantProductWidget extends StatefulWidget {
  const ShowMerchantProductWidget({super.key, required this.product});
  final MerchantSingleProductModel product;
  @override
  State<ShowMerchantProductWidget> createState() =>
      _ShowMerchantProductWidgetState();
}

class _ShowMerchantProductWidgetState extends State<ShowMerchantProductWidget> {
  late bool initialEnabled;
  @override
  void initState() {
    initialEnabled = !widget.product.isHidden;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 15.w),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            "عرض المنتج",
            style: AppStyle.styleRegular16(
              context,
            ).copyWith(color: Colors.black, fontWeight: FontWeight.w500),
          ),

          Container(
            padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 10.h),
            decoration: BoxDecoration(
              color: Colors.transparent,
              borderRadius: BorderRadius.circular(12.r),
              border: Border.all(color: const Color(0xFFD1D1DB), width: 1.w),
            ),

            child: Row(
              children: [
                BlocConsumer<
                  UpdateMerchantProductCubit,
                  UpdateMerchantProductState
                >(
                  listener: (context, state) {
                    if (state is UpdateMerchantProductSuccess) {
                      GoRouter.of(context).pop();
                    }
                    if (state is UpdateMerchantProductLoading) {
                      showDialog(
                        context: context,
                        barrierDismissible: false,
                        builder: (context) {
                          return const Center(
                            child: CircularProgressIndicator(
                              color: AppColors.accentBlue,
                            ),
                          );
                        },
                      );
                    }
                    if (state is UpdateMerchantProductFailure) {
                      GoRouter.of(context).pop();
                      Fluttertoast.showToast(
                        msg: state.error.message,
                        toastLength: Toast.LENGTH_LONG,
                        gravity: ToastGravity.TOP,
                        backgroundColor: Colors.red,
                        textColor: Colors.white,
                      );
                    }
                  },
                  builder: (context, state) {
                    return FlutterSwitch(
                      width: 37.w,
                      height: 17.h,
                      toggleSize: 15.0,
                      value: initialEnabled,
                      borderRadius: 30.r,
                      padding: 2.0,
                      activeColor: const Color(0xFF4CAF50),
                      onToggle: (value) {
                        final formData = FormData.fromMap({'isHidden': value});
                        setState(() {
                          initialEnabled = value;
                        });
                        context
                            .read<UpdateMerchantProductCubit>()
                            .updateMerchantProduct(
                              productId: widget.product.id,
                              updatedData: formData,
                            );
                      },
                    );
                  },
                ),

                SizedBox(width: 12.w),

                Text(
                  initialEnabled ? "مفعل" : "غير مفعل",
                  style: AppStyle.styleRegular15(context).copyWith(
                    color: initialEnabled
                        ? const Color(0xFF4CAF50)
                        : Colors.grey,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
