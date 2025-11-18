// lib/features/user_features/competitions/presentation/widgets/fill_in_blank_input.dart
import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/features/user_features/competitions/presentation/logic/questions_cubit/questions_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class FillInTheBlankInput extends StatefulWidget {
  final dynamic question;

  const FillInTheBlankInput({super.key, required this.question});

  @override
  State<FillInTheBlankInput> createState() => FillInTheBlankInputState();
}

class FillInTheBlankInputState extends State<FillInTheBlankInput> {
  late TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController();
    
    // Load saved answer if exists
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final cubit = context.read<QuestionsCubit>();
      final savedAnswer = cubit.getSelectedAnswer(widget.question.id);
      if (savedAnswer != null) {
        _controller.text = savedAnswer;
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<QuestionsCubit>();
    
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(
          color: const Color(0xFFDEDEDE),
          width: 1.w,
        ),
      ),
      child: TextField(
        controller: _controller,
        onChanged: (value) {
          cubit.answerFillInBlank(widget.question.id!, value);
        },
        style: AppStyle.styleRegular16(context).copyWith(
          color: AppColors.black,
          fontFamily: "Almarai",
        ),
        decoration: InputDecoration(
          hintText: 'اكتب إجابتك هنا...',
          hintStyle: AppStyle.styleRegular16(context).copyWith(
            color: const Color(0xFF9E9E9E),
            fontFamily: "Almarai",
          ),
          border: InputBorder.none,
          contentPadding: EdgeInsets.symmetric(
            horizontal: 15.w,
            vertical: 14.h,
          ),
        ),
        textAlign: TextAlign.right,
        maxLines: 3,
        minLines: 1,
      ),
    );
  }
}