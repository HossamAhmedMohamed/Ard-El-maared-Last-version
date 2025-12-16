import 'dart:developer';

import 'package:ardualmuearid/config/widgets/custom_sliver_app_bar.dart';
import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/features/merchant_features/products_merchant/data/models/merchant_single_product_model/merchant_single_product_model.dart';
import 'package:ardualmuearid/features/merchant_features/products_merchant/presentation/logic/delete_merchant_product_cubit/delete_merchant_product_cubit.dart';
import 'package:ardualmuearid/features/merchant_features/products_merchant/presentation/logic/get_merchant_products_cubit/get_merchant_products_cubit.dart';
import 'package:ardualmuearid/routing/app_router.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:go_router/go_router.dart';

class MerchantProductDetailsCustomSliverAppBar extends StatelessWidget {
  const MerchantProductDetailsCustomSliverAppBar({
    super.key,
    this.title,
    this.leading,
    this.product,
  });
  final String? title;
  final Widget? leading;
  final MerchantSingleProductModel? product;

  void _showDeleteConfirmationDialog(BuildContext context) {
    final cubit = context.read<DeleteMerchantProductCubit>();
    // final cubit2 = context.read<GetMerchantProductsCubit>();

    showDialog(
      context: context,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16.r),
          ),
          content: Text(
            'هل أنت متأكد أنك تريد حذف هذا المنتج؟',
            textAlign: TextAlign.center,
            style: AppStyle.styleRegular16(context).copyWith(
              color: Colors.black,
              fontWeight: FontWeight.w600,
              fontFamily: "Almarai",
            ),
          ),
          actionsAlignment: MainAxisAlignment.spaceBetween,
          actions: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Expanded(
                  child: TextButton(
                    onPressed: () {
                      Navigator.of(
                        dialogContext,
                      ).pop(); // إغلاق الـ confirmation dialog
                      cubit.deleteMerchantProduct(productId: product!.id);
                    },
                    child: Text(
                      'نعم',
                      style: AppStyle.styleRegular16(context).copyWith(
                        color: Colors.red,
                        fontWeight: FontWeight.w600,
                        fontFamily: "Almarai",
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: TextButton(
                    onPressed: () {
                      Navigator.of(dialogContext).pop();
                    },
                    child: Text(
                      'لا',
                      style: AppStyle.styleRegular16(context).copyWith(
                        color: Colors.red,
                        fontWeight: FontWeight.w600,
                        fontFamily: "Almarai",
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<DeleteMerchantProductCubit, DeleteMerchantProductState>(
      listener: (context, state) {
        if (state is DeleteMerchantProductLoading) {
          showDialog(
            // barrierDismissible: false,
            context: context,
            builder: (BuildContext loadingContext) {
              return const Center(
                child: CircularProgressIndicator(color: AppColors.primaryColor),
              );
            },
          );
        }

        if (state is DeleteMerchantProductSuccess) {
          GoRouter.of(context).pop();
          Fluttertoast.showToast(
            msg: "تم حذف المنتج بنجاح",
            gravity: ToastGravity.TOP,
            timeInSecForIosWeb: 1,
            backgroundColor: Colors.green,
            textColor: Colors.white,
            fontSize: 16.0.sp,
          );

          context.read<GetMerchantProductsCubit>().getMerchantProducts();
          GoRouter.of(context).go(AppRouter.merchantSelectingFromBottomNavBar);
        }

        if (state is DeleteMerchantProductFailure) {
     
         GoRouter.of(context).pop();

          Fluttertoast.showToast(
            msg: state.error.message,
            gravity: ToastGravity.TOP,
            toastLength: Toast.LENGTH_LONG,
            timeInSecForIosWeb: 1,
            backgroundColor: Colors.red,
            textColor: Colors.white,
            fontSize: 16.0.sp,
          );
        }
      },
      child: CustomSliverAppBar(
        appBarHeight: 60.h,
        title: Text(
          title ?? "تفاصيل المنتج",
          style: AppStyle.styleRegular16(context).copyWith(
            fontWeight: FontWeight.w500,
            color: const Color(0xFF3F3D56),
          ),
        ),
        leading:
            leading ??
            Padding(
              padding: EdgeInsets.all(13.r),
              child: GestureDetector(
                onTap: () {
                  _showDeleteConfirmationDialog(context);
                },
                child: Icon(
                  CupertinoIcons.delete,
                  color: AppColors.primaryColor,
                  size: 24.sp,
                ),
              ),
            ),
        actions: [
          GestureDetector(
            onTap: () {
              GoRouter.of(context).pop();
            },
            child: Icon(
              Icons.arrow_forward,
              color: const Color(0xFF292D32),
              size: 24.sp,
            ),
          ),
        ],
      ),
    );
  }
}
