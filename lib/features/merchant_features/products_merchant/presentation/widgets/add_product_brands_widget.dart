import 'dart:convert';
import 'dart:developer';
import 'package:ardualmuearid/core/cache/cache_helper.dart';
import 'package:ardualmuearid/core/services/service_locator.dart';
import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/features/user_features/home/data/models/brands_home/brands_home_model.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AddProductBrandsWidget extends StatefulWidget {
  const AddProductBrandsWidget({super.key, required this.brandController});
  final TextEditingController brandController;
  @override
  State<AddProductBrandsWidget> createState() => _AddProductBrandsWidgetState();
}

class _AddProductBrandsWidgetState extends State<AddProductBrandsWidget> {
  String? brandId;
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
        if (brands != null && brands!.isNotEmpty) {
        try {
          final category = brands!.firstWhere(
            (cat) => cat.id.toString() == widget.brandController.text,
          );
          selectedBrandName = category.name;
          brandId = widget.brandController.text;
        } catch (e) {
          if (kDebugMode) {
            log('Category not found: $e');
          }
          selectedBrandName = null;
          brandId = null;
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
              "ماركة المنتج اذا وجد",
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

        brands == null || brands!.isEmpty || isLoading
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
                  ).copyWith(  color: Colors.grey),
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
                    value: brandId,
                    hint: Text(
                      "ادخل ماركة المنتج اذا وجد ",
                      style: AppStyle.styleRegular14(
                        context,
                      ).copyWith(  color: Colors.grey),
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
                          "ماركة أخرى",
                          style: AppStyle.styleRegular14(context).copyWith(
                           
                            color: Colors.black,
                          ),
                        ),
                      ),
                   
                      ...brands!.map((brand) {
                        return DropdownMenuItem<String>(
                          value: brand.id.toString(),
                          child: Text(
                            brand.name ?? '',
                            style: AppStyle.styleRegular14(context).copyWith(
                             
                              color: Colors.black,
                            ),
                          ),
                        );
                      }),
                    ],
                    onChanged: (String? newValue) {
                      setState(() {
                        brandId = newValue;

                     
                        if (newValue == "" || newValue == null) {
                          widget.brandController.text = "";
                          selectedBrandName = "ماركة أخرى";
                        } else {
                          widget.brandController.text = newValue;
                          selectedBrandName = brands!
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
