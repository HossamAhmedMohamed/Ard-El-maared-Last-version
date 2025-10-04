import 'package:ardualmuearid/core/utils/app_images.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class SocialLoginSection extends StatelessWidget {
  const SocialLoginSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(child: Divider(color: Colors.grey.shade300, thickness: 1)),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: Text(
                'أو تسجيل الدخول باستخدام',
                style: AppStyle.styleRegular14(
                  context,
                ).copyWith(color: Colors.black),
              ),
            ),
            Expanded(child: Divider(color: Colors.grey.shade300, thickness: 1)),
          ],
        ),

        SizedBox(height: 15.h),
        Row(
          children: [
            Expanded(
              child: _buildSocialButton(
                image: Assets.imagesLogosFacebook,
                text: 'Facebook',
                context: context,
                onPressed: () {},
              ),
            ),

            SizedBox(width: 12.w),

            Expanded(
              child: _buildSocialButton(
                image: Assets.imagesGoogleLogo,
                text: 'Google',
                context: context,
                onPressed: () {},
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildSocialButton({
    required String image,
    required String text,
    required VoidCallback onPressed,
    required BuildContext context,
  }) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 12.h),
      decoration: BoxDecoration(
        border: Border.all(color: const Color(0xFFECECEC), width: 1),
        borderRadius: BorderRadius.circular(8.r),
        color: Colors.white,
      ),
      child: InkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(8.r),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              text,
              style: AppStyle.styleRegular16(
                context,
              ).copyWith(color: Colors.black),
            ),

            SizedBox(width: 8.w),

            SvgPicture.asset(image, width: 20.w, height: 20.h),
          ],
        ),
      ),
    );
  }
}
