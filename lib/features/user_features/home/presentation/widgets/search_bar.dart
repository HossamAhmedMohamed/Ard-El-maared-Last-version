import 'package:ardualmuearid/config/widgets/custom_text_form_field.dart';
import 'package:ardualmuearid/core/utils/app_images.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class SearchAppBar extends StatelessWidget {
  const SearchAppBar({
    super.key,
    this.searchController,
    this.onChanged,
    this.readOnly,
    this.onTap,
    this.hintText,
    this.isShownSuffixIcon,
  });

  final TextEditingController? searchController;
  final void Function(String)? onChanged;
  final String? hintText;
  final Widget? isShownSuffixIcon;
  final bool? readOnly;
  final VoidCallback? onTap;
  @override
  Widget build(BuildContext context) {
    return CustomTextFormField(
      onTap: onTap,
      onChanged: onChanged,
      controller: searchController,
      hintText: hintText ?? "هل تبحث عن منصة معينة ؟",
      readOnly: readOnly,
      prefixIcon: Padding(
        padding: EdgeInsets.symmetric(horizontal: 10.w),
        child: SvgPicture.asset(Assets.imagesSearch, width: 24.w, height: 24.h),
      ),

      // suffixIcon: isShownSuffixIcon ?? Padding(
      //   padding: EdgeInsets.all(12.w),
      //   child: SvgPicture.asset(
      //     Assets.imagesQrCodeSearch,
      //     width: 24.w,
      //     height: 24.h,
      //   ),
      // ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12.r),
        borderSide: BorderSide(color: Colors.grey.shade300, width: 1.w),
      ),
    );
  }
}
