import 'dart:convert';
import 'dart:developer';
import 'package:ardualmuearid/core/cache/cache_helper.dart';
import 'package:ardualmuearid/core/services/service_locator.dart';
import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/features/merchant_features/products_merchant/data/models/merchant_single_product_model/merchant_single_product_model.dart';
import 'package:ardualmuearid/features/user_features/home/data/models/sub_categories_model/get_all_sub_categories_model.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProductSubCategoryWidget extends StatefulWidget {
  const ProductSubCategoryWidget({super.key, required this.product});
  final MerchantSingleProductModel product;
  @override
  State<ProductSubCategoryWidget> createState() =>
      _ProductSubCategoryWidgetState();
}

class _ProductSubCategoryWidgetState extends State<ProductSubCategoryWidget> {
  String? selectedSubCategoryName;
  List<GetAllSubCategoriesModel>? subCategories;
  bool isLoading = true;

  Future<List<GetAllSubCategoriesModel>?> getSubCategoriesFromCache() async {
    try {
      final String? subCategoriesString = await sl<CacheHelper>().getData(
        key: 'cachedSubCategories',
      );

      if (subCategoriesString == null) return null;

      final List<dynamic> subCategoriesJson = jsonDecode(subCategoriesString);

      final List<GetAllSubCategoriesModel> subCategories = subCategoriesJson
          .map((json) => GetAllSubCategoriesModel.fromJson(json))
          .toList();

      return subCategories;
    } catch (e) {
      if (kDebugMode) {
        log('Error getting Sub Categories from cache: $e');
      }
      return null;
    }
  }

  @override
  void initState() {
    super.initState();
    _loadSubCategories();
  }

  Future<void> _loadSubCategories() async {
    final result = await getSubCategoriesFromCache();
    setState(() {
      subCategories = result;
      isLoading = false;

      // Query to find the category with matching id
      if (subCategories != null && subCategories!.isNotEmpty) {
        try {
          final subCategory = subCategories!.firstWhere(
            (s) => s.id.toString() == widget.product.categoryId,
          );
          selectedSubCategoryName = subCategory.name;
        } catch (e) {
          if (kDebugMode) {
            log('subCategory not found: $e');
          }
          selectedSubCategoryName = null;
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
            "القسم الفرعي للمنتج",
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
                    selectedSubCategoryName ?? "لا يوجد قسم فرعي محدد",
                    style: AppStyle.styleRegular14(context).copyWith(
                      fontWeight: FontWeight.w500,
                      color: selectedSubCategoryName != null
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
