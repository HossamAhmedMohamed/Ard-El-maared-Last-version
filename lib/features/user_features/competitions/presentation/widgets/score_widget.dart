// lib/features/user_features/competitions/presentation/widgets/score_card.dart
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/features/user_features/competitions/data/models/competitions_and_answers_model/user_answer_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ScoreCard extends StatelessWidget {
  final CompetitionResultModel result;
  final bool isPassing;

  const ScoreCard({super.key, required this.result, required this.isPassing});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(20.r),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: isPassing
              ? [const Color(0xFF4CAF50), const Color(0xFF66BB6A)]
              : [const Color(0xFFFF9800), const Color(0xFFFFB74D)],
        ),
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: [
          BoxShadow(
            color:
                (isPassing ? const Color(0xFF4CAF50) : const Color(0xFFFF9800))
                    .withOpacity(0.3),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          // Animation
          SizedBox(
            height: 120.h,
            child: isPassing
                ? Icon(Icons.emoji_emotions, size: 120.sp, color: Colors.white)
                : Icon(
                    Icons.sentiment_dissatisfied,
                    size: 120.sp,
                    color: Colors.white,
                  ),
          ),

          SizedBox(height: 15.h),

          // Message
          Text(
            isPassing ? "تهانينا! 🎉" : "حظ أوفر المرة القادمة",
            style: AppStyle.styleBold24(
              context,
            ).copyWith(color: Colors.white, fontFamily: "Almarai"),
            textAlign: TextAlign.center,
          ),

          SizedBox(height: 8.h),

          Text(
            isPassing ? "لقد أكملت المسابقة بنجاح" : "لا تستسلم، حاول مرة أخرى",
            style: AppStyle.styleRegular14(context).copyWith(
              color: Colors.white.withOpacity(0.9),
              fontFamily: "Almarai",
            ),
            textAlign: TextAlign.center,
          ),

          SizedBox(height: 20.h),

          // Score Display
          Container(
            padding: EdgeInsets.all(20.r),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              borderRadius: BorderRadius.circular(12.r),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _ScoreItem(
                  label: "الإجابات الصحيحة",
                  value: "${result.correctAnswers}",
                  icon: Icons.check_circle_outline,
                ),
                Container(
                  width: 1.w,
                  height: 40.h,
                  color: Colors.white.withOpacity(0.3),
                ),
                _ScoreItem(
                  label: "إجمالي الأسئلة",
                  value: "${result.totalQuestions}",
                  icon: Icons.quiz_outlined,
                ),
                Container(
                  width: 1.w,
                  height: 40.h,
                  color: Colors.white.withOpacity(0.3),
                ),
                _ScoreItem(
                  label: "النسبة",
                  value: "${result.scorePercentage.toStringAsFixed(0)}%",
                  icon: Icons.percent,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ScoreItem extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;

  const _ScoreItem({
    required this.label,
    required this.value,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, color: Colors.white, size: 24.sp),
        SizedBox(height: 8.h),
        Text(
          value,
          style: AppStyle.styleBold20(
            context,
          ).copyWith(color: Colors.white, fontFamily: "Almarai"),
        ),
        SizedBox(height: 4.h),
        Text(
          label,
          style: AppStyle.styleRegular12(context).copyWith(
            color: Colors.white.withOpacity(0.9),
            fontFamily: "Almarai",
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}
