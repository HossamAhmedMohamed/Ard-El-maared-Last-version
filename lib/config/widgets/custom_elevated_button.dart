import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomElevatedButton extends StatelessWidget {
  final Widget child;
  final VoidCallback onPressed;
  final Gradient? gradient;
  final Color? borderColor;
  final double? verticalPadding;
  final double? horizontalPadding;
  final Widget? widget;
  final double? elevation;
  final double? height;
  final double? raduis;

  const CustomElevatedButton({
    super.key,
    required this.child,
    required this.onPressed,
    this.gradient,
    this.borderColor,
    this.verticalPadding,
    this.horizontalPadding,
    this.widget,
    this.elevation,
    this.height,
    this.raduis,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: height,
      child: DecoratedBox(
        decoration: BoxDecoration(
          gradient:
              gradient ??
              const LinearGradient(
                colors: [Color(0xFF3546D7), Color(0xFF345A93)],
              ),
          borderRadius: BorderRadius.circular(10.r),
          border: borderColor != null
              ? Border.all(color: borderColor!, width: 1.5)
              : null,
        ),
        child: ElevatedButton(
          onPressed: onPressed,
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.transparent,
            shadowColor: Colors.transparent,
            padding: EdgeInsets.symmetric(
              vertical: verticalPadding ?? 10.h,
              horizontal: horizontalPadding ?? 0,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10.r),
            ),
            elevation: elevation ?? 0,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (widget != null) ...[widget!, SizedBox(width: 8.w)],
              child,
            ],
          ),
        ),
      ),
    );
  }
}
