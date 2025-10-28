import 'package:ardualmuearid/core/utils/app_images.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/routing/app_router.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class AuctionsAndCompetetionsWidget extends StatelessWidget {
  const AuctionsAndCompetetionsWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 15.w),
        child: Row(
          children: [
            Expanded(
              child: GestureDetector(
                onTap: () {
                  GoRouter.of(context).push(AppRouter.auctionScreen);
                },
                child: Container(
                  // height: 80.h,
                  decoration: BoxDecoration(
                    color: const Color(0xFF00B548),
    
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  child: Stack(
                    children: [
                      Center(
                        child: Padding(
                          padding: EdgeInsets.only(right: 12.w),
                          child: Row(
                            children: [
                              Image.asset(
                                Assets.imagesHammer,
                                width: 30.w,
                                height: 30.h,
                                fit: BoxFit.contain,
                              ),
    
                              // SizedBox(width: 12.w),
                              Expanded(
                                child: Padding(
                                  padding: EdgeInsets.symmetric(
                                    horizontal: 12.w,
                                    vertical: 20.h,
                                  ),
                                  child: Column(
                                    mainAxisAlignment:
                                        MainAxisAlignment.center,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        "مزادات ومسابقات",
                                        style:
                                            AppStyle.styleRegular13(
                                              context,
                                            ).copyWith(
                                              fontWeight: FontWeight.w500,
                                              color: Colors.white,
                                            ),
                                      ),
    
                                      Text(
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        " أرض المعارض",
                                        style:
                                            AppStyle.styleRegular13(
                                              context,
                                            ).copyWith(
                                              fontWeight: FontWeight.w500,
                                              color: Colors.white,
                                            ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
    
                      Positioned(
                        bottom: -45.w,
                        left: 0.w,
                        top: 0,
                        child: Image.asset(
                          fit: BoxFit.cover,
                          width: 63.w,
                          height: 114.h,
                          Assets.imagesShadowLogoMazadat,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
    
            SizedBox(width: 10.w),
            Expanded(
              child: Container(
                // height: 80.h,
                decoration: BoxDecoration(
                  color: const Color(0xFFCAA307),
    
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: Stack(
                  children: [
                    Center(
                      child: Padding(
                        padding: EdgeInsets.only(right: 12.w),
                        child: Row(
                          children: [
                            Align(
                              alignment: Alignment.topRight,
                              child: Image.asset(
                                Assets.imagesStar,
                                width: 30.w,
                                height: 30.h,
                                fit: BoxFit.contain,
                              ),
                            ),
    
                            Padding(
                              padding: EdgeInsets.symmetric(
                                horizontal: 12.w,
                                vertical: 20.h,
                              ),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "معرض",
                                    style: AppStyle.styleRegular13(context)
                                        .copyWith(
                                          fontWeight: FontWeight.w500,
                                          color: Colors.white,
                                        ),
                                  ),
    
                                  Text(
                                    "المشاهير",
                                    style: AppStyle.styleRegular13(context)
                                        .copyWith(
                                          fontWeight: FontWeight.w500,
                                          color: Colors.white,
                                        ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
    
                    Positioned(
                      bottom: -45.w,
                      left: 10,
                      top: 0,
                      child: Image.asset(
                        fit: BoxFit.cover,
                        width: 63.w,
                        height: 114.h,
                        Assets.imagesShadowLogoMazadat,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
