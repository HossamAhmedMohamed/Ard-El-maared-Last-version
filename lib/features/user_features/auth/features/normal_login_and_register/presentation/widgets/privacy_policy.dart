import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/routing/app_router.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class TermsAndPrivacyText extends StatelessWidget {
  const TermsAndPrivacyText({super.key, required this.text});

  final String text;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
      child: RichText(
        textAlign: TextAlign.center,
        text: TextSpan(
          style: AppStyle.styleRegular12(context).copyWith(
            color: const Color(0xFF6C6C89),
            fontFamily: "IBM Plex Sans Arabic",
          ),
          children: [
              TextSpan(
              text: text,
            ),
            TextSpan(
              
              text: 'سياسية الاستخدام و الخصوصية',
              style: AppStyle.styleRegular12(context).copyWith(
                color: const Color(0xFF6C6C89),
                fontFamily: "IBM Plex Sans Arabic",
                fontWeight: FontWeight.w500,
                decoration: TextDecoration.underline,
                decorationColor: const Color(0xFF6C6C89),
              ),
              recognizer: TapGestureRecognizer()..onTap = () {
                GoRouter.of(context).push(AppRouter.privacyPolicyScreen);
              },
            ),
          ],
        ),
      ),
    );
  }
}
