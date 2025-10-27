import 'package:ardualmuearid/config/widgets/custom_text_form_field.dart';
import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PhoneFormField extends StatefulWidget {
  final TextEditingController phoneController;
  final String? text;
  final String? Function(String?)? validator;
  const PhoneFormField({super.key, required this.phoneController, this.text, this.validator});

  @override
  State<PhoneFormField> createState() => _PhoneFormFieldState();
}

class _PhoneFormFieldState extends State<PhoneFormField> {
  String selectedCountryCode = '+20';

  final List<Map<String, String>> arabCountries = [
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

  final TextEditingController controller = TextEditingController();

  String get fullPhoneNumber => '$selectedCountryCode${controller.text}';

  // @override
  // void initState() {
  //   super.initState();

  //   controller.addListener(() {
  //     widget.phoneController.text = fullPhoneNumber;
  //   });
  // }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              widget.text ?? "رقم الهاتف",
              style: AppStyle.styleRegular14(context).copyWith(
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
        CustomTextFormField(
          validator: widget.validator ,
          controller: controller,
          keyboardType: TextInputType.phone,

          hintText: "ادخل رقم الهاتف",
          prefixIcon: Container(
            padding: EdgeInsets.only(right: 3.w),
            child: DropdownButtonHideUnderline(
              child: DropdownButton<String>(
                icon: const SizedBox.shrink(),
                alignment: AlignmentGeometry.centerLeft,
                value: selectedCountryCode,
                items: arabCountries.map((country) {
                  return DropdownMenuItem<String>(
                    value: country['code'],
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          country['flag']!,
                          style: const TextStyle(fontSize: 20),
                        ),
                        SizedBox(width: 4.w),
                        Icon(
                          Icons.keyboard_arrow_down_rounded,
                          size: 16.sp,
                          color: const Color(0xFF6C6C89),
                        ),

                        SizedBox(width: 4.w),
                        Text(
                          "(${country['code']!})",
                          style: AppStyle.styleRegular15(
                            context,
                          ).copyWith(color: const Color(0xFF6C6C89)),
                        ),
                      ],
                    ),
                  );
                }).toList(),
                onChanged: (value) {
                  setState(() {
                    selectedCountryCode = value!;
                  });

                  // _updatePhoneNumber();
                },
              ),
            ),
          ),

          onChanged: (value) {
            widget.phoneController.text = fullPhoneNumber;
          },
        ),
      ],
    );
  }
}
