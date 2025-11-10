import 'package:ardualmuearid/core/utils/app_colors.dart';
import 'package:ardualmuearid/core/utils/app_images.dart';
import 'package:ardualmuearid/core/utils/app_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:syncfusion_flutter_calendar/calendar.dart';
import 'package:intl/intl.dart';

class DatePickerWidget extends StatefulWidget {
  const DatePickerWidget({super.key, required this.screenWidth});
  final double screenWidth;
  @override
  State<DatePickerWidget> createState() => _DatePickerWidgetState();
}

class _DatePickerWidgetState extends State<DatePickerWidget> {
  DateTime? selectedDate;

  void _showCalendarDialog() {
    showDialog(
      context: context,
      builder: (context) => Dialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20.r),
        ),
        child: Container(
          width: widget.screenWidth >= 800 ? 500.w : 350.w,
          height: widget.screenWidth >= 800 ? 600.h : 450.h,
          padding: EdgeInsets.all(20.w),
          child: Column(
            children: [
              Text(
                "اختر التاريخ",
                style: AppStyle.styleSemiBold20(
                  context,
                ).copyWith(color: const Color(0xFF3F3D56)),
              ),
              SizedBox(height: 20.h),
              Expanded(
                child: SfCalendar(
                  view: CalendarView.month,

                  headerStyle: const CalendarHeaderStyle(
                    backgroundColor: Colors.transparent,
                  ),

                  monthViewSettings: MonthViewSettings(
                    appointmentDisplayMode: MonthAppointmentDisplayMode.none,
                    showTrailingAndLeadingDates: true,
                    monthCellStyle: MonthCellStyle(
                      textStyle: TextStyle(fontSize: 14.sp),
                      trailingDatesTextStyle: TextStyle(
                        fontSize: 14.sp,
                        color: AppColors.primaryColor,
                      ),
                      leadingDatesTextStyle: TextStyle(
                        fontSize: 14.sp,
                        color: AppColors.accentBlue,
                      ),
                    ),
                  ),

                  initialSelectedDate: selectedDate ?? DateTime.now(),
                  todayHighlightColor: AppColors.accentBlue,
                  selectionDecoration: BoxDecoration(
                    color: Colors.blue.withAlpha(50),
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                  onTap: (CalendarTapDetails details) {
                    if (details.targetElement == CalendarElement.calendarCell) {
                      setState(() {
                        selectedDate = details.date;
                      });
                      GoRouter.of(context).pop();
                    }
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _showCalendarDialog,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h),
        decoration: BoxDecoration(
          color: const Color(0xFF99C2FF).withAlpha(60),
          borderRadius: BorderRadius.circular(12.r),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SvgPicture.asset(
              Assets.imagesCalender,
              width: 24.w,
              height: 24.h,

              fit: BoxFit.contain,
            ),
            SizedBox(width: 5.w),
            Text(
              selectedDate != null
                  ? DateFormat('dd/MM/yyyy', 'ar').format(selectedDate!)
                  : "هذا الشهر",
              style: AppStyle.styleRegular14(
                context,
              ).copyWith(color: AppColors.accentBlue, fontFamily: "Almarai"),
            ),

            SizedBox(width: 5.w),

            Icon(
              Icons.keyboard_arrow_down,
              color: AppColors.accentBlue,
              size: 13.sp,
            ),
          ],
        ),
      ),
    );
  }
}
