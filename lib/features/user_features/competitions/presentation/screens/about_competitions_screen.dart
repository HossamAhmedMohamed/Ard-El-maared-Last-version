import 'package:ardualmuearid/config/widgets/custom_elevated_button_without_gradient.dart';
import 'package:ardualmuearid/config/widgets/custom_sliver_app_bar.dart';
import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/features/user_features/competitions/data/models/competitions_response_model/competitions_response_model.dart';
import 'package:ardualmuearid/routing/app_router.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class AboutCompetitionsScreen extends StatelessWidget {
  const AboutCompetitionsScreen({super.key, required this.competition});

  final CompetitionsResponseModel competition;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAFAFA),
      body: CustomScrollView(
        slivers: [
            SliverToBoxAdapter(child: SizedBox(height: 10.h)),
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

          SliverToBoxAdapter(child: SizedBox(height: 20.h)),

          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 15.w),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                     competition.title,
                    style: AppStyle.styleBold20(context).copyWith(
                      color: AppColors.accentBlue,
                      fontWeight: FontWeight.w700,
                      fontFamily: "Almarai",
                    ),
                  ),

                  // Row(
                  //   children: [
                  //     SpinKitPouringHourGlass(
                  //       strokeWidth: 1.w,
                  //       color: const Color(0xFF3F3D56),
                  //       size: 25.sp,
                  //     ),

                  //     SizedBox(width: 5.w),
                  //     Text(
                  //       "تنتهي بعد",
                  //       style: AppStyle.styleRegular13(context).copyWith(
                  //         color: const Color(0xFF3F3D56),
                  //         fontFamily: "Almarai",
                  //       ),
                  //     ),

                  //     SizedBox(width: 10.w),
                  //     TimerCompetitionsWidget(
                  //       initialDuration: const Duration(
                  //         hours: 13,
                  //         minutes: 34,
                  //         seconds: 2,
                  //       ),

                  //       onClose: () {
                  //         // Handle close
                  //       },

                  //       textColor: const Color(0xFF3F3D56),
                  //     ),
                  //   ],
                  // ),
                ],
              ),
            ),
          ),

          SliverToBoxAdapter(child: SizedBox(height: 30.h)),

          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 15.w),
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12.r),
                ),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "عن المسابقة",
                      style: AppStyle.styleBold16(context).copyWith(
                        fontFamily: "Almarai",
                        fontWeight: FontWeight.w700,
                        color: const Color(0xFF3F3D56),
                      ),
                    ),

                    SizedBox(height: 10.h),

                    Text(
                      competition.description,
                      style: AppStyle.styleBold14(context).copyWith(
                        fontFamily: "Almarai",
                        fontWeight: FontWeight.w700,
                        color: const Color(0xFF6C6C89),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          SliverToBoxAdapter(child: SizedBox(height: 30.h)),

          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 15.w),
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12.r),
                ),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "الجائزة",
                      style: AppStyle.styleBold16(context).copyWith(
                        fontFamily: "Almarai",
                        fontWeight: FontWeight.w700,
                        color: const Color(0xFF3F3D56),
                      ),
                    ),

                    SizedBox(height: 10.h),

                    Text(
                      "كوبون خصم بقيمة  ${competition.prizeAmount} جنيه ",
                      style: AppStyle.styleBold14(context).copyWith(
                        fontFamily: "Almarai",
                        fontWeight: FontWeight.w700,
                        color: const Color(0xFF6C6C89),
                      ),
                    ),
                  ],
                ),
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
                      "ابدأ المسابقة",
                      style: AppStyle.styleRegular16(context).copyWith(
                        color: Colors.white,
                        fontFamily: "Almarai",
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    onPressed: () {
                      GoRouter.of(
                        context,
                      ).push(
                        extra: competition,
                        AppRouter.competitionsQuestions);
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
