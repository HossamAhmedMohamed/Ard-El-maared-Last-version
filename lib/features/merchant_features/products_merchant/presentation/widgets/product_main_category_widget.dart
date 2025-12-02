import 'dart:convert';
import 'dart:developer';
import 'package:ardualmuearid/core/cache/cache_helper.dart';
import 'package:ardualmuearid/core/services/service_locator.dart';
import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/features/merchant_features/products_merchant/data/models/merchant_single_product_model/merchant_single_product_model.dart';
import 'package:ardualmuearid/features/user_features/home/data/models/categories_home_model/categories_home_model.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProductMainCategoryWidget extends StatefulWidget {
  const ProductMainCategoryWidget({super.key, required this.product});
  final MerchantSingleProductModel product;
  @override
  State<ProductMainCategoryWidget> createState() =>
      _ProductMainCategoryWidgetState();
}

class _ProductMainCategoryWidgetState extends State<ProductMainCategoryWidget> {
  String? selectedCategoryName;
  List<CategoryHomeModel>? categories;
  bool isLoading = true;

  Future<List<CategoryHomeModel>?> getCategoriesFromCache() async {
    try {
      final String? categoriesString = await sl<CacheHelper>().getData(
        key: 'cachedCategories',
      );

      if (categoriesString == null) return null;

      final List<dynamic> categoriesJson = jsonDecode(categoriesString);

      final List<CategoryHomeModel> categories = categoriesJson
          .map((json) => CategoryHomeModel.fromJson(json))
          .toList();

      return categories;
    } catch (e) {
      if (kDebugMode) {
        log('Error getting categories from cache: $e');
      }
      return null;
    }
  }

  @override
  void initState() {
    super.initState();
    _loadCategories();
  }

  Future<void> _loadCategories() async {
    final result = await getCategoriesFromCache();
    setState(() {
      categories = result;
      isLoading = false;

      // Query to find the category with matching id
      if (categories != null && categories!.isNotEmpty) {
        try {
          final category = categories!.firstWhere(
            (cat) => cat.id.toString() == widget.product.categoryId,
          );
          selectedCategoryName = category.name;
        } catch (e) {
          if (kDebugMode) {
            log('Category not found: $e');
          }
          selectedCategoryName = null;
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
            "القسم الرئيسي للمنتج",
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
                  padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 13.h),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(13.r),
                    border: Border.all(color: const Color(0xFFE3E3E3)),
                  ),
                  child: Text(
                    selectedCategoryName ?? "لا يوجد قسم محدد",
                    style: AppStyle.styleRegular14(context).copyWith(
                      fontWeight: FontWeight.w500,
                      color: selectedCategoryName != null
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
