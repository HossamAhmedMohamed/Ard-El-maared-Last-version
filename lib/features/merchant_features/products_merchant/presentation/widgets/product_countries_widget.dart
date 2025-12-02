// lib/features/products/presentation/widgets/countries_for_shown_product_picker_field.dart

import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProductCountriesWidget extends StatefulWidget {
  final String? label;
  final List<String> initialCountryCodes;
  final Function(List<String> countryCodes)? onCountriesChanged;
  final bool isReadOnly; // Added to make it read-only

  const ProductCountriesWidget({
    super.key,
    this.label,
    this.initialCountryCodes = const [],
    this.onCountriesChanged,
    this.isReadOnly = false, // Default is editable
  });

  @override
  State<ProductCountriesWidget> createState() =>
      _ProductCountriesWidgetState();
}

class _ProductCountriesWidgetState
    extends State<ProductCountriesWidget> {
  final List<Map<String, String>> availableCountries = [
    {'name': 'الأردن', 'code': 'JO', 'phone': '+962', 'flag': '🇯🇴'},
    {'name': 'الإمارات', 'code': 'AE', 'phone': '+971', 'flag': '🇦🇪'},
    {'name': 'البحرين', 'code': 'BH', 'phone': '+973', 'flag': '🇧🇭'},
    {'name': 'الجزائر', 'code': 'DZ', 'phone': '+213', 'flag': '🇩🇿'},
    {'name': 'السعودية', 'code': 'SA', 'phone': '+966', 'flag': '🇸🇦'},
    {'name': 'العراق', 'code': 'IQ', 'phone': '+964', 'flag': '🇮🇶'},
    {'name': 'المغرب', 'code': 'MA', 'phone': '+212', 'flag': '🇲🇦'},
    {'name': 'مصر', 'code': 'EG', 'phone': '+20', 'flag': '🇪🇬'},
    {'name': 'تونس', 'code': 'TN', 'phone': '+216', 'flag': '🇹🇳'},
    {'name': 'سوريا', 'code': 'SY', 'phone': '+963', 'flag': '🇸🇾'},
    {'name': 'عُمان', 'code': 'OM', 'phone': '+968', 'flag': '🇴🇲'},
    {'name': 'فلسطين', 'code': 'PS', 'phone': '+970', 'flag': '🇵🇸'},
    {'name': 'قطر', 'code': 'QA', 'phone': '+974', 'flag': '🇶🇦'},
    {'name': 'الكويت', 'code': 'KW', 'phone': '+965', 'flag': '🇰🇼'},
    {'name': 'لبنان', 'code': 'LB', 'phone': '+961', 'flag': '🇱🇧'},
    {'name': 'ليبيا', 'code': 'LY', 'phone': '+218', 'flag': '🇱🇾'},
    {'name': 'اليمن', 'code': 'YE', 'phone': '+967', 'flag': '🇾🇪'},
    {'name': 'السودان', 'code': 'SD', 'phone': '+249', 'flag': '🇸🇩'},
    {'name': 'الصومال', 'code': 'SO', 'phone': '+252', 'flag': '🇸🇴'},
    {'name': 'جيبوتي', 'code': 'DJ', 'phone': '+253', 'flag': '🇩🇯'},
    {'name': 'موريتانيا', 'code': 'MR', 'phone': '+222', 'flag': '🇲🇷'},
    {'name': 'جزر القمر', 'code': 'KM', 'phone': '+269', 'flag': '🇰🇲'},
  ];

  List<Map<String, String>> selectedCountries = [];

  @override
  void initState() {
    super.initState();
    _initializeSelectedCountries();
  }

  void _initializeSelectedCountries() {
    if (widget.initialCountryCodes.isNotEmpty) {
      selectedCountries = availableCountries
          .where((country) => widget.initialCountryCodes.contains(country['code']))
          .toList();
    }
  }

  /// Returns list of selected country codes (e.g., ['JO', 'AE', 'SA'])
  List<String> getSelectedCountryCodes() {
    return selectedCountries.map((country) => country['code']!).toList();
  }

  /// Returns list of selected country names (e.g., ['الأردن', 'الإمارات', 'السعودية'])
  List<String> getSelectedCountryNames() {
    return selectedCountries.map((country) => country['name']!).toList();
  }

  /// Returns list of selected country phone codes (e.g., ['+962', '+971', '+966'])
  List<String> getSelectedPhoneCodes() {
    return selectedCountries.map((country) => country['phone']!).toList();
  }

  void _updateSelectedCountries() {
    if (widget.onCountriesChanged != null) {
      widget.onCountriesChanged!(getSelectedCountryCodes());
    }
  }

  void _addCountry(Map<String, String> country) {
    setState(() {
      selectedCountries.add(country);
      _updateSelectedCountries();
    });
  }

  void _removeCountry(Map<String, String> country) {
    setState(() {
      selectedCountries.remove(country);
      _updateSelectedCountries();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 10.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Label
          Row(
            children: [
              Text(
                widget.label ?? "اختر الدول التي تريد أن يظهر المنتج بها",
                style: AppStyle.styleRegular14(context).copyWith(
                  fontWeight: FontWeight.w500,
                  color: Colors.black,
                ),
              ),
              if (!widget.isReadOnly) ...[
                SizedBox(width: 5.w),
                Text(
                  '*',
                  style: AppStyle.styleRegular14(context).copyWith(
                    fontWeight: FontWeight.w500,
                    color: AppColors.primaryColor,
                  ),
                ),
              ],
            ],
          ),
          SizedBox(height: 8.h),
      
          // Country Display (Read-only or Editable)
          widget.isReadOnly ? _buildReadOnlyView() : _buildEditableView(),
        ],
      ),
    );
  }

  // Read-only view - just displays the countries without edit capability
  Widget _buildReadOnlyView() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h),
      width: double.infinity,
      decoration: BoxDecoration(
        border: Border.all(color: const Color(0xFFD1D1DB), width: 1.w),
        borderRadius: BorderRadius.circular(12.r),
        color: Colors.grey.shade50, // Light background to indicate read-only
      ),
      child: selectedCountries.isEmpty
          ? Text(
              'لا توجد دول محددة',
              style: AppStyle.styleRegular14(context).copyWith(
                color: Colors.grey.shade600,
              ),
            )
          : Wrap(
              spacing: 8.w,
              runSpacing: 8.h,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: selectedCountries.map((country) {
                return Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 8.w,
                    vertical: 4.h,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFDEEBFF),
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        country['flag']!,
                        style: TextStyle(fontSize: 16.sp),
                      ),
                      SizedBox(width: 6.w),
                      Text(
                        country['name']!,
                        style: AppStyle.styleRegular14(context).copyWith(
                          color: const Color(0xFF3F3F50),
                        ),
                      ),
                    ],
                  ),
                );
              }).toList(),
            ),
    );
  }

  // Editable view - allows adding/removing countries
  Widget _buildEditableView() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h),
      width: double.infinity,
      decoration: BoxDecoration(
        border: Border.all(color: const Color(0xFFD1D1DB), width: 1.w),
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: PopupMenuButton<Map<String, String>>(
        child: Row(
          children: [
            Expanded(
              child: Wrap(
                spacing: 8.w,
                runSpacing: 8.h,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  if (selectedCountries.isEmpty) ...[
                    Text(
                      'اختر الدول',
                      style: AppStyle.styleRegular14(context).copyWith(
                        color: Colors.grey.shade600,
                      ),
                    ),
                  ] else ...[
                    ...selectedCountries.map((country) {
                      return Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 8.w,
                          vertical: 4.h,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFFDEEBFF),
                          borderRadius: BorderRadius.circular(8.r),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              country['flag']!,
                              style: TextStyle(fontSize: 16.sp),
                            ),
                            SizedBox(width: 6.w),
                            Text(
                              country['name']!,
                              style: AppStyle.styleRegular14(context).copyWith(
                                color: const Color(0xFF3F3F50),
                              ),
                            ),
                            SizedBox(width: 6.w),
                            GestureDetector(
                              onTap: () => _removeCountry(country),
                              child: Icon(
                                Icons.close,
                                size: 16.sp,
                                color: const Color(0xFF8A8AA3),
                              ),
                            ),
                          ],
                        ),
                      );
                    }),
                    if (selectedCountries.length < availableCountries.length)
                      Icon(
                        Icons.add,
                        color: const Color(0xFF8A8AA3),
                        size: 20.sp,
                      ),
                  ],
                ],
              ),
            ),
            SizedBox(width: 8.w),
            Icon(
              Icons.keyboard_arrow_down,
              color: Colors.black,
              size: 20.sp,
            ),
          ],
        ),
        itemBuilder: (context) {
          return availableCountries.map((country) {
            bool isSelected = selectedCountries.any(
              (element) => element['code'] == country['code'],
            );
            return PopupMenuItem<Map<String, String>>(
              enabled: !isSelected,
              value: country,
              child: Opacity(
                opacity: isSelected ? 0.5 : 1.0,
                child: Row(
                  children: [
                    Text(
                      country['flag']!,
                      style: TextStyle(fontSize: 20.sp),
                    ),
                    SizedBox(width: 12.w),
                    Expanded(
                      child: Text(
                        country['name']!,
                        style: AppStyle.styleRegular13(context).copyWith(
                          color: Colors.black,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                    SizedBox(width: 8.w),
                    if (isSelected)
                      Icon(
                        Icons.check_circle,
                        color: AppColors.accentBlue,
                        size: 20.sp,
                      ),
                  ],
                ),
              ),
            );
          }).toList();
        },
        onSelected: (Map<String, String> country) {
          _addCountry(country);
        },
      ),
    );
  }
}