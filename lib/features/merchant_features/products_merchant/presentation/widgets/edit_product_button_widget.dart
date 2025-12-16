import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/features/merchant_features/products_merchant/data/models/merchant_single_product_model/merchant_single_product_model.dart';
import 'package:ardualmuearid/routing/app_router.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class EditProductButtonWidget extends StatelessWidget {
  const EditProductButtonWidget({super.key, required this.product});
  final MerchantSingleProductModel product;
  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.bottomCenter,
      child: Container(
        color: const Color(0xFFFAFAFA),
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 35.w, vertical: 12.h),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [],
              ),
            ),
            Padding(
              padding: EdgeInsets.only(left: 15.w, right: 15.w, bottom: 20.h),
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
                    GoRouter.of(
                      context,
                    ).push(
                      extra: product,
                      AppRouter.editMerchantProductScreen);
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
                    padding: EdgeInsets.symmetric(horizontal: 30.w),
                    child: Text(
                      "تعديل المنتج",
                      style: AppStyle.styleRegular16(context).copyWith(
                        fontFamily: "Almarai",
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
