import 'dart:convert';
import 'dart:developer';
import 'package:ardualmuearid/core/cache/cache_helper.dart';
import 'package:ardualmuearid/core/services/service_locator.dart';
import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/features/merchant_features/products_merchant/data/models/merchant_single_product_model/merchant_single_product_model.dart';
import 'package:ardualmuearid/features/user_features/home/data/models/brands_home/brands_home_model.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProductBrandWidget extends StatefulWidget {
  const ProductBrandWidget({super.key, required this.product});
  final MerchantSingleProductModel product;
  @override
  State<ProductBrandWidget> createState() =>
      _ProductBrandWidgetState();
}

class _ProductBrandWidgetState extends State<ProductBrandWidget> {
  String? selectedBrandName;
  List<BrandResponseModel>? brands;
  bool isLoading = true;

  Future<List<BrandResponseModel>?> getBrandsFromCache() async {
    try {
      final String? brandsString = await sl<CacheHelper>().getData(
        key: 'cachedBrands',
      );

      if (brandsString == null) return null;

      final List<dynamic> brandsJson = jsonDecode(brandsString);

      final List<BrandResponseModel> brands = brandsJson
          .map((json) => BrandResponseModel.fromJson(json))
          .toList();

      return brands;
    } catch (e) {
      if (kDebugMode) {
        log('Error getting brands from cache: $e');
      }
      return null;
    }
  }

  @override
  void initState() {
    super.initState();
    _loadBrands();
  }

  Future<void> _loadBrands() async {
    final result = await getBrandsFromCache();
    setState(() {
      brands = result;
      isLoading = false;

      // Query to find the category with matching id
      if (brands != null && brands!.isNotEmpty) {
        try {
          final brand = brands!.firstWhere(
            (b) => b.id.toString() == widget.product.brandId,
          );
          selectedBrandName = brand.name;
        } catch (e) {
          if (kDebugMode) {
            log('brand not found: $e');
          }
          selectedBrandName = null;
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 15.w),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            "ماركة المنتج",
            style: AppStyle.styleRegular14(context).copyWith(
              fontWeight: FontWeight.w500,
              fontFamily: "IBM Plex Sans Arabic",
              color: AppColors.black,
            ),
          ),
          SizedBox(width: 16.w),
          isLoading
              ? SizedBox(
                  height: 30.h,
                  width: 30.w,
                  child: const CircularProgressIndicator(
                    color: AppColors.accentBlue,
                  ),
                )
              : Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 16.w,
                    vertical: 13.h,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(13.r),
                    border: Border.all(color: const Color(0xFFE3E3E3)),
                  ),
                  child: Text(
                    selectedBrandName ?? "لا يوجد ماركة محددة",
                    style: AppStyle.styleRegular14(context).copyWith(
                      fontWeight: FontWeight.w500,
                      color: selectedBrandName != null
                          ? Colors.black
                          : Colors.grey,
                    ),
                  ),
                ),
        ],
      ),
    );
  }
}
