import 'package:ardualmuearid/config/widgets/custom_elevated_button_without_gradient.dart';
import 'package:ardualmuearid/config/widgets/custom_sliver_app_bar.dart';
import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/routing/app_router.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class CompetitionsQuestions extends StatefulWidget {
  const CompetitionsQuestions({super.key});

  @override
  State<CompetitionsQuestions> createState() => _CompetitionsQuestionsState();
}

class _CompetitionsQuestionsState extends State<CompetitionsQuestions> {
  int selectedQuestion = -1;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAFAFA),
      body: CustomScrollView(
        slivers: [
          CustomSliverAppBar(
            appBarHeight: 60.h,
            title: Text(
              "مسابقات أرض المعارض",
              style: AppStyle.styleRegular16(context).copyWith(
                fontWeight: FontWeight.w700,
                color: const Color(0xFF3F3D56),
                fontFamily: "Almarai",
              ),
            ),

            leading: const SizedBox(),
            actions: [
              GestureDetector(
                onTap: () {
                  GoRouter.of(context).pop(context);
                },
                child: Icon(
                  Icons.arrow_forward,
                  color: const Color(0xFF292D32),
                  size: 24.sp,
                ),
              ),
            ],
          ),

          SliverToBoxAdapter(child: SizedBox(height: 30.h)),

          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 15.w),
              child: Text(
                "كم عدد الأقسام في تطبيق أرض المعارض؟",
                style: AppStyle.styleBold16(context).copyWith(
                  color: AppColors.black,
                  fontWeight: FontWeight.w700,
                  fontFamily: "Almarai",
                ),
              ),
            ),
          ),

          SliverToBoxAdapter(child: SizedBox(height: 20.h)),

          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 15.w),
              child: Column(
                children: List.generate(3, (index) {
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedQuestion = index;
                      });
                    },
                    child: Container(
                     
                      margin: EdgeInsets.only(bottom: 20.h),
                      decoration: BoxDecoration(
                        color: selectedQuestion == index ? const Color(0xFFDEEBFF) :  Colors.white,
                        borderRadius: BorderRadius.circular(12.r),
                        border: Border.all(
                          color:  selectedQuestion == index ? AppColors.accentBlue : const Color(0xFFDEDEDE),
                          width: 1.w,
                        ),
                      ),
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: 15.w,
                          vertical: 10.h,
                        ),
                        child: Row(
                          children: [
                            Container(
                              width: 20.w,
                              height: 20.h,
                              padding: EdgeInsets.all(3.r),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: selectedQuestion == index ? AppColors.accentBlue : const Color(0xFFD1D1DB),
                                  width: 1.5.w,
                                ),
                              ),
                              child: selectedQuestion == index
                                  ? Container(
                                      width: 18.w,
                                      height: 18.h,
                                      decoration: const BoxDecoration(
                                        color: AppColors.accentBlue,
                                        shape: BoxShape.circle,
                                      ),
                                    )
                                  : const SizedBox(),
                            ),

                            SizedBox(width: 10.w),
                            Text(
                              "${index + 14}",
                              style: AppStyle.styleRegular16(context).copyWith(
                                color:  Colors.black,
                                fontWeight: FontWeight.w400,
                                fontFamily: "Almarai",
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                }),
              ),
            ),
          ),

            SliverFillRemaining(
            hasScrollBody: false,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 20.h),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  CustomElevatedButtonWithoutGradient(
                    verticalPadding: 13.h,
                    elevation: 0,
                    backgroundColor: AppColors.accentBlue,
                    child: Text(
                      "شارك الاجابة",
                      style: AppStyle.styleRegular16(context).copyWith(
                        color: Colors.white,
                        fontFamily: "Almarai",
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    onPressed: () {
                      GoRouter.of(context).push(AppRouter.rightQuestion);
                    },
                  ),
                  
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
