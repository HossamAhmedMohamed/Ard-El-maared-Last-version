import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ColorPickerField extends StatefulWidget {
  const ColorPickerField({super.key});

  @override
  State<ColorPickerField> createState() => _ColorPickerFieldState();
}

class _ColorPickerFieldState extends State<ColorPickerField> {
  final Map<String, String> availableColors = {
    'أحمر': '#FF0000',
    'أزرق': '#0000FF',
    'أخضر': '#00FF00',
    'أصفر': '#FFFF00',
    'برتقالي': '#FFA500',
    'بنفسجي': '#800080',
    'وردي': '#FFC0CB',
    'بني': '#A52A2A',
    'رمادي': '#808080',
    'أسود': '#000000',
    'أبيض': '#FFFFFF',
    'سماوي': '#87CEEB',
    'كحلي': '#000080',
    'ذهبي': '#FFD700',
    'فضي': '#C0C0C0',
  };

  List<MapEntry<String, String>> selectedColors = [];

  Color hexToColor(String hexCode) {
    return Color(int.parse(hexCode.replaceFirst('#', '0xFF')));
  }

  List<String> getSelectedColorCodes() {
    return selectedColors.map((entry) => entry.value).toList();
  }

  List<String> getSelectedColorNames() {
    return selectedColors.map((entry) => entry.key).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "تحديد الالوان المتوفره للمنتج اذا وجد",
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
          child: PopupMenuButton<MapEntry<String, String>>(
            child: Row(
              children: [
                Expanded(
                  child: Wrap(
                    spacing: 8.w,
                    runSpacing: 8.h,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      if (selectedColors.isNotEmpty) ...[
                        ...selectedColors.map((colorEntry) {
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
                                Container(
                                  width: 15.w,
                                  height: 15.h,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: hexToColor(colorEntry.value),
                                  ),
                                ),
                                SizedBox(width: 8.w),
                                Text(
                                  colorEntry.key,
                                  style: AppStyle.styleRegular14(
                                    context,
                                  ).copyWith(color: const Color(0xFF3F3F50)),
                                ),

                                SizedBox(width: 8.w),

                                GestureDetector(
                                  onTap: () {
                                    setState(() {
                                      selectedColors.remove(colorEntry);
                                    });
                                  },
                                  child: Icon(Icons.close, size: 16.sp, color: const Color(0xFF8A8AA3)),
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
                        'اختر لون',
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
              return availableColors.entries.map((entry) {
                bool isSelected = selectedColors.any(
                  (element) => element.key == entry.key,
                );
                return PopupMenuItem<MapEntry<String, String>>(
                  value: entry,
                  child: Row(
                    children: [
                      Container(
                        width: 24.w,
                        height: 24.h,
                        decoration: BoxDecoration(
                          color: hexToColor(entry.value),
                          shape: BoxShape.circle,
                        ),
                      ),
                      SizedBox(width: 12.w),

                      Expanded(
                        child: Text(
                          entry.key,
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
            onSelected: (MapEntry<String, String> colorEntry) {
              setState(() {
                bool isAlreadySelected = selectedColors.any(
                  (element) =>
                      element.key == colorEntry.key ||
                      element.value == colorEntry.value,
                );

                if (!isAlreadySelected) {
                  selectedColors.add(colorEntry);
                }
              });
            },
          ),
        ),

        // const SizedBox(height: 16),
        // ElevatedButton(
        //   onPressed: () {
        //     log('Selected Color Codes: ${getSelectedColorCodes()}');
        //     log('Selected Color Names: ${getSelectedColorNames()}');

        //   },
        //   child: const Text('عرض الألوان المختارة'),
        // ),
      ],
    );
  }
}
