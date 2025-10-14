import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_images.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

void showQRDialog(BuildContext context) {
  showDialog(
    context: context,
    builder: (BuildContext context) {
      return Dialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16.r),
        ),
        child: Container(
          padding: EdgeInsets.all(20.w),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Header with close button and title
              Row(
                 mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Spacer(),
                  Center(
                    child: Text(
                      'الخاص بالمنصة QR',
                      style: AppStyle.styleRegular14(context).copyWith(
                        color: const Color(0xFF3F3D56),
                        fontWeight: FontWeight.w500,
                      )
                    ),
                  ),

                  const Spacer(),

                  IconButton(
                    onPressed: () => GoRouter.of(context).pop(),
                    icon: Icon(
                      Icons.close,
                      size: 24.sp,
                    ),
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(),
                  ),
                 
                ],
              ),
              
               
              
              // QR Code Image
              SizedBox(
                width: 165.w,
                height: 165.h,
                 
                child: Image.asset(
                  Assets.imagesQrCodeProduct,  
                  fit: BoxFit.contain,
                ),
              ),
              
              SizedBox(height: 10.h),
              
              // Description Text
              Text(
                'شارك هذا الكود مع أصدقائك ليصلوا إلى\nالمنصة بسهولة!',
                textAlign: TextAlign.center,
                style: AppStyle.styleRegular14(context).copyWith(
                  color: const Color(0xFF3F3D56),
                  fontWeight: FontWeight.w500,
                )
              ),
              
              SizedBox(height: 20.h),
              
              // Share Button
              SizedBox(
                width: double.infinity,
                child: Padding(
                  padding:  EdgeInsets.symmetric(horizontal: 45.w ),
                  child: ElevatedButton(
                    onPressed: () {
                      // Share functionality here
                      GoRouter.of(context).pop();
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.accentBlue, // Facebook blue color
                       
                      padding: EdgeInsets.symmetric(vertical: 14.h),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8.r),
                      ),
                    ),
                     
                     child:  Row(
                       mainAxisAlignment: MainAxisAlignment.center,
                       mainAxisSize: MainAxisSize.min,
                       children: [
                         Text(
                          'مشاركة',
                          style: AppStyle.styleRegular14(context).copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.w700,
                            fontFamily: "Almarai",
                          )
                                             ),
                                             
                                             SizedBox(width: 10.w),
                                             Icon(
                      Icons.share,
                      size: 20.sp,
                      color: Colors.white,
                    ),
            ]),
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    },
  );
}