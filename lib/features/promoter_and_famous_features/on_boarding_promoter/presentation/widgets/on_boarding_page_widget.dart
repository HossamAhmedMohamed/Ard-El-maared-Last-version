import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_images.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/features/promoter_and_famous_features/on_boarding_promoter/data/models/promoter_on_boarding_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class OnboardingPromoterPageWidget extends StatelessWidget {
  final PromoterOnBoardingModel model;
  final PageController pageController;
  final VoidCallback onLastPageChanged;
  final int currentIndex;
  final List<PromoterOnBoardingModel> onboardingData;

  const OnboardingPromoterPageWidget({
    super.key,
    required this.model,
    required this.pageController,
    required this.onLastPageChanged,
    required this.currentIndex,
    required this.onboardingData,
  });

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    return Stack(
      children: [
        Image.asset(
          model.image,

          width: double.infinity,
          height: screenHeight * 0.5,
          fit: BoxFit.fill,
        ),

        Positioned(
          right: 0,
          left: 0,
          top: screenHeight * 0.5 - 58.h,
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            child: Image.asset(
              Assets.imagesMerchantShadowOnBoarding,
              fit: BoxFit.cover,
            ),
          ),
        ),

        Positioned(
          top: screenHeight * 0.5 - 40.h,
          left: 0,
          right: 0,
          bottom: 0,
          child: Container(
            height: screenHeight,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(20.r),
                topRight: Radius.circular(20.r),
              ),
            ),
            child: Column(
              children: [
                Padding(
                  padding: EdgeInsets.only(top: 50.h),
                  child: Column(
                    children: [
                      Text(
                        model.title,
                        textAlign: TextAlign.center,
                        style: AppStyle.styleBold22(
                          context,
                        ).copyWith(fontWeight: FontWeight.w600),
                      ),

                      SizedBox(height: 10.h),

                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 40.w),
                        child: Text(
                          model.description,
                          textAlign: TextAlign.center,
                          style: AppStyle.styleSemiBold16(context).copyWith(
                            color: Colors.black,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),

                      SizedBox(height: 35.h),

                      // Dots Indicator
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: List.generate(
                          onboardingData.length,
                          (index) => AnimatedContainer(
                            duration: const Duration(milliseconds: 300),
                            margin: EdgeInsets.symmetric(horizontal: 4.w),
                            width: currentIndex == index ? 40.w : 16.w,
                            height: 5.h,
                            decoration: BoxDecoration(
                              color: currentIndex == index
                                  ? AppColors.accentBlue
                                  : const Color(0xFFE5E5E5),
                              borderRadius: BorderRadius.circular(2.r),
                            ),
                          ),
                        ),
                      ),

                      SizedBox(height: 40.h),

                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 20.w),
                        child: Column(
                          children: [
                            InkWell(
                              onTap: () {
                                if (currentIndex == onboardingData.length - 1) {
                                  onLastPageChanged();
                                } else {
                                  pageController.nextPage(
                                    duration: const Duration(milliseconds: 300),
                                    curve: Curves.easeInOut,
                                  );
                                }
                              },
                              borderRadius: BorderRadius.circular(8.r),
                              child: Container(
                                padding: EdgeInsets.symmetric(vertical: 10.h),
                                decoration: BoxDecoration(
                                 gradient: const LinearGradient(colors: [
                                   Color(0xFF3546D7),
                                   Color(0xFF345A93),
                                 ]),
                                  borderRadius: BorderRadius.circular(8.r),
                                ),
                                child: Center(
                                  child: Text(
                                    currentIndex == onboardingData.length - 1
                                        ? "تسجيل الدخول"
                                        : "التالي",
                                    style: AppStyle.styleSemiBold20(context)
                                        .copyWith(
                                          color: Colors.white,
                                          fontFamily: "IBM Plex Sans Arabic",
                                          fontWeight: FontWeight.w500,
                                        ),
                                  ),
                                ),
                              ),
                            ),

                            currentIndex == onboardingData.length - 1 ? const SizedBox.shrink() : SizedBox(height: 20.h),

                            currentIndex == onboardingData.length - 1 ? const SizedBox.shrink() : InkWell(
                              onTap: () => onLastPageChanged(),
                              borderRadius: BorderRadius.circular(8.r),
                              child: Container(
                                padding: EdgeInsets.symmetric(vertical: 10.h),
                                decoration: BoxDecoration(
                                  color: Colors.transparent,
                                  borderRadius: BorderRadius.circular(8.r),
                                  border: Border.all(
                                    color: const Color(0xFFD1D1DB),
                                    width: 1.w,
                                  ),
                                ),
                                child: Center(
                                  child: Text(
                                    "تخطي",
                                    style: AppStyle.styleSemiBold20(context)
                                        .copyWith(
                                          color: const Color(0xFF3F3D56),
                                          fontFamily: "IBM Plex Sans Arabic",
                                          fontWeight: FontWeight.w500,
                                        ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

               
                Expanded(
                  child: Align(
                    alignment: Alignment.bottomCenter,
                    child: Image.asset(
                      width: double.infinity,
                      Assets.imagesWhatsAppImage,
                      fit: BoxFit.fill,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
