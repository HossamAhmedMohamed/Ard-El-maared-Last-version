// country_state_city_widget.dart
import 'dart:developer';
import 'package:ardualmuearid/config/widgets/countries.dart';
import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:flutter/material.dart';
import 'package:country_state_city/country_state_city.dart' as csc;
import 'package:flutter_screenutil/flutter_screenutil.dart';

class GetCountriesAndCitiesAndStatesForShipping extends StatefulWidget {
  final TextEditingController countryController;
  final TextEditingController stateController;
  final TextEditingController cityController;
  final String? countryLabel;
  final String? stateLabel;
  final String? stateHint;
  final String? stateValidator;
  final TextStyle? labelStyle;
  final TextStyle? hintStyle;

  const GetCountriesAndCitiesAndStatesForShipping({
    super.key,
    required this.countryController,
    required this.stateController,
    required this.cityController,
    this.countryLabel,
    this.stateLabel,
    this.stateHint,
    this.stateValidator,
    this.labelStyle,
    this.hintStyle,
  });

  @override
  State<GetCountriesAndCitiesAndStatesForShipping> createState() =>
      _CountryStateCityWidgetState();
}

class _CountryStateCityWidgetState
    extends State<GetCountriesAndCitiesAndStatesForShipping> {
  String? selectedCountry;
  String? selectedState;
  // String? selectedCity; // لم نعد بحاجة إليه

  List<csc.Country> availableCountries = [];
  List<MapEntry<String, String>> availableStates = [];
  // List<csc.City> cities = []; // لم نعد بحاجة إليها

  @override
  void initState() {
    super.initState();
    _loadCountries();
  }

  void _loadCountries() async {
    List<csc.Country> allCountries = await csc.getAllCountries();

    availableCountries = allCountries.where((country) {
      return countries.containsKey(country.isoCode);
    }).toList();

    availableCountries.sort(
      (a, b) => countries[a.isoCode]!.compareTo(countries[b.isoCode]!),
    );

    setState(() {});
  }

  void _loadStates(String countryCode) {
    if (arabicStates.containsKey(countryCode)) {
      availableStates = arabicStates[countryCode]!.entries.toList();
      availableStates.sort((a, b) => a.value.compareTo(b.value));
    } else {
      availableStates = [];
    }
    
    // عند تغيير الدولة، قم بإفراغ حقول المحافظة والمدينة
    setState(() {
      selectedState = null;
      widget.stateController.clear();
      widget.cityController.clear();
    });
  }

  // لم نعد بحاجة لهذه الدالة
  // void _loadCities(String countryCode, String stateCode) async { ... }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Country Dropdown (بدون تغيير)
        Row(
          children: [
            Text(
              widget.countryLabel ?? "اختر الدولة",
              style: widget.labelStyle ??
                  AppStyle.styleRegular14(context).copyWith(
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
        DropdownButtonFormField<String>(
          icon: const Icon(Icons.keyboard_arrow_down),
          initialValue: selectedCountry,
          style: widget.hintStyle ??
              AppStyle.styleRegular14(context).copyWith(color: AppColors.black),
          decoration: InputDecoration(
            hintText: "اختر الدولة",
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.r),
              borderSide: BorderSide(color: Colors.grey.shade300, width: 1.w),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.r),
              borderSide: BorderSide(color: Colors.grey.shade300, width: 1.w),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.r),
              borderSide: BorderSide(color: AppColors.accentBlue, width: 2.w),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.r),
              borderSide: BorderSide(color: Colors.red, width: 1.w),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.r),
              borderSide: BorderSide(color: Colors.red, width: 2.w),
            ),
            contentPadding: EdgeInsets.symmetric(
              horizontal: 10.w,
              vertical: 12.h,
            ),
          ),
          isExpanded: true,
          validator: (value) {
            if (value == null || value.isEmpty) {
              return "من فضلك اختر الدولة";
            }
            return null;
          },
          onChanged: (value) {
            setState(() {
              selectedCountry = value;
              widget.countryController.text = value!;
              log('Country Code: ${widget.countryController.text}');
            });
            if (value != null) {
              _loadStates(value);
            }
          },
          items: availableCountries.map((country) {
            return DropdownMenuItem(
              value: country.isoCode,
              child: Row(
                children: [
                  Container(
                    width: 32,
                    height: 24,
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey.shade300),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Center(
                      child: Text(
                        country.flag,
                        style: const TextStyle(fontSize: 16),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      countries[country.isoCode] ?? country.name,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            );
          }).toList(),
        ),

        SizedBox(height: 25.h),

        // State/City Dropdown (بدون تغيير)
        Row(
          children: [
            Text(
              widget.stateLabel ?? "اختر المحافظة",
              style: widget.labelStyle ??
                  AppStyle.styleRegular14(context).copyWith(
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

        // State Dropdown
        DropdownButtonFormField<String>(
          icon: const Icon(Icons.keyboard_arrow_down),
          initialValue: selectedState,
          style: widget.hintStyle ??
              AppStyle.styleRegular14(context).copyWith(color: AppColors.black),
          decoration: InputDecoration(
            hintText: "اختر المحافظة",
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.r),
              borderSide: BorderSide(color: Colors.grey.shade300, width: 1.w),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.r),
              borderSide: BorderSide(color: Colors.grey.shade300, width: 1.w),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.r),
              borderSide: BorderSide(color: AppColors.accentBlue, width: 2.w),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.r),
              borderSide: BorderSide(color: Colors.red, width: 1.w),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.r),
              borderSide: BorderSide(color: Colors.red, width: 2.w),
            ),
            contentPadding: EdgeInsets.symmetric(
              horizontal: 10.w,
              vertical: 12.h,
            ),
          ),
          isExpanded: true,
          validator: (value) {
            if (selectedCountry != null && (value == null || value.isEmpty)) {
              return "من فضلك اختر المحافظة";
            }
            return null;
          },
          onChanged: selectedCountry == null
              ? null
              : (value) {
                  setState(() {
                    selectedState = value;
                    widget.stateController.text = value!;
                    widget.cityController.clear(); // أفرغ حقل المدينة عند تغيير المحافظة
                    log('State Code: ${widget.stateController.text}');
                  });
                },
          items: availableStates.map((state) {
            return DropdownMenuItem(
              value: state.key,
              child: Text(state.value, overflow: TextOverflow.ellipsis),
            );
          }).toList(),
        ),

        SizedBox(height: 25.h),

        // ==== بداية التغيير ====

        // City Label
        Row(
          children: [
            Text(
              "المدينة / المنطقة",
              style: widget.labelStyle ??
                  AppStyle.styleRegular14(context).copyWith(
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

        // City TextFormField
        TextFormField(
          controller: widget.cityController,
          // اجعل الحقل غير فعال إذا لم يتم اختيار محافظة
          enabled: selectedState != null,
          style: widget.hintStyle ??
              AppStyle.styleRegular14(context).copyWith(color: AppColors.black),
          decoration: InputDecoration(
            hintText: "ادخل اسم المدينة أو المنطقة",
            // نفس الـ decoration المستخدم في الحقول الأخرى للحفاظ على التناسق
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.r),
              borderSide: BorderSide(color: Colors.grey.shade300, width: 1.w),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.r),
              borderSide: BorderSide(color: Colors.grey.shade300, width: 1.w),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.r),
              borderSide: BorderSide(color: AppColors.accentBlue, width: 2.w),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.r),
              borderSide: BorderSide(color: Colors.red, width: 1.w),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.r),
              borderSide: BorderSide(color: Colors.red, width: 2.w),
            ),
            contentPadding: EdgeInsets.symmetric(
              horizontal: 10.w,
              vertical: 12.h,
            ),
          ),
          validator: (value) {
            // التحقق مطلوب فقط إذا تم اختيار محافظة
            if (selectedState != null && (value == null || value.trim().isEmpty)) {
              return "من فضلك أدخل اسم المدينة";
            }
            return null;
          },
        ),
        // ==== نهاية التغيير ====
      ],
    );
  }
}