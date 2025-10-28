import 'dart:async';
import 'dart:developer';

import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/features/user_features/auth/features/forget_password/presentation/logic/cubit/verify_code_cubit/verify_code_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fluttertoast/fluttertoast.dart';

class ResendTimerWidget extends StatefulWidget {
  const ResendTimerWidget({super.key});

  @override
  ResendTimerWidgetState createState() => ResendTimerWidgetState();
}

class ResendTimerWidgetState extends State<ResendTimerWidget> {
  int _secondsRemaining = 60;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  void _startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        if (_secondsRemaining > 0) {
          _secondsRemaining--;
        } else {
          _secondsRemaining = 60;
          log('Resend code now.');
          Fluttertoast.showToast(
            msg: "يمكنك الآن إعادة إرسال الكود",
            toastLength: Toast.LENGTH_SHORT,
            gravity: ToastGravity.TOP,
            backgroundColor: Colors.blue,
            textColor: Colors.white,
          );  
          BlocProvider.of<VerifyCodeCubit>(context).resendCode();
        }
      });
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
         'إعادة إرسال الكود (بعد $_secondsRemaining ثانية)',
        style: AppStyle.styleRegular16(context).copyWith(
          color: AppColors.accentBlue,
          fontFamily: "Almarai",
          fontWeight: FontWeight.w400,
        ),
      ),
    );
  }
}
