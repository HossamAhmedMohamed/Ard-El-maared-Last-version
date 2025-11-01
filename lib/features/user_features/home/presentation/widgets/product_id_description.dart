import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProductIdDescription extends StatelessWidget {
  const ProductIdDescription({super.key, required this.productDescription});

  final String productDescription;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(
        left: 10.w,
        right: 10.w,
        top: 10.h,
        bottom: 20.h,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Align(
        alignment: Alignment.centerRight,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "الوصف",
              style: AppStyle.styleRegular15(
                context,
              ).copyWith(fontWeight: FontWeight.w500, color: Colors.black),
            ),

            SizedBox(height: 15.h),

            Text(
              productDescription,
              style: AppStyle.styleRegular14(context).copyWith(
                color: const Color(0xFF6C6C89),
                fontWeight: FontWeight.w500,
                fontFamily: "Cairo",
              ),
            ),
          ],
        ),
      ),
    );
  }
}
