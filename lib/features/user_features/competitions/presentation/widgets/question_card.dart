// lib/features/user_features/competitions/presentation/widgets/question_card.dart
import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/features/user_features/competitions/data/models/competitions_response_model/competitions_response_model.dart';
import 'package:ardualmuearid/features/user_features/competitions/presentation/widgets/fill_in_blank_widget.dart';
import 'package:ardualmuearid/features/user_features/competitions/presentation/widgets/multiple_choice_option.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class QuestionCard extends StatelessWidget {
  final QuestionModel question; // QuestionModel
  final int questionNumber;

  const QuestionCard({super.key, 
    required this.question,
    required this.questionNumber,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 15.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Question Header
          Container(
            padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
            decoration: BoxDecoration(
              color: AppColors.accentBlue.withAlpha(40),
              borderRadius: BorderRadius.circular(8.r),
            ),
            child: Text(
              'السؤال $questionNumber',
              style: AppStyle.styleBold14(context).copyWith(
                color: AppColors.accentBlue,
                fontFamily: "Almarai",
              ),
            ),
          ),
          
          SizedBox(height: 12.h),
          
          // Question Text
          Text(
            question.questionText,
            style: AppStyle.styleBold16(context).copyWith(
              color: AppColors.black,
              fontWeight: FontWeight.w700,
              fontFamily: "Almarai",
              height: 1.5,
            ),
          ),
          
          SizedBox(height: 20.h),
          
          // Answer Options
          if (question.type == 'multiple_choice')
            MultipleChoiceOptions(question: question)
          else
            FillInTheBlankInput(question: question),
        ],
      ),
    );
  }
}