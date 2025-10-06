import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SizePickerField extends StatefulWidget {
  const SizePickerField({super.key});

  @override
  State<SizePickerField> createState() => _SizePickerFieldState();
}

class _SizePickerFieldState extends State<SizePickerField> {
  final Map<String, List<String>> availableSizes = {
    'مقاسات حروف': ['XS', 'S', 'M', 'L', 'XL', '2XL', '3XL', '4XL', '5XL'],
    'مقاسات أرقام': [
      '28',
      '29',
      '30',
      '31',
      '32',
      '33',
      '34',
      '35',
      '36',
      '37',
      '38',
      '39',
      '40',
      '41',
      '42',
      '43',
      '44',
      '45',
      '46',
    ],
  };

  List<String> selectedSizes = [];

  List<String> getSelectedSizes() {
    return selectedSizes;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "تحديد المقاسات المتوفره للمنتج اذا وجد",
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
          child: PopupMenuButton<String>(
            child: Row(
              children: [
                Expanded(
                  child: Wrap(
                    spacing: 8.w,
                    runSpacing: 8.h,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      if (selectedSizes.isNotEmpty) ...[
                        ...selectedSizes.map((size) {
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
                                  size,
                                  style: AppStyle.styleRegular14(
                                    context,
                                  ).copyWith(color: const Color(0xFF3F3F50)),
                                ),
                                SizedBox(width: 8.w),
                                GestureDetector(
                                  onTap: () {
                                    setState(() {
                                      selectedSizes.remove(size);
                                    });
                                  },
                                  child: Icon(Icons.close, size: 16.sp, color: const Color(0xFF8A8AA3),),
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
                        'اختر مقاس',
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
              List<PopupMenuEntry<String>> menuItems = [];

              availableSizes.forEach((category, sizes) {
                menuItems.add(
                  PopupMenuItem<String>(
                    enabled: false,
                    child: Text(
                      category,
                      style: AppStyle.styleRegular14(context).copyWith(
                        fontWeight: FontWeight.bold,
                        color: AppColors.accentBlue,
                      ),
                    ),
                  ),
                );

                for (var size in sizes) {
                  bool isSelected = selectedSizes.contains(size);
                  menuItems.add(
                    PopupMenuItem<String>(
                      value: size,
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(
                              size,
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
                    ),
                  );
                }

                if (category != availableSizes.keys.last) {
                  menuItems.add(const PopupMenuDivider());
                }
              });

              return menuItems;
            },
            onSelected: (String size) {
              setState(() {
                if (!selectedSizes.contains(size)) {
                  selectedSizes.add(size);
                }
              });
            },
          ),
        ),
      ],
    );
  }
}
