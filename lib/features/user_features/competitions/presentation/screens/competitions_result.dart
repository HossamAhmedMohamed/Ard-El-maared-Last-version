// lib/features/user_features/competitions/presentation/views/competition_result_view.dart
import 'package:ardualmuearid/config/widgets/custom_elevated_button_without_gradient.dart';
import 'package:ardualmuearid/config/widgets/custom_sliver_app_bar.dart';
import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/features/user_features/competitions/data/models/competitions_and_answers_model/user_answer_model.dart';
import 'package:ardualmuearid/features/user_features/competitions/presentation/widgets/result_card.dart';
import 'package:ardualmuearid/features/user_features/competitions/presentation/widgets/score_widget.dart';
import 'package:ardualmuearid/routing/app_router.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class CompetitionResultView extends StatelessWidget {
  final CompetitionResultModel result;

  const CompetitionResultView({super.key, required this.result});

  @override
  Widget build(BuildContext context) {
    final isPassing = result.isPassing;
    return Scaffold(
      backgroundColor: const Color(0xFFFAFAFA),
      body: CustomScrollView(
        slivers: [
            SliverToBoxAdapter(child: SizedBox(height: 10.h)),
          CustomSliverAppBar(
            appBarHeight: 60.h,
            title: Text(
              "نتيجة المسابقة",
              style: AppStyle.styleRegular16(context).copyWith(
                fontWeight: FontWeight.w700,
                color: const Color(0xFF3F3D56),
                fontFamily: "Almarai",
              ),
            ),
            leading: const SizedBox(),
            actions: const [
               
            ],
          ),

          SliverToBoxAdapter(child: SizedBox(height: 20.h)),

          // Score Card
          SliverToBoxAdapter(
            child: Padding(
                          padding: EdgeInsets.symmetric(horizontal: 15.w),
              child: ScoreCard(
                result: result,
                isPassing: isPassing,
              ),
            ),
          ),

          SliverToBoxAdapter(child: SizedBox(height: 30.h)),

          // Questions Review
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 15.w),
              child: Text(
                "مراجعة الإجابات",
                style: AppStyle.styleBold18(context).copyWith(
                  color: AppColors.black,
                  fontFamily: "Almarai",
                ),
              ),
            ),
          ),

          SliverToBoxAdapter(child: SizedBox(height: 15.h)),

          // Questions List
          SliverList(
            delegate: SliverChildBuilderDelegate(
              (context, index) {
                final questionResult = result.questionResults[index];
                return Padding(
                  padding: EdgeInsets.only(bottom: 15.h),
                  child: QuestionResultCard(
                    questionResult: questionResult,
                    questionNumber: index + 1,
                  ),
                );
              },
              childCount: result.questionResults.length,
            ),
          ),

          SliverToBoxAdapter(child: SizedBox(height: 20.h)),

          // Action Buttons
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 20.h),
              child: Column(
                children: [
                  CustomElevatedButtonWithoutGradient(
                    verticalPadding: 13.h,
                    elevation: 0,
                    backgroundColor: AppColors.accentBlue,
                    onPressed: () {
                      // Go back to home
                      GoRouter.of(context).go(AppRouter.selectingFromBottomNavBar);
                    },
                    child: Text(
                      "العودة للرئيسية",
                      style: AppStyle.styleRegular16(context).copyWith(
                        color: Colors.white,
                        fontFamily: "Almarai",
                        fontWeight: FontWeight.w700,
                      ),
                    ),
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