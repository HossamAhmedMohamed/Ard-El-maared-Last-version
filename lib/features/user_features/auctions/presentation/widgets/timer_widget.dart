import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'dart:async';

import 'package:flutter_spinkit/flutter_spinkit.dart';

class AdvancedTimerContainer extends StatefulWidget {
  final Duration initialDuration;
  final VoidCallback onClose;
  final VoidCallback? onTimerEnd;
  final Color? backgroundColor;
  final Color? textColor;
  final Widget? title;
  final double? verticalPadding;

  const AdvancedTimerContainer({
    super.key,
    required this.initialDuration,
    required this.onClose,
    this.onTimerEnd,
    this.backgroundColor,
    this.textColor,
    this.title,
    this.verticalPadding,
  });

  @override
  State<AdvancedTimerContainer> createState() => _AdvancedTimerContainerState();
}

class _AdvancedTimerContainerState extends State<AdvancedTimerContainer> {
  Timer? _timer;
  Duration _remainingDuration = Duration.zero;

  @override
  void initState() {
    super.initState();
    _remainingDuration = widget.initialDuration;
    _startTimer();
  }

  void _startTimer() {
    _timer?.cancel();

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted) return;

      setState(() {
        if (_remainingDuration.inSeconds > 0) {
          _remainingDuration = Duration(
            seconds: _remainingDuration.inSeconds - 1,
          );
        } else {
          _timer?.cancel();
          widget.onTimerEnd?.call();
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
    final hours = _remainingDuration.inHours;
    final minutes = _remainingDuration.inMinutes % 60;
    final seconds = _remainingDuration.inSeconds % 60;

    return Container(
      // margin: EdgeInsets.symmetric(horizontal: 14.w),
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: widget.verticalPadding ?? 4.h),
      decoration: BoxDecoration(
        color: widget.backgroundColor,
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: _buildTimerDisplay(hours, minutes, seconds),
    );
  }

  Widget _buildTimerDisplay(int hours, int minutes, int seconds) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SpinKitPouringHourGlass(
          strokeWidth: 1.w,
          color: Colors.white,
          size: 25.sp,
        ),

        SizedBox(width: 10.w),

        if (widget.title != null) ...[
          widget.title!,
          SizedBox(width: 8.w),
        ],
        Row(
          children: [
            _buildTimeUnit(seconds.toString().padLeft(2, '0')),
            _buildSeparator(),
            _buildTimeUnit(minutes.toString().padLeft(2, '0')),
            _buildSeparator(),
            if (hours > 0) ...[
              _buildTimeUnit(hours.toString().padLeft(2, '0')),
            ],
          ],
        ),
      ],
    );
  }

  Widget _buildTimeUnit(String value) {
    return Text(
      value,
      style: AppStyle.styleRegular15(context).copyWith(
        color: widget.textColor ?? Colors.white,
        fontWeight: FontWeight.w500,
      ),
    );
  }

  Widget _buildSeparator() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 2.w),
      child: Text(
        ':',
        style: AppStyle.styleRegular15(context).copyWith(
          color: widget.textColor ?? Colors.white,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}
