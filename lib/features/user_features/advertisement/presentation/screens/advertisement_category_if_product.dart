import 'dart:convert';
import 'dart:developer';
import 'package:ardualmuearid/config/widgets/custom_elevated_button.dart';
import 'package:ardualmuearid/config/widgets/custom_sliver_app_bar.dart';
import 'package:ardualmuearid/core/cache/cache_helper.dart';
import 'package:ardualmuearid/core/services/service_locator.dart';
import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/features/user_features/home/data/models/categories_home_model/categories_home_model.dart';
import 'package:ardualmuearid/routing/app_router.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class AdvertisementCategoryIfProduct extends StatefulWidget {
  const AdvertisementCategoryIfProduct({super.key});

  @override
  State<AdvertisementCategoryIfProduct> createState() =>
      _AdvertisementCategoryIfProductState();
}

class _AdvertisementCategoryIfProductState
    extends State<AdvertisementCategoryIfProduct> {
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
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAFAFA),
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(child: SizedBox(height: 10.h)),
          CustomSliverAppBar(
            appBarHeight: 60.h,
            title: Text(
              "اضافة اعلان",
                style: AppStyle.styleRegular16(context).copyWith(
              fontWeight: FontWeight.w700,
              color: const Color(0xFF3F3D56),
              fontFamily: "Almarai",
            ),
            ),
            leading: const SizedBox(),
            actions: [
              GestureDetector(
                onTap: () {
                  GoRouter.of(context).pop(context);
                },
                child: Icon(
                  Icons.arrow_forward,
                  color: const Color(0xFF292D32),
                  size: 24.sp,
                ),
              ),
            ],
          ),

          SliverToBoxAdapter(child: SizedBox(height: 30.h)),

          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 15.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Label
                  Row(
                    children: [
                      Text(
                        "اختر فئة الاعلان",
                        style: AppStyle.styleRegular14(
                          context,
                        ).copyWith(fontFamily: "Almarai", color: Colors.black),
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
                          padding: EdgeInsets.symmetric(
                            horizontal: 16.w,
                            vertical: 16.h,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(8.r),
                            border: Border.all(color: const Color(0xFFE3E3E3)),
                          ),
                          child: Text(
                            "لا توجد فئات متاحة",
                            style: AppStyle.styleRegular14(context).copyWith(
                              fontFamily: "Almarai",
                              color: Colors.grey,
                            ),
                          ),
                        )
                      : Container(
                          width: double.infinity,
                          padding: EdgeInsets.symmetric(horizontal: 16.w),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(8.r),
                            border: Border.all(color: const Color(0xFFE3E3E3)),
                          ),
                          child: DropdownButtonHideUnderline(
                            child: DropdownButton<String>(
                              isExpanded: true,
                              value: categoryId,
                              hint: Text(
                                "ادخل فئة الاعلان الذي تريده",
                                style: AppStyle.styleRegular14(context)
                                    .copyWith(
                                      fontFamily: "Almarai",
                                      color: Colors.grey,
                                    ),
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
                                    style: AppStyle.styleRegular14(context)
                                        .copyWith(
                                          fontFamily: "Almarai",
                                          color: Colors.black,
                                        ),
                                  ),
                                );
                              }).toList(),
                              onChanged: (String? newValue) {
                                setState(() {
                                  categoryId = newValue;
                                  selectedCategoryName = categories!
                                      .firstWhere(
                                        (cat) => cat.id.toString() == newValue,
                                      )
                                      .name;
                                });
                              },
                            ),
                          ),
                        ),
                ],
              ),
            ),
          ),

          SliverFillRemaining(
            hasScrollBody: false,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 20.h),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                mainAxisSize: MainAxisSize.min,
                children: [
                  CustomElevatedButton(
                    verticalPadding: 12.h,
                    gradient: LinearGradient(
                      colors: categoryId == null
                          ? [Colors.grey, Colors.grey]
                          : [AppColors.accentBlue, AppColors.accentBlue],
                    ),
                    onPressed: categoryId == null
                        ? () {}
                        : () {
                            GoRouter.of(context).push(
                              AppRouter.addAdvertisementFirstPage,
                              extra: {
                                "categoryId": categoryId,
                                "type": "product",
                              },
                            );
                          },
                    child: Row(
                      children: [
                        Text(
                          "الخطوة التالي",
                          style: AppStyle.styleSemiBold20(
                            context,
                          ).copyWith(color: AppColors.white),
                        ),
                        SizedBox(width: 10.w),
                        Icon(
                          color: Colors.white,
                          Icons.arrow_forward_ios,
                          size: 20.sp,
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: 25.h),

                  CustomElevatedButton(
                    verticalPadding: 12.h,
                    gradient: const LinearGradient(
                      colors: [Color(0xFFE3E3E3), Color(0xFFE3E3E3)],
                    ),
                    child: Row(
                      children: [
                        Text(
                          "الخطوة السابقة",
                          style: AppStyle.styleSemiBold20(
                            context,
                          ).copyWith(color: const Color(0xFF6C6C89)),
                        ),
                        SizedBox(width: 10.w),
                        Icon(
                          color: const Color(0xFF6C6C89),
                          Icons.arrow_back_ios,
                          size: 20.sp,
                        ),
                      ],
                    ),
                    onPressed: () {
                      GoRouter.of(context).pop();
                    },
                  ),
                ],
              ),
            ),
          ),

          SliverToBoxAdapter(
            child: SizedBox(height: MediaQuery.of(context).viewInsets.bottom),
          ),
        ],
      ),
    );
  }
}
