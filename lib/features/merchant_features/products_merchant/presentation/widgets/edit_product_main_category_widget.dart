import 'dart:convert';
import 'dart:developer';
import 'package:ardualmuearid/core/cache/cache_helper.dart';
import 'package:ardualmuearid/core/services/service_locator.dart';
import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/features/user_features/home/data/models/categories_home_model/categories_home_model.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class EditProductMainCategoryWidget extends StatefulWidget {
  const EditProductMainCategoryWidget({super.key, required this.categoryController});
  final TextEditingController categoryController;
  @override
  State<EditProductMainCategoryWidget> createState() =>
      _EditProductMainCategoryWidgetState();
}

class _EditProductMainCategoryWidgetState extends State<EditProductMainCategoryWidget> {
  String? categoryId;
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
            (cat) => cat.id.toString() == widget.categoryController.text,
          );
          selectedCategoryName = category.name;
           categoryId = widget.categoryController.text;
        } catch (e) {
          if (kDebugMode) {
            log('Category not found: $e');
          }
          selectedCategoryName = null;
          categoryId = null;
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Label
        Row(
          children: [
            Text(
              "القسم الرئيسي للمنتج",
              style: AppStyle.styleRegular14(context).copyWith(
                fontWeight: FontWeight.w500,
                fontFamily: "IBM Plex Sans Arabic",
                color: AppColors.black,
              ),
            ),

            SizedBox(width: 5.w),

            Text(
              "*",
              style: AppStyle.styleRegular14(context).copyWith(
                fontWeight: FontWeight.w500,
                fontFamily: "IBM Plex Sans Arabic",
                color: AppColors.primaryColor,
              ),
            ),
          ],
        ),
        SizedBox(height: 8.h),

        categories == null || categories!.isEmpty || isLoading
            ? Container(
                width: double.infinity,
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 13.h),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(13.r),
                  border: Border.all(color: const Color(0xFFE3E3E3)),
                ),
                child: Text(
                  "لا توجد فئات متاحة",
                  style: AppStyle.styleRegular14(
                    context,
                  ).copyWith(color: Colors.grey),
                ),
              )
            : Container(
                width: double.infinity,
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(13.r),
                  border: Border.all(color: const Color(0xFFE3E3E3)),
                ),
                child: DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                    isExpanded: true,
                    value: categoryId,
                    hint: Text(
                      " ادخل القسم الرئيسي للمنتج ",
                      style: AppStyle.styleRegular14(
                        context,
                      ).copyWith(color: Colors.grey),
                    ),
                    icon: Icon(
                      Icons.keyboard_arrow_down,
                      color: const Color(0xFF292D32),
                      size: 24.sp,
                    ),
                    items: categories!.map((category) {
                      return DropdownMenuItem<String>(
                        value: category.id.toString(),
                        child: Text(
                          category.name,
                          style: AppStyle.styleRegular14(
                            context,
                          ).copyWith(color: Colors.black),
                        ),
                      );
                    }).toList(),
                    onChanged: (String? newValue) {
                      setState(() {
                        categoryId = newValue;
                        widget.categoryController.text = newValue ?? "";
                        log(
                          'Selected Category ID: ${widget.categoryController.text}',
                        );
                        selectedCategoryName = categories!
                            .firstWhere((cat) => cat.id.toString() == newValue)
                            .name;
                      });
                    },
                  ),
                ),
              ),
      ],
    );
  }
}
