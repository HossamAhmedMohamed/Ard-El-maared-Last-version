// country_state_city_widget.dart
import 'dart:developer';
import 'package:ardualmuearid/config/widgets/countries.dart';
import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:flutter/material.dart';
import 'package:country_state_city/country_state_city.dart' as csc;
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CountryStateCityWidget extends StatefulWidget {
  final TextEditingController countryController;
  final TextEditingController stateController;
  final String? countryLabel;
  final String? stateLabel;
  final String? stateHint;
  final String? stateValidator;
  final TextStyle? labelStyle;
  final TextStyle? hintStyle;

  const CountryStateCityWidget({
    super.key,
    required this.countryController,
    required this.stateController,
    this.countryLabel,
    this.stateLabel,
    this.stateHint,
    this.labelStyle,
    this.hintStyle,
    this.stateValidator,
  });

  @override
  State<CountryStateCityWidget> createState() => _CountryStateCityWidgetState();
}

class _CountryStateCityWidgetState extends State<CountryStateCityWidget> {
  String? selectedCountry;
  String? selectedState;

  List<csc.Country> availableCountries = [];
  List<MapEntry<String, String>> availableStates = [];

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

    selectedState = null;
    widget.stateController.clear();
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Country Dropdown
        Row(
          children: [
            Text(
              widget.countryLabel ?? "اختر الدولة",
              style:
                  widget.labelStyle ??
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
          style:
              widget.hintStyle ??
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

        // State/City Dropdown
        Row(
          children: [
            Text(
              widget.stateLabel ?? "اختر المدينة",
              style:
                  widget.labelStyle ??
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
          // padding: EdgeInsets.zero,
          style:
              widget.hintStyle ??
              AppStyle.styleRegular14(context).copyWith(color: AppColors.black),
          icon: const Icon(Icons.keyboard_arrow_down),
          initialValue: selectedState,
          decoration: InputDecoration(
            hintText: widget.stateHint ?? "اختر المدينة",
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
              return widget.stateValidator ?? "من فضلك اختر المدينة";
            }
            return null;
          },
          onChanged: selectedCountry == null
              ? null
              : (value) {
                  setState(() {
                    selectedState = value;

                    widget.stateController.text = value!;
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
      ],
    );
  }
}
