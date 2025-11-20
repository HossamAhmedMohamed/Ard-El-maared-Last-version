import 'package:ardualmuearid/config/widgets/countries.dart';
import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:country_state_city/country_state_city.dart' as csc;

class CountriesAndGovernoratesFields extends StatefulWidget {
  const CountriesAndGovernoratesFields({
    super.key,
    this.onCountriesChanged,
    this.onStatesChanged,
  });
  final Function(List<Map<String, String>>)? onCountriesChanged;
  final Function(List<Map<String, String>>)? onStatesChanged;
  @override
  State<CountriesAndGovernoratesFields> createState() =>
      _CountriesAndGovernoratesFieldsState();
}

class _CountriesAndGovernoratesFieldsState
    extends State<CountriesAndGovernoratesFields> {
  List<Map<String, String>> selectedCountries = [];
  List<Map<String, String>> selectedStates = [];

  List<csc.Country> availableCountries = [];
  List<MapEntry<String, String>> availableStates = [];

  String? lastSelectedCountryCode;
  String? lastSelectedCountryName;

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
    setState(() {});
  }

  List<Map<String, String>> getSelectedCountryCodes() {
    return selectedCountries.map((country) {
      return {'code': country['code']!, 'name': country['name']!};
    }).toList();
  }

  List<Map<String, String>> getSelectedStatesCodes() {
    return selectedStates.map((state) {
      return {
        'countryCode': state['countryCode']!,
        'stateCode': state['code']!,
        'stateName': state['name']!,
      };
    }).toList();
  }

  void _notifyCountriesChanged() {
    if (widget.onCountriesChanged != null) {
      widget.onCountriesChanged!(selectedCountries);
    }
  }

  void _notifyStatesChanged() {
    if (widget.onStatesChanged != null) {
      widget.onStatesChanged!(selectedStates);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildCountriesField(),

        SizedBox(height: 40.h),

        _buildStatesField(),
      ],
    );
  }

  Widget _buildCountriesField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "اختر الدول التي تريد ان يظهر المنتج بها",
          style: AppStyle.styleRegular16(context).copyWith(
            fontWeight: FontWeight.w500,
            color: Colors.black,
            fontFamily: "Almarai",
          ),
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
                                  style: AppStyle.styleRegular14(context)
                                      .copyWith(
                                        fontFamily: "Almarai",
                                        color: const Color(0xFF3F3F50),
                                      ),
                                ),
                                SizedBox(width: 8.w),
                                GestureDetector(
                                  onTap: () {
                                    setState(() {
                                      String countryCode = country['code']!;
                                      selectedCountries.remove(country);

                                      selectedStates.removeWhere(
                                        (state) =>
                                            state['countryCode'] == countryCode,
                                      );

                                      if (lastSelectedCountryCode ==
                                          countryCode) {
                                        if (selectedCountries.isNotEmpty) {
                                          lastSelectedCountryCode =
                                              selectedCountries.last['code'];
                                          lastSelectedCountryName =
                                              selectedCountries.last['name'];
                                          _loadStates(lastSelectedCountryCode!);
                                        } else {
                                          lastSelectedCountryCode = null;
                                          lastSelectedCountryName = null;
                                          availableStates = [];
                                        }
                                      }

                                       _notifyCountriesChanged();
                                      _notifyStatesChanged();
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
                      if (selectedCountries.isEmpty)
                        Text(
                          'اختر الدول',
                          style: AppStyle.styleRegular14(context).copyWith(
                            fontFamily: "Almarai",
                            color: Colors.black,
                          ),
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
                String countryName = countries[country.isoCode] ?? country.name;
                bool isSelected = selectedCountries.any(
                  (element) => element['code'] == country.isoCode,
                );

                return PopupMenuItem<Map<String, String>>(
                  value: {
                    'name': countryName,
                    'code': country.isoCode,
                    'flag': country.flag,
                  },
                  child: Row(
                    children: [
                      Text(country.flag, style: TextStyle(fontSize: 20.sp)),
                      SizedBox(width: 12.w),
                      Expanded(
                        child: Text(
                          countryName,
                          style: AppStyle.styleRegular13(context).copyWith(
                            fontFamily: "Almarai",
                            color: Colors.black,
                          ),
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
                  (element) => element['code'] == country['code'],
                );

                if (!isAlreadySelected) {
                  selectedCountries.add(country);

                  lastSelectedCountryCode = country['code'];
                  lastSelectedCountryName = country['name'];

                  _loadStates(country['code']!);

                   _notifyCountriesChanged();
                }
              });
            },
          ),
        ),
      ],
    );
  }

  Widget _buildStatesField() {
    bool isEnabled = selectedCountries.isNotEmpty;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "اختر المحافظات${lastSelectedCountryName != null ? ' ($lastSelectedCountryName)' : ''}",
          style: AppStyle.styleRegular16(context).copyWith(
            fontWeight: FontWeight.w500,
            fontFamily: "Almarai",
            color: isEnabled ? Colors.black : Colors.grey,
          ),
        ),
        SizedBox(height: 8.h),
        Opacity(
          opacity: isEnabled ? 1.0 : 0.5,
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h),
            width: double.infinity,
            decoration: BoxDecoration(
              color: isEnabled ? Colors.white : Colors.grey[100],
              border: Border.all(
                color: isEnabled ? const Color(0xFFD1D1DB) : Colors.grey[300]!,
                width: 1.w,
              ),
              borderRadius: BorderRadius.circular(12.r),
            ),
            child: PopupMenuButton<Map<String, String>>(
              enabled: isEnabled,
              child: Row(
                children: [
                  Expanded(
                    child: Wrap(
                      spacing: 8.w,
                      runSpacing: 8.h,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        if (selectedStates.isNotEmpty) ...[
                          ...selectedStates.map((state) {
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
                                    state['name']!,
                                    style: AppStyle.styleRegular14(context)
                                        .copyWith(
                                          fontFamily: "Almarai",
                                          color: const Color(0xFF3F3F50),
                                        ),
                                  ),
                                  SizedBox(width: 8.w),
                                  GestureDetector(
                                    onTap: () {
                                      setState(() {
                                        selectedStates.remove(state);
                                        _notifyStatesChanged();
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
                        if (selectedStates.isEmpty)
                          Text(
                            isEnabled ? 'اختر المحافظات' : 'اختر دولة أولاً',
                            style: AppStyle.styleRegular14(context).copyWith(
                              color: isEnabled ? Colors.black : Colors.grey,
                              fontFamily: "Almarai",
                            ),
                          ),
                      ],
                    ),
                  ),
                  SizedBox(width: 8.w),
                  Icon(
                    Icons.keyboard_arrow_down,
                    color: isEnabled ? Colors.black : Colors.grey,
                    size: 20.sp,
                  ),
                ],
              ),
              itemBuilder: (context) {
                if (!isEnabled || availableStates.isEmpty) {
                  return [
                    PopupMenuItem<Map<String, String>>(
                      enabled: false,
                      child: Text(
                        'لا توجد محافظات متاحة',
                        style: AppStyle.styleRegular13(
                          context,
                        ).copyWith(color: Colors.grey),
                      ),
                    ),
                  ];
                }

                return availableStates.map((state) {
                  bool isSelected = selectedStates.any(
                    (element) =>
                        element['code'] == state.key &&
                        element['countryCode'] == lastSelectedCountryCode,
                  );

                  return PopupMenuItem<Map<String, String>>(
                    value: {
                      'name': state.value,
                      'code': state.key,
                      'countryCode': lastSelectedCountryCode!,
                    },
                    child: Row(
                      children: [
                        Expanded(
                          child: Text(
                            state.value,
                            style: AppStyle.styleRegular13(context).copyWith(
                              fontFamily: "Almarai",
                              color: Colors.black,
                            ),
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
              onSelected: (Map<String, String> state) {
                setState(() {
                  bool isAlreadySelected = selectedStates.any(
                    (element) =>
                        element['code'] == state['code'] &&
                        element['countryCode'] == state['countryCode'],
                  );

                  if (!isAlreadySelected) {
                    selectedStates.add(state);
                    _notifyStatesChanged();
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
