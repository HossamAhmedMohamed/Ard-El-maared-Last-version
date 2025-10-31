import 'package:ardualmuearid/core/utils/app_images.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/features/user_features/competitions/presentation/widgets/timer_competitions_widget.dart';
import 'package:ardualmuearid/routing/app_router.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:go_router/go_router.dart';

class CompetitionsWidgets extends StatelessWidget {
  const CompetitionsWidgets({super.key, required this.screenWidth});
  final double screenWidth;
  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 15.w),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    // height: screenWidth >= 800 ? 150.h : 120.h,
                    decoration: BoxDecoration(
                      color: const Color(0xFF0086D9),
              
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                    child: Stack(
                      children: [
                        Positioned(
                          top: 10.h,
                          bottom: 0,
                          right: 0,
                          left: screenWidth >= 800 ? 190.w : 80.w,
                          child: Image.asset(
                            Assets.imagesShadowPhotoAuctionsAndCompetions,
                            fit: BoxFit.fill,
                            width: 138.w,
                            height: 138.h,
                          ),
                        ),
              
                        // Positioned(
                        //   bottom: 0,
                        //   right: 15.w,
                        //   child: Image.asset(
                        //     Assets.imagesNewAuctionsHome,
                        //     width: 90.w,
                        //     height: 92.h,
                        //     fit: BoxFit.contain,
                        //   ),
                        // ),
                        Padding(
                          padding: EdgeInsets.only(right: 12.w, left: 12.w),
                          child: Row(
                            // mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Expanded(
                                child: Image.asset(
                                  Assets.imagesFirstCompetitions,
                                  width: 83.w,
                                  height: 100.h,
                                  fit: BoxFit.cover,
                                ),
                              ),
              
                              SizedBox(width: 12.w),
                              Expanded(
                                child: Padding(
                                  padding: EdgeInsets.only(left: 6.w),
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment: CrossAxisAlignment.end,
                                    children: [
                                      SizedBox(height: 20.h),
                                      Column(
                                        // mainAxisSize: MainAxisSize.min,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: [
                                          FittedBox(
                                            child: Text(
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                              "مسابقة",
                                              style:
                                                  AppStyle.styleRegular14(
                                                    context,
                                                  ).copyWith(
                                                    fontFamily: "Almarai",
                                                    fontWeight: FontWeight.w800,
                                                    color: Colors.white,
                                                  ),
                                            ),
                                          ),
              
                                          FittedBox(
                                            child: Text(
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                              "الصيف",
                                              style:
                                                  AppStyle.styleRegular14(
                                                    context,
                                                  ).copyWith(
                                                    fontFamily: "Almarai",
                                                    fontWeight: FontWeight.w800,
                                                    color: Colors.white,
                                                  ),
                                            ),
                                          ),
                                        ],
                                      ),
              
                                      SizedBox(height: 15.h),
              
                                      GestureDetector(
                                        onTap: () {
                                          GoRouter.of(context)
                                              .push(AppRouter
                                                  .aboutCompetitionsScreen);
                                        },
                                        child: Container(
                                          padding: EdgeInsets.symmetric(
                                            horizontal: 8.w,
                                            vertical: 4.h,
                                          ),
                                          decoration: BoxDecoration(
                                            color: Colors.white,
                                            borderRadius: BorderRadius.circular(
                                              10.r,
                                            ),
                                          ),
                                          child: FittedBox(
                                            child: Text(
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                              "شارك الآن",
                                              style:
                                                  AppStyle.styleRegular12(
                                                    context,
                                                  ).copyWith(
                                                    fontFamily: "Almarai",
                                                    fontWeight: FontWeight.w400,
                                                    color: const Color(
                                                      0xFF3F3D56,
                                                    ),
                                                  ),
                                            ),
                                          ),
                                        ),
                                      ),
              
                                      SizedBox(height: 10.h),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
              
                        // Positioned(
                        //   bottom: -45.w,
                        //   left: 0.w,
                        //   top: 0,
                        //   child: Image.asset(
                        //     fit: BoxFit.cover,
                        //     width: 63.w,
                        //     height: 114.h,
                        //     Assets.imagesShadowLogoMazadat,
                        //   ),
                        // ),
                      ],
                    ),
                  ),
              
                  SizedBox(height: 10.h),
              
                  Row(
                    children: [
                      SpinKitPouringHourGlass(
                        strokeWidth: 1.w,
                        color: const Color(0xFF3F3D56),
                        size: 25.sp,
                      ),
              
                      SizedBox(width: 5.w),
                      Text(
                        "تنتهي بعد",
                        style: AppStyle.styleRegular13(context).copyWith(
                          color: const Color(0xFF3F3D56),
                          fontFamily: "Almarai",
                        ),
                      ),
              
                      SizedBox(width: 10.w),
                      TimerCompetitionsWidget(
                        initialDuration: const Duration(
                          hours: 13,
                          minutes: 34,
                          seconds: 2,
                        ),
              
                        onClose: () {
                          // Handle close
                        },
              
                        textColor: const Color(0xFF3F3D56),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            SizedBox(width: 10.w),
            Expanded(
              child: Column(
                children: [
                  Container(
                    // height: screenWidth >= 800 ? 150.h : 120.h,
                    decoration: BoxDecoration(
                      color: const Color(0xFFC20707),
                  
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                    child: Stack(
                      children: [
                        Positioned(
                          top: 10,
                          bottom: 0,
                          right: 0,
                          left: screenWidth >= 800 ? 190.w : 85.w,
                          child: Image.asset(
                            Assets.imagesShadowPhotoAuctionsAndCompetions,
                            fit: BoxFit.fill,
                            width: 138.w,
                            height: 138.h,
                          ),
                        ),
                  
                        // Positioned(
                        //   bottom: 0,
                        //   right: 15.w,
                        //   child: Image.asset(
                        //     Assets.imagesNewAuctionsHome,
                        //     width: 90.w,
                        //     height: 92.h,
                        //     fit: BoxFit.contain,
                        //   ),
                        // ),
                        Padding(
                          padding: EdgeInsets.only(right: 12.w, left: 12.w),
                          child: Row(
                            // mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Expanded(
                                child: Image.asset(
                                  Assets.imagesGiftCompetionsPhotoHome,
                                  width: 100.w,
                                  height: 100.h,
                                  fit: BoxFit.cover,
                                ),
                              ),
                  
                              SizedBox(width: 12.w),
                              Expanded(
                                child: Padding(
                                  padding: EdgeInsets.only(left: 6.w),
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment: CrossAxisAlignment.end,
                                    children: [
                                      SizedBox(height: 20.h),
                                      Column(
                                        // mainAxisSize: MainAxisSize.min,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: [
                                          FittedBox(
                                            child: Text(
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                              "مسابقة",
                                              style:
                                                  AppStyle.styleRegular14(
                                                    context,
                                                  ).copyWith(
                                                    fontFamily: "Almarai",
                                                    fontWeight: FontWeight.w800,
                                                    color: Colors.white,
                                                  ),
                                            ),
                                          ),
                  
                                          FittedBox(
                                            child: Text(
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                              "الشهر",
                                              style:
                                                  AppStyle.styleRegular14(
                                                    context,
                                                  ).copyWith(
                                                    fontFamily: "Almarai",
                                                    fontWeight: FontWeight.w800,
                                                    color: Colors.white,
                                                  ),
                                            ),
                                          ),
                                        ],
                                      ),
                  
                                      SizedBox(height: 15.h),
                  
                                      GestureDetector(
                                        onTap: () {
                                          GoRouter.of(context).push(AppRouter.aboutCompetitionsScreen);
                                        },
                                        child: Container(
                                          padding: EdgeInsets.symmetric(
                                            horizontal: 8.w,
                                            vertical: 4.h,
                                          ),
                                          decoration: BoxDecoration(
                                            color: Colors.white,
                                            borderRadius: BorderRadius.circular(
                                              10.r,
                                            ),
                                          ),
                                          child: FittedBox(
                                            child: Text(
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                              "شارك الآن",
                                              style:
                                                  AppStyle.styleRegular12(
                                                    context,
                                                  ).copyWith(
                                                    fontFamily: "Almarai",
                                                    fontWeight: FontWeight.w400,
                                                    color: const Color(0xFF3F3D56),
                                                  ),
                                            ),
                                          ),
                                        ),
                                      ),
                  
                                      SizedBox(height: 10.h),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                  
                        // Positioned(
                        //   bottom: -45.w,
                        //   left: 0.w,
                        //   top: 0,
                        //   child: Image.asset(
                        //     fit: BoxFit.cover,
                        //     width: 63.w,
                        //     height: 114.h,
                        //     Assets.imagesShadowLogoMazadat,
                        //   ),
                        // ),
                      ],
                    ),
                  ),
              
                  
                  SizedBox(height: 10.h),
              
                  Row(
                    children: [
                      SpinKitPouringHourGlass(
                        strokeWidth: 1.w,
                        color: const Color(0xFF3F3D56),
                        size: 25.sp,
                      ),
              
                      SizedBox(width: 5.w),
                      Text(
                        "تنتهي بعد",
                        style: AppStyle.styleRegular13(context).copyWith(
                          color: const Color(0xFF3F3D56),
                          fontFamily: "Almarai",
                        ),
                      ),
              
                      SizedBox(width: 10.w),
                      TimerCompetitionsWidget(
                        initialDuration: const Duration(
                          hours: 13,
                          minutes: 34,
                          seconds: 2,
                        ),
              
                        onClose: () {
                          // Handle close
                        },
              
                        textColor: const Color(0xFF3F3D56),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
