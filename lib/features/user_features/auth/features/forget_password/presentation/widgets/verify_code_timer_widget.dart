import 'dart:async';

import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:flutter/material.dart';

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
