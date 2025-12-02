import 'package:ardualmuearid/config/widgets/custom_text_form_field.dart';
import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class BuildFormLabeled extends StatelessWidget {
  const BuildFormLabeled({
    super.key,
    required this.label,
    required this.hintText,
    this.suffixIcon,
    this.controller,
    this.isShownIcon,
    this.style, this.validator, this.onChanged,
    this.maxLines,
    this.obscureText,
    this.keyboardType,


  });
  final TextStyle? style;
  final String label;
  final String hintText;
  final Widget? suffixIcon;
  final TextEditingController? controller;
  final bool? isShownIcon;
  final String? Function(String?)? validator;
  final Function(String)? onChanged;
  final bool? obscureText;
  final int? maxLines;
  final TextInputType? keyboardType;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              label,
              style:
                  style ??
                  AppStyle.styleRegular14(context).copyWith(
                    fontWeight: FontWeight.w500,
                    fontFamily: "IBM Plex Sans Arabic",
                    color: AppColors.black,
                  ),
            ),
            (isShownIcon ?? true) ? SizedBox(width: 5.w) : const SizedBox(),

            (isShownIcon ?? true)
                ? Text(
                    "*",
                    style: AppStyle.styleRegular14(context).copyWith(
                      fontWeight: FontWeight.w500,
                      fontFamily: "IBM Plex Sans Arabic",
                      color: AppColors.primaryColor,
                    ),
                  )
                : const SizedBox(),
          ],
        ),
        SizedBox(height: 8.h),
        CustomTextFormField(
          keyboardType: keyboardType,
          maxLines: maxLines,
          suffixIcon: suffixIcon,
          onChanged: onChanged,
          controller: controller,
          obscureText: obscureText ?? false,
          hintText: hintText,
          style: style,
          validator: validator ,
        ),
      ],
    );
  }
}

class BuildPasswordLabeled extends StatefulWidget {
  const BuildPasswordLabeled({super.key, this.controller, this.style, this.hintstyle, this.text, this.hintText, this.validator});
  final TextEditingController? controller;
  final TextStyle? style;
  final TextStyle? hintstyle;
  final String? text;
  final String? hintText;
  final String? Function(String?)? validator;
  @override
  State<BuildPasswordLabeled> createState() => _BuildPasswordLabeledState();
}

class _BuildPasswordLabeledState extends State<BuildPasswordLabeled> {
  bool isHidden = true;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              widget.text ?? "كلمة المرور",
              style: widget.style ?? AppStyle.styleRegular14(context).copyWith(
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
          style: widget.style,
          controller: widget.controller,
          maxLines: 1,
          hintText: widget.hintText ?? "ادخل كلمة المرور",
          obscureText: isHidden,
          suffixIcon: GestureDetector(
            onTap: () {
              setState(() {
                isHidden = !isHidden;
              });
            },
            child: Icon(
              !isHidden ? Icons.visibility_off : Icons.visibility,
              color: AppColors.grayA6,
            ),
          ),
          validator: widget.validator,
        ),
      ],
    );
  }
}
