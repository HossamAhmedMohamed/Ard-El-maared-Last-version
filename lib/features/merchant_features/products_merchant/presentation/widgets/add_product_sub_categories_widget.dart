import 'dart:convert';
import 'dart:developer';
import 'package:ardualmuearid/core/cache/cache_helper.dart';
import 'package:ardualmuearid/core/services/service_locator.dart';
import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/features/user_features/home/data/models/sub_categories_model/get_all_sub_categories_model.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AddProductSubCategoriesWidget extends StatefulWidget {
  const AddProductSubCategoriesWidget({
    super.key,
    required this.subCategoryController,
  });
  final TextEditingController subCategoryController;
  @override
  State<AddProductSubCategoriesWidget> createState() =>
      _AddProductSubCategoriesWidgetState();
}

class _AddProductSubCategoriesWidgetState
    extends State<AddProductSubCategoriesWidget> {
  String? subCategoryId;
  String? selectedsubCategoryName;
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
        log('Error getting subcategories from cache: $e');
      }
      return null;
    }
  }

  @override
  void initState() {
    super.initState();
    _loadsubCategories();
  }

  Future<void> _loadsubCategories() async {
    final result = await getSubCategoriesFromCache();
    setState(() {
      subCategories = result;
      isLoading = false;

        if (subCategories != null && subCategories!.isNotEmpty) {
        try {
          final category = subCategories!.firstWhere(
            (cat) => cat.id.toString() == widget.subCategoryController.text,
          );
          selectedsubCategoryName = category.name;
          subCategoryId = widget.subCategoryController.text;
        } catch (e) {
          if (kDebugMode) {
            log('Category not found: $e');
          }
          selectedsubCategoryName = null;
          subCategoryId = null;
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
              "القسم الفرعي للمنتج",
              style: AppStyle.styleRegular14(context).copyWith(
                fontWeight: FontWeight.w500,
                fontFamily: "IBM Plex Sans Arabic",
                color: AppColors.black,
              ),
            ),

            // SizedBox(width: 5.w),

            // Text(
            //   "*",
            //   style: AppStyle.styleRegular14(context).copyWith(
            //     fontWeight: FontWeight.w500,
            //     fontFamily: "IBM Plex Sans Arabic",
            //     color: AppColors.primaryColor,
            //   ),
            // ),
          ],
        ),
        SizedBox(height: 8.h),

        subCategories == null || subCategories!.isEmpty || isLoading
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
                    value: subCategoryId,
                    hint: Text(
                      "ادخل القسم الفرعي للمنتج ",
                      style: AppStyle.styleRegular14(
                        context,
                      ).copyWith(color: Colors.grey),
                    ),
                    icon: Icon(
                      Icons.keyboard_arrow_down,
                      color: const Color(0xFF292D32),
                      size: 24.sp,
                    ),
                    items: [
                      DropdownMenuItem<String>(
                        value: "",
                        child: Text(
                          "قسم فرعي آخر",
                          style: AppStyle.styleRegular14(context).copyWith(
                            fontFamily: "Almarai",
                            color: Colors.black,
                          ),
                        ),
                      ),

                      ...subCategories!.map((category) {
                        return DropdownMenuItem<String>(
                          value: category.id.toString(),
                          child: Text(
                            category.name,
                            style: AppStyle.styleRegular14(context).copyWith(
                             
                              color: Colors.black,
                            ),
                          ),
                        );
                      }),
                    ],
                    onChanged: (String? newValue) {
                      setState(() {
                        subCategoryId = newValue;

                        if (newValue == "" || newValue == null) {
                          widget.subCategoryController.text = "";
                          selectedsubCategoryName = "قسم فرعي آخر";
                        } else {
                          widget.subCategoryController.text = newValue;
                          selectedsubCategoryName = subCategories!
                              .firstWhere(
                                (cat) => cat.id.toString() == newValue,
                              )
                              .name;
                        }
                      });
                    },
                  ),
                ),
              ),
      ],
    );
  }
}
