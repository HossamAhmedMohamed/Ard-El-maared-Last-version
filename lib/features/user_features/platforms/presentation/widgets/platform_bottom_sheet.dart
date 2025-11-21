// ignore_for_file: deprecated_member_use

import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:ardualmuearid/features/user_features/platforms/presentation/screens/platforms_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

// 1. Convert to StatefulWidget
class DraggableBottomSheet extends StatefulWidget {
  const DraggableBottomSheet({
    super.key,
    required this.screenHeight,
    required this.screenWidth,
  });
  final double screenHeight;
  final double screenWidth;
  @override
  State<DraggableBottomSheet> createState() => _DraggableBottomSheetState();
}

class _DraggableBottomSheetState extends State<DraggableBottomSheet> {
  // 2. Add a state variable to control visibility
  bool _isIndicatorVisible = true;

  // Define constants for sizes to avoid magic numbers
  double get _initialChildSize => widget.screenHeight < 750
      ? 0.29.sp
      : widget.screenWidth >= 800
      ? 0.22.sp
      : 0.23.sp;
  final double _maxChildSize = 0.9;

  final DraggableScrollableController _draggableController =
      DraggableScrollableController();

  @override
  void initState() {
    super.initState();

    _draggableController.addListener(() {
      final extent = _draggableController.size;

      final showThreshold = _maxChildSize / 2;

      if (extent > _initialChildSize) {
        setState(() => _isIndicatorVisible = false);
      } else if (extent < showThreshold) {
        setState(() => _isIndicatorVisible = true);
      }
    });
  }

  @override
  void dispose() {
    _draggableController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // 3. Wrap with NotificationListener
    return DraggableScrollableSheet(
      controller: _draggableController,
      initialChildSize: _initialChildSize,
      minChildSize:
          _initialChildSize, // Should be same as initial for this logic
      maxChildSize: _maxChildSize,
      builder: (BuildContext context, ScrollController scrollController) {
        return Column(
          children: [
            // 4. Use AnimatedOpacity for a smooth transition
            AnimatedOpacity(
              opacity: _isIndicatorVisible ? 1.0 : 0.0,
              duration: const Duration(milliseconds: 300),
              child: Center(
                child: GestureDetector(
                  onTap: () {
                    _draggableController.animateTo(
                      _maxChildSize,
                      duration: const Duration(milliseconds: 400),
                      curve: Curves.easeInOut,
                    );
                  },
                  child: Container(
                    padding: EdgeInsets.all(10.r),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10.r),
                      color: Colors.white,
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.keyboard_arrow_up,
                          color: AppColors.accentBlue,
                          size: 20.sp,
                        ),
                        SizedBox(width: 8.w),
                        Text(
                          "أرفع لاستكشاف المنصات",
                          style: AppStyle.styleRegular14(context).copyWith(
                            color: AppColors.accentBlue,
                            fontWeight: FontWeight.w700,
                            fontFamily: "Almarai",
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(height: 10.h),
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(20),
                    topRight: Radius.circular(20),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.5),
                      spreadRadius: 5,
                      blurRadius: 7,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child:
              
                 PlatformsScreen(scrollController: scrollController),
              ),
            ),
          ],
        );
      },
    );
  }
}
