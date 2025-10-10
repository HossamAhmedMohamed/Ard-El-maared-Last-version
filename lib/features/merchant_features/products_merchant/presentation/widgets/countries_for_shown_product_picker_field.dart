import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CountriesForShownProductPickerField extends StatefulWidget {
  const CountriesForShownProductPickerField({super.key, this.label});
  final String? label;
  @override
  State<CountriesForShownProductPickerField> createState() =>
      _CountriesForShownProductPickerFieldState();
}

class _CountriesForShownProductPickerFieldState
    extends State<CountriesForShownProductPickerField> {
  final List<Map<String, String>> availableCountries = [
    {'name': 'الأردن', 'code': '+962', 'flag': '🇯🇴'},
    {'name': 'الإمارات', 'code': '+971', 'flag': '🇦🇪'},
    {'name': 'البحرين', 'code': '+973', 'flag': '🇧🇭'},
    {'name': 'الجزائر', 'code': '+213', 'flag': '🇩🇿'},
    {'name': 'السعودية', 'code': '+966', 'flag': '🇸🇦'},
    {'name': 'العراق', 'code': '+964', 'flag': '🇮🇶'},
    {'name': 'المغرب', 'code': '+212', 'flag': '🇲🇦'},
    {'name': 'مصر', 'code': '+20', 'flag': '🇪🇬'},
    {'name': 'تونس', 'code': '+216', 'flag': '🇹🇳'},
    {'name': 'سوريا', 'code': '+963', 'flag': '🇸🇾'},
    {'name': 'عُمان', 'code': '+968', 'flag': '🇴🇲'},
    {'name': 'فلسطين', 'code': '+970', 'flag': '🇵🇸'},
    {'name': 'قطر', 'code': '+974', 'flag': '🇶🇦'},
    {'name': 'الكويت', 'code': '+965', 'flag': '🇰🇼'},
    {'name': 'لبنان', 'code': '+961', 'flag': '🇱🇧'},
  ];

  List<Map<String, String>> selectedCountries = [];

  List<String> getSelectedCountryCodes() {
    return selectedCountries.map((country) => country['code']!).toList();
  }

  List<String> getSelectedCountryNames() {
    return selectedCountries.map((country) => country['name']!).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          widget.label ?? "اختر الدول التي تريد ان يظهر المنتج بها",
          style: AppStyle.styleRegular14(
            context,
          ).copyWith(fontWeight: FontWeight.w500, color: Colors.black),
        ),
        SizedBox(height: 8.h),
        Container(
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
                      if (selectedCountries.isNotEmpty) ...[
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
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  country['flag']!,
                                  style: TextStyle(fontSize: 16.sp),
                                ),
                                SizedBox(width: 4.w),
                                Text(
                                  country['name']!,
                                  style: AppStyle.styleRegular14(
                                    context,
                                  ).copyWith(color: const Color(0xFF3F3F50)),
                                ),
                                SizedBox(width: 8.w),
                                GestureDetector(
                                  onTap: () {
                                    setState(() {
                                      selectedCountries.remove(country);
                                    });
                                  },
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
                        Icon(
                          Icons.add,
                          color: const Color(0xFF8A8AA3),
                          size: 20.sp,
                        ),
                      ],
                      Text(
                        'اختر الدول',
                        style: AppStyle.styleRegular14(
                          context,
                        ).copyWith(color: Colors.black),
                      ),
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
                  (element) => element['name'] == country['name'],
                );
                return PopupMenuItem<Map<String, String>>(
                  value: country,
                  child: Row(
                    children: [
                      Text(country['flag']!, style: TextStyle(fontSize: 20.sp)),
                      SizedBox(width: 12.w),
                      Expanded(
                        child: Text(
                          country['name']!,
                          style: AppStyle.styleRegular13(
                            context,
                          ).copyWith(color: Colors.black),
                        ),
                      ),
                      const SizedBox(width: 8),
                      if (isSelected)
                        Icon(
                          Icons.check,
                          color: AppColors.accentBlue,
                          size: 20.sp,
                        ),
                    ],
                  ),
                );
              }).toList();
            },
            onSelected: (Map<String, String> country) {
              setState(() {
                bool isAlreadySelected = selectedCountries.any(
                  (element) => element['name'] == country['name'],
                );

                if (!isAlreadySelected) {
                  selectedCountries.add(country);
                }
              });
            },
          ),
        ),

        // يمكنك إلغاء التعليق لاختبار النتائج
        // const SizedBox(height: 16),
        // ElevatedButton(
        //   onPressed: () {
        //     log('Selected Country Codes: ${getSelectedCountryCodes()}');
        //     log('Selected Country Names: ${getSelectedCountryNames()}');
        //   },
        //   child: const Text('عرض الدول المختارة'),
        // ),
      ],
    );
  }
}
