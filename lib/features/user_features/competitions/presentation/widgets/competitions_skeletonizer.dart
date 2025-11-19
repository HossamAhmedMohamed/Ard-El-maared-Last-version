import 'package:ardualmuearid/core/utils/app_images.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/routing/app_router.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:skeletonizer/skeletonizer.dart';

class CompetitionsSkeletonizer extends StatelessWidget {
  const CompetitionsSkeletonizer({super.key, required this.screenWidth});
  final double screenWidth;
  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(
      child: Skeletonizer(
        enabled: true,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 15.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Image.asset(Assets.imagesCompetitionsFeature, fit: BoxFit.cover),

              SizedBox(height: 30.h),
              Text(
                "احدث المسابقات",
                style: AppStyle.styleBold20(context).copyWith(
                  color: Colors.black,
                  fontFamily: "Almarai",
                  fontWeight: FontWeight.w700,
                ),
              ),

              SizedBox(height: 20.h),
              Column(
                children: List.generate(
                  5,
                  (index) => Padding(
                    padding: EdgeInsets.only(bottom: 20.h),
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
                                    Padding(
                                      padding: EdgeInsets.only(
                                        right: 12.w,
                                        left: 12.w,
                                      ),
                                      child: Row(
                                        // mainAxisSize: MainAxisSize.min,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.end,
                                        children: [
                                          Expanded(
                                            child: Padding(
                                              padding: EdgeInsets.only(
                                                left: 6.w,
                                              ),
                                              child: Column(
                                                mainAxisAlignment:
                                                    MainAxisAlignment.start,
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.end,
                                                children: [
                                                  SizedBox(height: 20.h),
                                                  Column(
                                                    // mainAxisSize: MainAxisSize.min,
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .center,
                                                    children: [
                                                      FittedBox(
                                                        child: Text(
                                                          maxLines: 1,
                                                          overflow: TextOverflow
                                                              .ellipsis,
                                                          "مسابقة",
                                                          style:
                                                              AppStyle.styleRegular14(
                                                                context,
                                                              ).copyWith(
                                                                fontFamily:
                                                                    "Almarai",
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w800,
                                                                color: Colors
                                                                    .white,
                                                              ),
                                                        ),
                                                      ),

                                                      FittedBox(
                                                        child: Text(
                                                          maxLines: 1,
                                                          overflow: TextOverflow
                                                              .ellipsis,
                                                          "الصيف",
                                                          style:
                                                              AppStyle.styleRegular14(
                                                                context,
                                                              ).copyWith(
                                                                fontFamily:
                                                                    "Almarai",
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w800,
                                                                color: Colors
                                                                    .white,
                                                              ),
                                                        ),
                                                      ),
                                                    ],
                                                  ),

                                                  SizedBox(height: 15.h),

                                                  GestureDetector(
                                                    onTap: () {
                                                      GoRouter.of(context).push(
                                                        AppRouter
                                                            .aboutCompetitionsScreen,
                                                      );
                                                    },
                                                    child: Container(
                                                      padding:
                                                          EdgeInsets.symmetric(
                                                            horizontal: 8.w,
                                                            vertical: 4.h,
                                                          ),
                                                      decoration: BoxDecoration(
                                                        color: Colors.white,
                                                        borderRadius:
                                                            BorderRadius.circular(
                                                              10.r,
                                                            ),
                                                      ),
                                                      child: FittedBox(
                                                        child: Text(
                                                          maxLines: 1,
                                                          overflow: TextOverflow
                                                              .ellipsis,
                                                          "شارك الآن",
                                                          style:
                                                              AppStyle.styleRegular12(
                                                                context,
                                                              ).copyWith(
                                                                fontFamily:
                                                                    "Almarai",
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w400,
                                                                color:
                                                                    const Color(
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
                                    Padding(
                                      padding: EdgeInsets.only(
                                        right: 12.w,
                                        left: 12.w,
                                      ),
                                      child: Row(
                                        // mainAxisSize: MainAxisSize.min,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.end,
                                        children: [
                                          Expanded(
                                            child: Padding(
                                              padding: EdgeInsets.only(
                                                left: 6.w,
                                              ),
                                              child: Column(
                                                mainAxisAlignment:
                                                    MainAxisAlignment.start,
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.end,
                                                children: [
                                                  SizedBox(height: 20.h),
                                                  Column(
                                                    // mainAxisSize: MainAxisSize.min,
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .center,
                                                    children: [
                                                      FittedBox(
                                                        child: Text(
                                                          maxLines: 1,
                                                          overflow: TextOverflow
                                                              .ellipsis,
                                                          "مسابقة",
                                                          style:
                                                              AppStyle.styleRegular14(
                                                                context,
                                                              ).copyWith(
                                                                fontFamily:
                                                                    "Almarai",
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w800,
                                                                color: Colors
                                                                    .white,
                                                              ),
                                                        ),
                                                      ),

                                                      FittedBox(
                                                        child: Text(
                                                          maxLines: 1,
                                                          overflow: TextOverflow
                                                              .ellipsis,
                                                          "الشهر",
                                                          style:
                                                              AppStyle.styleRegular14(
                                                                context,
                                                              ).copyWith(
                                                                fontFamily:
                                                                    "Almarai",
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w800,
                                                                color: Colors
                                                                    .white,
                                                              ),
                                                        ),
                                                      ),
                                                    ],
                                                  ),

                                                  SizedBox(height: 15.h),

                                                  GestureDetector(
                                                    onTap: () {
                                                      GoRouter.of(context).push(
                                                        AppRouter
                                                            .aboutCompetitionsScreen,
                                                      );
                                                    },
                                                    child: Container(
                                                      padding:
                                                          EdgeInsets.symmetric(
                                                            horizontal: 8.w,
                                                            vertical: 4.h,
                                                          ),
                                                      decoration: BoxDecoration(
                                                        color: Colors.white,
                                                        borderRadius:
                                                            BorderRadius.circular(
                                                              10.r,
                                                            ),
                                                      ),
                                                      child: FittedBox(
                                                        child: Text(
                                                          maxLines: 1,
                                                          overflow: TextOverflow
                                                              .ellipsis,
                                                          "شارك الآن",
                                                          style:
                                                              AppStyle.styleRegular12(
                                                                context,
                                                              ).copyWith(
                                                                fontFamily:
                                                                    "Almarai",
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w400,
                                                                color:
                                                                    const Color(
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
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
