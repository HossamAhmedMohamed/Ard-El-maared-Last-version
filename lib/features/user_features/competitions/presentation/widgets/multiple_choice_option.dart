// lib/features/user_features/competitions/presentation/widgets/multiple_choice_options.dart
import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/features/user_features/competitions/data/models/competitions_response_model/competitions_response_model.dart';
import 'package:ardualmuearid/features/user_features/competitions/presentation/logic/questions_cubit/questions_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class MultipleChoiceOptions extends StatelessWidget {
  final QuestionModel question;

  const MultipleChoiceOptions({super.key, required this.question});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<QuestionsCubit>();
    
    return BlocBuilder<QuestionsCubit, QuestionsState>(
      builder: (context, state) {
        final selectedAnswerId = cubit.getSelectedAnswer(question.id);
        
        return Column(
          children: List.generate(
            question.answers.length ,
            (index) {
              final answer = question.answers[index];
              final isSelected = selectedAnswerId == answer.id;
              
              return GestureDetector(
                onTap: () => cubit.answerMultipleChoice(
                  question.id,
                  answer.id,
                ),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  margin: EdgeInsets.only(bottom: 12.h),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? const Color(0xFFDEEBFF)
                        : Colors.white,
                    borderRadius: BorderRadius.circular(12.r),
                    border: Border.all(
                      color: isSelected
                          ? AppColors.accentBlue
                          : const Color(0xFFDEDEDE),
                      width: isSelected ? 2.w : 1.w,
                    ),
                    boxShadow: isSelected
                        ? [
                            BoxShadow(
                              color: AppColors.accentBlue.withAlpha(20),
                              blurRadius: 8,
                              offset: const Offset(0, 2),
                            ),
                          ]
                        : null,
                  ),
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: 15.w,
                      vertical: 14.h,
                    ),
                    child: Row(
                      children: [
                        // Radio Button
                        Container(
                          width: 22.w,
                          height: 22.h,
                          padding: EdgeInsets.all(3.r),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: isSelected
                                  ? AppColors.accentBlue
                                  : const Color(0xFFD1D1DB),
                              width: 2.w,
                            ),
                          ),
                          child: isSelected
                              ? Container(
                                  decoration: const BoxDecoration(
                                    color: AppColors.accentBlue,
                                    shape: BoxShape.circle,
                                  ),
                                )
                              : const SizedBox(),
                        ),
                        
                        SizedBox(width: 12.w),
                        
                        // Answer Text
                        Expanded(
                          child: Text(
                            answer.answerText ,
                            style: AppStyle.styleRegular16(context).copyWith(
                              color: isSelected
                                  ? AppColors.accentBlue
                                  : const Color(0xFF3F3D56),
                              fontWeight: isSelected
                                  ? FontWeight.w600
                                  : FontWeight.w400,
                              fontFamily: "Almarai",
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }
}