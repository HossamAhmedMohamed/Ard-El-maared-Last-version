import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_images.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/routing/app_router.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';

class ProductIdMerchantInfo extends StatelessWidget {
  const ProductIdMerchantInfo({
    super.key,
  });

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
    
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
    
        children: [
          Text(
            "البائع",
            style: AppStyle.styleRegular15(context).copyWith(
              fontWeight: FontWeight.w500,
              color: Colors.black,
            ),
          ),
    
          SizedBox(height: 10.h),
    
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Image.asset(
                width: 33.w,
                height: 33.h,
                Assets.images3ood,
              ),
    
              SizedBox(width: 10.w),
    
              Expanded(
                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,
                  children: [
                    Text(
                      "مثقال للعود",
                      style: AppStyle.styleRegular14(context)
                          .copyWith(
                            fontFamily: "Almarai",
                            color: AppColors.accentBlue,
                          ),
                    ),
    
                    SizedBox(height: 5.h),
    
                    Row(
                      children: [
                        Text(
                          '4.5',
                          style:
                              AppStyle.styleRegular12(
                                context,
                              ).copyWith(
                                color: const Color(
                                  0xFF484C52,
                                ),
                              ),
                        ),
    
                        // SizedBox(width: 5.w),
                        Icon(
                          Icons.star,
                          color: Colors.amber,
                          size: 14.sp,
                        ),
    
                        SizedBox(width: 4.w),
                        Text(
                          "(50  تقييم)",
                          style:
                              AppStyle.styleRegular12(
                                context,
                              ).copyWith(
                                color: const Color(
                                  0xFFF9B023,
                                ),
                              ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
    
              SizedBox(width: 10.w),
    
              Row(
                children: [
                  InkWell(
                    onTap: () {},
                    child: Container(
                      width: 40.w,
                      height: 40.h,
                      padding: EdgeInsets.all(3.r),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: const Color(0xFFD1D1DB),
                          width: 1.w,
                        ),
                      ),
                      child: Center(
                        child: SvgPicture.asset(
                          Assets.imagesWhatsapp,
                          width: 28.w,
                          height: 28.h,
                        ),
                      ),
                    ),
                  ),
    
                  SizedBox(width: 15.w),
    
                  InkWell(
                    onTap: () {
                      GoRouter.of(
                        context,
                      ).push(AppRouter.chatScreen);
                    },
                    child: Container(
                      width: 40.w,
                      height: 40.h,
                      padding: EdgeInsets.all(3.r),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: const Color(0xFFD1D1DB),
                          width: 1.w,
                        ),
                      ),
                      child: Center(
                        child: SvgPicture.asset(
                          Assets.imagesChat,
                          width: 24.w,
                          height: 24.h,
                        ),
                      ),
                    ),
                  ),
    
                  SizedBox(width: 10.w),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}

