// lib/features/user_features/competitions/presentation/widgets/question_result_card.dart
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/features/user_features/competitions/data/models/competitions_and_answers_model/user_answer_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';



class QuestionResultCard extends StatelessWidget {
  final QuestionResultModel questionResult;
  final int questionNumber;

  const QuestionResultCard({super.key, 
    required this.questionResult,
    required this.questionNumber,
  });

  @override
  Widget build(BuildContext context) {
    final isCorrect = questionResult.isCorrect;
    
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 15.w),
      child: Container(
        padding: EdgeInsets.all(16.r),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(
            color: isCorrect 
                ? const Color(0xFF4CAF50).withOpacity(0.3)
                : const Color(0xFFFF5252).withOpacity(0.3),
            width: 1.5.w,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Row(
              children: [
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 10.w,
                    vertical: 4.h,
                  ),
                  decoration: BoxDecoration(
                    color: isCorrect
                        ? const Color(0xFF4CAF50).withOpacity(0.1)
                        : const Color(0xFFFF5252).withOpacity(0.1),
                    borderRadius: BorderRadius.circular(6.r),
                  ),
                  child: Text(
                    'السؤال $questionNumber',
                    style: AppStyle.styleBold12(context).copyWith(
                      color: isCorrect
                          ? const Color(0xFF4CAF50)
                          : const Color(0xFFFF5252),
                      fontFamily: "Almarai",
                    ),
                  ),
                ),
                const Spacer(),
                Icon(
                  isCorrect ? Icons.check_circle : Icons.cancel,
                  color: isCorrect
                      ? const Color(0xFF4CAF50)
                      : const Color(0xFFFF5252),
                  size: 24.sp,
                ),
              ],
            ),

            SizedBox(height: 12.h),

            // Question Text
            Text(
              questionResult.question.questionText ,
              style: AppStyle.styleRegular16(context).copyWith(
                color: const Color(0xFF3F3D56),
                fontWeight: FontWeight.w600,
                fontFamily: "Almarai",
                height: 1.5,
              ),
            ),

            SizedBox(height: 16.h),

            // Divider
            Divider(
              color: const Color(0xFFE0E0E0),
              height: 1.h,
            ),

            SizedBox(height: 16.h),

            // User Answer (if wrong)
            if (!isCorrect && questionResult.userAnswer != null) ...[
              _AnswerRow(
                label: "إجابتك",
                answer: questionResult.userAnswer!,
                isCorrect: false,
              ),
              SizedBox(height: 12.h),
            ],

            // Correct Answer
            _AnswerRow(
              label: isCorrect ? "إجابتك (صحيحة)" : "الإجابة الصحيحة",
              answer: questionResult.correctAnswer,
              isCorrect: true,
            ),
          ],
        ),
      ),
    );
  }
}

class _AnswerRow extends StatelessWidget {
  final String label;
  final String answer;
  final bool isCorrect;

  const _AnswerRow({
    required this.label,
    required this.answer,
    required this.isCorrect,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(12.r),
      decoration: BoxDecoration(
        color: isCorrect
            ? const Color(0xFF4CAF50).withOpacity(0.05)
            : const Color(0xFFFF5252).withOpacity(0.05),
        borderRadius: BorderRadius.circular(8.r),
        border: Border.all(
          color: isCorrect
              ? const Color(0xFF4CAF50).withOpacity(0.2)
              : const Color(0xFFFF5252).withOpacity(0.2),
          width: 1.w,
        ),
      ),
      child: Row(
        children: [
          Icon(
            isCorrect ? Icons.check_circle_outline : Icons.cancel_outlined,
            color: isCorrect
                ? const Color(0xFF4CAF50)
                : const Color(0xFFFF5252),
            size: 20.sp,
          ),
          SizedBox(width: 10.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: AppStyle.styleRegular12(context).copyWith(
                    color: const Color(0xFF666666),
                    fontFamily: "Almarai",
                  ),
                ),
                SizedBox(height: 4.h),
                Text(
                  answer,
                  style: AppStyle.styleRegular14(context).copyWith(
                    color: isCorrect
                        ? const Color(0xFF4CAF50)
                        : const Color(0xFFFF5252),
                    fontWeight: FontWeight.w600,
                    fontFamily: "Almarai",
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}