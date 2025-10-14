import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_images.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AboutPlatForm extends StatelessWidget {
  const AboutPlatForm({super.key});

  Widget _buildGrayButton(String text, BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
      decoration: BoxDecoration(
        color: const Color(0xFF498EF5).withAlpha(60),
        borderRadius: BorderRadius.circular(15.r),
      ),
      child: FittedBox(
        child: Text(
          overflow: TextOverflow.ellipsis,
          maxLines: 1,
          text,
          style: AppStyle.styleRegular14(context).copyWith(
            color: AppColors.accentBlue,
            fontFamily: "IBM Plex Sans Arabic",
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "الوصف",
                  style: AppStyle.styleSemiBold20(
                    context,
                  ).copyWith(fontWeight: FontWeight.w500, color: Colors.black),
                ),

                SizedBox(height: 10.h),

                Text(
                  "هذا النص هو مثال لنص يمكن أن يستبدل في نفس المساحة، لقد تم توليد هذا النص من مولد النص العربى، حيث يمكنك أن",
                  style: AppStyle.styleRegular14(context).copyWith(
                    color: const Color(0xFF6C6C89),
                    fontWeight: FontWeight.w500,
                    fontFamily: "Cairo",
                  ),
                ),
              ],
            ),
          ),

          SizedBox(height: 20.h),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            child: Text(
              "خدماتنا",
              style: AppStyle.styleSemiBold20(
                context,
              ).copyWith(fontWeight: FontWeight.w500, color: Colors.black),
            ),
          ),
          SizedBox(height: 10.h),

          Padding(
            padding: EdgeInsets.only(right: 20.w),
            child: Wrap(
              runSpacing: 10.h,
              spacing: 6.w,
              children: [
                _buildGrayButton('عطور ', context),

                _buildGrayButton('مباخر', context),

                _buildGrayButton('رشاشات', context),

                _buildGrayButton('عطور ', context),

                _buildGrayButton('رشاشات', context),

                _buildGrayButton('رشاشات', context),
              ],
            ),
          ),

          SizedBox(height: 20.h),

          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            child: Text(
              "مميزاتنا",
              style: AppStyle.styleSemiBold20(
                context,
              ).copyWith(fontWeight: FontWeight.w500, color: Colors.black),
            ),
          ),

          SizedBox(height: 10.h),

          Column(
            children: List.generate(
              3,
              (index) => Padding(
                padding: EdgeInsets.only(right: 20.w, left: 5.w, bottom: 10.h),
                child: Row(
                  children: [
                    Container(
                      width: 5.w,
                      height: 5.h,
                      decoration: const BoxDecoration(
                        color: Color(0xFF6C6C89),
                        shape: BoxShape.circle,
                      ),
                    ),
                    SizedBox(width: 10.w),
                    Text(
                      "هذا النص هو مثال لنص يمكن أن يستبدل ",
                      style: AppStyle.styleRegular14(context).copyWith(
                        color: const Color(0xFF6C6C89),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          SizedBox(height: 20.h),

          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "الموقع",
                  style:  AppStyle.styleSemiBold20(
                context,
              ).copyWith(fontWeight: FontWeight.w500, color: Colors.black),
                ),
            
                SizedBox(height: 10.h),
            
                Row(
                  children: [
                    Icon(
                      Icons.place_outlined,
                      color: AppColors.accentBlue,
                      size: 20.sp,
                    ),
                    SizedBox(width: 8.w),
            
                    Text(
                      "الجهراء جنوب المطلاع 9 قطعة 3",
                      style: AppStyle.styleRegular16(context).copyWith(
                        color: const Color(0xFF3F3D56),
                         
                      ),
                    ),
                  ],
                ),
            
                SizedBox(height: 10.h),
            
                GestureDetector(
                  onTap: () {},
                  child: Image.asset(
                    width: double.infinity,
                    height: 160.h,
                    fit: BoxFit.cover,
                    Assets.imagesLocationOfAdvertisement,
                  ),
                ),
              ],
            ),
          ),

          SizedBox(height: 30.h),
        ],
      ),
    );
  }
}
