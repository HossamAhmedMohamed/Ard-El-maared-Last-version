import 'package:ardualmuearid/config/widgets/custom_elevated_button_without_gradient.dart';
import 'package:ardualmuearid/config/widgets/custom_sliver_app_bar.dart';
import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/features/user_features/competitions/data/models/competitions_response_model/competitions_response_model.dart';
import 'package:ardualmuearid/features/user_features/competitions/presentation/logic/questions_cubit/questions_cubit.dart';
import 'package:ardualmuearid/features/user_features/competitions/presentation/widgets/progress_indicator.dart';
import 'package:ardualmuearid/features/user_features/competitions/presentation/widgets/question_card.dart';
import 'package:ardualmuearid/routing/app_router.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

 

class CompetitionsQuestions extends StatelessWidget {
  const CompetitionsQuestions({super.key, required this.competition});
  
  final CompetitionsResponseModel competition;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => QuestionsCubit(competition),
      child: const CompetitionsQuestionsView(),
    );
  }
}

class CompetitionsQuestionsView extends StatelessWidget {
  const CompetitionsQuestionsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAFAFA),
      body: BlocConsumer<QuestionsCubit, QuestionsState>(
        listener: (context, state) {
          if (state is CompetitionCompleted) {
            GoRouter.of(context).push(
              AppRouter.competitionsResult,
              extra: state.result,
            );
          }
        },
        builder: (context, state) {
          final cubit = context.read<QuestionsCubit>();
          
          return CustomScrollView(
            slivers: [
              
                SliverToBoxAdapter(child: SizedBox(height: 10.h)),
              CustomSliverAppBar(
                appBarHeight: 60.h,
                title: Text(
                  cubit.competition.title,
                  style: AppStyle.styleRegular16(context).copyWith(
                    fontWeight: FontWeight.w700,
                    color: const Color(0xFF3F3D56),
                    fontFamily: "Almarai",
                  ),
                ),
                leading: const SizedBox(),
                actions: [
                  GestureDetector(
                    onTap: () => GoRouter.of(context).pop(),
                    child: Icon(
                      Icons.arrow_forward,
                      color: const Color(0xFF292D32),
                      size: 24.sp,
                    ),
                  ),
                ],
              ),

              SliverToBoxAdapter(child: SizedBox(height: 20.h)),

              // Progress Indicator
              SliverToBoxAdapter(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 15.w),
                  child: ProgressIndicatorWidget(
                    current: cubit.userAnswers.length,
                    total: cubit.competition.questions.length,
                  ),
                ),
              ),

              SliverToBoxAdapter(child: SizedBox(height: 30.h)),

              // Questions List
              SliverList(
                delegate: SliverChildBuilderDelegate(
                  (context, index) {
                    final question = cubit.competition.questions[index];
                    return Padding(
                      padding: EdgeInsets.only(bottom: 30.h),
                      child: QuestionCard(
                        question: question,
                        questionNumber: index + 1,
                      ),
                    );
                  },
                  childCount: cubit.competition.questions.length,
                ),
              ),

              // Submit Button
              SliverFillRemaining(
                hasScrollBody: false,
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 20.h),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      BlocBuilder<QuestionsCubit, QuestionsState>(
                        builder: (context, state) {
                          final canSubmit = cubit.canSubmit();
                          
                          return CustomElevatedButtonWithoutGradient(
                            verticalPadding: 13.h,
                            elevation: 0,
                            backgroundColor: canSubmit 
                                ? AppColors.accentBlue 
                                : AppColors.accentBlue.withAlpha(60),
                            onPressed: canSubmit
                                ? () => cubit.submitCompetition()
                                : (){},
                            child: Text(
                              "شارك الإجابات",
                              style: AppStyle.styleRegular16(context).copyWith(
                                color: Colors.white,
                                fontFamily: "Almarai",
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}