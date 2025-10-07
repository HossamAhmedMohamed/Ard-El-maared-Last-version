import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_images.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class PlatformMerchantInfo extends StatelessWidget {
  const PlatformMerchantInfo({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 15.w),
      padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 20.h),
      decoration: BoxDecoration(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: const Color(0xFFDEDEDE), width: 1.w),
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Image.asset(
                    width: 50.w,
                    height: 50.h,
                    fit: BoxFit.contain,
                    Assets.imagesMarket,
                  ),

                  SizedBox(width: 10.w),

                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "دكان",
                        style: AppStyle.styleSemiBold20(context).copyWith(
                          color: Colors.black,
                          fontWeight: FontWeight.w500,
                        ),
                      ),

                      SizedBox(height: 3.h),

                      Text(
                        "ملابس واحذية",
                        style: AppStyle.styleRegular16(context).copyWith(
                          color: const Color(0xFF6C6C89),
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ],
                  ),
                ],
              ),

              GestureDetector(
                onTap: () {},
                child: Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 13.w,
                    vertical: 10.h,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFDEEBFF),
                    borderRadius: BorderRadius.circular(8.r),
                  ),

                  child: Row(
                    children: [
                      SvgPicture.asset(
                        width: 24.w,
                        height: 24.h,
                        Assets.imagesEdit,
                        fit: BoxFit.contain,
                        color: AppColors.accentBlue,
                      ),

                      SizedBox(width: 5.w),

                      Text(
                        "تعديل",
                        style: AppStyle.styleRegular16(context).copyWith(
                          color: AppColors.accentBlue,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),

          SizedBox(height: 30.h),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  SvgPicture.asset(
                    Assets.imagesLocation,
                    width: 24.w,
                    height: 24.h,
                    fit: BoxFit.contain,
                    color: AppColors.accentBlue,
                  ),

                  SizedBox(width: 10.w),

                  Text(
                    "هذا النص هو عنوان",
                    style: AppStyle.styleRegular16(context).copyWith(
                      fontWeight: FontWeight.w500,
                      color: const Color(0xFF3F3D56),
                    ),
                  ),
                ],
              ),

              Row(
                children: [
                  SvgPicture.asset(
                    Assets.imagesContactUs,
                    width: 24.w,
                    height: 24.h,
                    fit: BoxFit.contain,
                    color: AppColors.accentBlue,
                  ),

                  SizedBox(width: 10.w),

                  Text(
                    textDirection: TextDirection.ltr,
                    "+239929323",
                    style: AppStyle.styleRegular16(context).copyWith(
                      fontWeight: FontWeight.w500,
                      color: const Color(0xFF3F3D56),
                    ),
                  ),
                ],
              ),
            ],
          ),

          SizedBox(height: 30.h),

          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "نبذة عن المنصة",
                style: AppStyle.styleRegular16(
                  context,
                ).copyWith(fontWeight: FontWeight.w500, color: Colors.black),
              ),

              SizedBox(height: 8.h),

              Text(
                "هذا النص هو مثال لنص يمكن أن يستبدل في نفس المساحة، لقد تم توليد هذا النص من مولد النص العربى، حيث يمكنك أن تولد مثل هذا النص أو العديد من النصوص الأخرى إضافة إلى زيادة عدد الحروف التى يولدها التطبيق. إذا كنت تحتاج إلى عدد أكبر من الفقرات يتيح لك مولد النص العربى زيادة عدد الفقرات كما تريد",
                style: AppStyle.styleRegular14(context).copyWith(
                  color: const Color(0xFF6C6C89),
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),

          SizedBox(height: 20.h),

          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "التواصل الاجتماعي",
                style: AppStyle.styleRegular16(
                  context,
                ).copyWith(fontWeight: FontWeight.w500, color: Colors.black),
              ),
              SizedBox(height: 25.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  const Expanded(child: SizedBox()),
                  Row(
                    children: [
                      Text(
                        "دكان",
                        style: AppStyle.styleRegular14(context).copyWith(
                          fontWeight: FontWeight.w500,
                          color: const Color(0xFF6C6C89),
                        ),
                      ),

                      SizedBox(width: 10.w),

                      SvgPicture.asset(
                        Assets.imagesTiktokIcon,
                        width: 22.w,
                        height: 22.h,
                        fit: BoxFit.contain,
                      ),
                    ],
                  ),

                  SizedBox(width: 30.w),

                  Row(
                    children: [
                      Text(
                        "دكان",
                        style: AppStyle.styleRegular14(context).copyWith(
                          fontWeight: FontWeight.w500,
                          color: const Color(0xFF6C6C89),
                        ),
                      ),

                      SizedBox(width: 10.w),

                      SvgPicture.asset(
                        Assets.imagesFacebook,
                        width: 22.w,
                        height: 22.h,
                        fit: BoxFit.contain,
                      ),
                    ],
                  ),
                  SizedBox(width: 30.w),
                  Row(
                    children: [
                      Text(
                        "دكان",
                        style: AppStyle.styleRegular14(context).copyWith(
                          fontWeight: FontWeight.w500,
                          color: const Color(0xFF6C6C89),
                        ),
                      ),

                      SizedBox(width: 10.w),

                      SvgPicture.asset(
                        Assets.imagesInstagram,
                        width: 22.w,
                        height: 22.h,
                        fit: BoxFit.contain,
                      ),
                    ],
                  ),

                  SizedBox(width: 15.w),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
